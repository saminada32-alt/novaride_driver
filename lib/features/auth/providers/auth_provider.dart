import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import '../../../core/utils/auth_errors.dart';
import '../../../core/utils/jwt_utils.dart';
import '../../../core/utils/session_cache.dart';
import '../models/auth_model.dart';
import '../services/auth_service.dart';

enum DriverStatus { notLoggedIn, pending, approved, rejected }

class AuthProvider extends ChangeNotifier with WidgetsBindingObserver {
  AuthProvider() {
    WidgetsBinding.instance.addObserver(this);
    // Backstop for long foreground sessions; resume and startup cover the rest.
    _renewTimer = Timer.periodic(
      const Duration(minutes: 30),
      (_) => unawaited(ensureFreshToken()),
    );
  }

  Timer? _renewTimer;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && _token != null) {
      unawaited(ensureFreshToken());
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _renewTimer?.cancel();
    super.dispose();
  }

  /// Renew the session while the access token still has a comfortable margin,
  /// so requests never go out with an expired one. Returns whether the app
  /// still has a usable session afterwards. A failed attempt (no network)
  /// keeps the user signed in; only a refused refresh token signs them out.
  Future<bool> ensureFreshToken({bool force = false}) async {
    final current = _token ?? await AuthService.instance.getToken();
    if (current == null) return false;

    final expiry = JwtUtils.expiry(current);
    final remaining = expiry?.difference(DateTime.now());
    final stillValid = remaining != null && remaining > Duration.zero;
    if (!force && remaining != null && remaining > const Duration(hours: 12)) {
      return true;
    }

    switch (await AuthService.instance.refreshSession()) {
      case RefreshOutcome.refreshed:
        _token = await AuthService.instance.getToken();
        notifyListeners();
        return true;
      case RefreshOutcome.sessionInvalid:
        await logout();
        return false;
      case RefreshOutcome.noSession:
        // An expired access token with no refresh token (e.g. left over from
        // an older build) can never recover: sign out so the login screen
        // shows instead of a home screen whose every request is a 401.
        if (!stillValid) {
          await logout();
          return false;
        }
        return true;
      case RefreshOutcome.transientFailure:
        return stillValid;
    }
  }

  DriverModel? _driver;
  String? _token;
  bool _isNew = false;
  String? _error;
  bool _load = false;

  DriverModel? get driver => _driver;
  String? get token => _token;
  bool get isNew => _isNew;
  String? get error => _error;
  bool get isAccountNotFound => isAccountNotFoundError(_error);

  // ───────────────────────────────────────────────
  // CHECK DRIVER STATUS
  // ───────────────────────────────────────────────
  // Cache-first: on Syria's networks a single sessionGet attempt can take
  // up to 25s, times 3 retries — the splash screen must never make a
  // returning driver stare at a spinner for a minute when we already know
  // their status from last time. Decide navigation from cache immediately
  // when available, and verify with the server silently afterward; only
  // block on the network when there's truly nothing cached yet.
  Future<DriverStatus> checkDriverStatus({bool retried = false}) async {
    var tok = await AuthService.instance.getToken();
    if (tok == null) return DriverStatus.notLoggedIn;
    _token = tok;

    // An already-expired token can't be used for anything, so renew it before
    // going on; one that merely needs renewing is renewed in the background
    // so the splash screen never waits on a slow network for it.
    final expiry = JwtUtils.expiry(tok);
    if (expiry != null && expiry.isBefore(DateTime.now())) {
      await ensureFreshToken(force: true);
      tok = await AuthService.instance.getToken();
      if (tok == null) return DriverStatus.notLoggedIn;
      _token = tok;
    } else {
      unawaited(ensureFreshToken());
    }

    final cachedStatus = await SessionCache.loadDriverStatus();
    if (cachedStatus != null) {
      final status = await _statusFromCache(fallback: DriverStatus.pending);
      unawaited(_refreshDriverInBackground(tok));
      return status;
    }

    try {
      _driver = await AuthService.instance.getMe(tok, session: true);
      notifyListeners();

      final status = _statusFromDriver(_driver!);
      await SessionCache.saveDriverStatus(status.name);
      return status;
    } on SessionExpiredException {
      // Refused: renew once and ask again before giving up on the session.
      if (!retried && await ensureFreshToken(force: true) && _token != null) {
        return checkDriverStatus(retried: true);
      }
      if (_token == null)
        return DriverStatus.notLoggedIn; // revoked → already signed out
      if (retried)
        await logout(); // still refused with a fresh token: account is gone
      return retried ? DriverStatus.notLoggedIn : DriverStatus.pending;
    } catch (_) {
      // No cache and the network attempt failed — same optimistic fallback
      // as before: land the driver in the onboarding-resume flow rather
      // than bouncing a real, logged-in driver out to the welcome screen.
      return DriverStatus.pending;
    }
  }

  Future<void> _refreshDriverInBackground(String tok) async {
    try {
      _driver = await AuthService.instance.getMe(tok);
      await _cacheDriverSession(_driver!);
      notifyListeners();
    } on SessionExpiredException {
      // The access token was refused. Renew it and ask again; ensureFreshToken
      // signs the user out itself if the session was revoked, and leaves the
      // cached state alone when it just couldn't reach the server.
      if (!await ensureFreshToken(force: true) || _token == null) return;
      try {
        _driver = await AuthService.instance.getMe(_token!);
        await _cacheDriverSession(_driver!);
        notifyListeners();
      } on SessionExpiredException {
        // Refused even with a fresh token: the account itself is gone/suspended.
        await logout();
      } catch (_) {}
    } catch (_) {}
  }

  DriverStatus _statusFromDriver(DriverModel driver) {
    if (driver.isApproved) return DriverStatus.approved;
    if (driver.isRejected) return DriverStatus.rejected;
    return DriverStatus.pending;
  }

  Future<DriverStatus> _statusFromCache({
    required DriverStatus fallback,
  }) async {
    final cached = await SessionCache.loadDriverStatus();
    if (cached == null) return fallback;
    for (final status in DriverStatus.values) {
      if (status.name == cached) return status;
    }
    return fallback;
  }

  Future<void> _cacheDriverSession(DriverModel driver) async {
    await SessionCache.saveDriverStatus(_statusFromDriver(driver).name);
  }

  bool _sendingOtp = false;
  bool _verifying = false;

  bool get sendingOtp => _sendingOtp;
  bool get verifying => _verifying;
  bool get loading => _verifying;

  // ───────────────────────────────────────────────
  // SEND OTP
  // ───────────────────────────────────────────────
  Future<bool> sendLoginOtp(String phone, {String role = 'DRIVER'}) =>
      sendOtp(phone, role: role, forLogin: true);

  Future<bool> sendOtp(
    String phone, {
    String role = 'DRIVER',
    bool forLogin = false,
  }) async {
    if (_sendingOtp) return false;
    _sendingOtp = true;
    _error = null;
    notifyListeners();
    try {
      await AuthService.instance.sendOtp(phone, role: role, forLogin: forLogin);
      _sendingOtp = false;
      notifyListeners();
      return true;
    } catch (e) {
      _sendingOtp = false;
      _error = _mapError(e);
      notifyListeners();
      return false;
    }
  }

  String _mapError(Object e) {
    final raw = e.toString().replaceAll('Exception: ', '');
    if (e is TimeoutException ||
        raw.toLowerCase().contains('timeout') ||
        raw.contains('مهلة') ||
        raw.contains('تأخر')) {
      return 'الخادم تأخر في الرد — حاول مجدداً';
    }
    if (e is SocketException || raw.contains('SocketException')) {
      return 'تعذّر الاتصال بالخادم — تحقق من الإنترنت';
    }
    return raw;
  }

  // ───────────────────────────────────────────────
  // VERIFY OTP
  // ───────────────────────────────────────────────
  Future<bool> verifyOtp(
    String phone,
    String otp, {
    String role = 'DRIVER',
    List<Map<String, String>>? consents,
  }) async {
    _verifying = true;
    _error = null;
    notifyListeners();
    try {
      final r = await AuthService.instance.verifyOtp(
        phone,
        otp,
        role: role,
        consents: consents,
      );

      _driver = r.driver;
      _token = r.accessToken;
      _isNew = r.isNew;
      await _cacheDriverSession(r.driver);

      _verifying = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = _mapError(e);
      _verifying = false;
      notifyListeners();
      return false;
    }
  }

  // ───────────────────────────────────────────────
  // UPDATE DRIVER INFO
  // ───────────────────────────────────────────────
  Future<bool> updateInfo(Map<String, dynamic> data) async {
    if (_token == null) return false;

    try {
      await AuthService.instance.updateDriver(_token!, data);
      return true;
    } catch (_) {
      return false;
    }
  }

  // ───────────────────────────────────────────────
  // UPDATE ONLINE STATUS
  // ───────────────────────────────────────────────
  Future<void> updateOnlineStatus(bool online) async {
    if (_token == null) return;

    try {
      await AuthService.instance.updateStatus(_token!, online);
    } catch (_) {}
  }

  // ───────────────────────────────────────────────
  // SUBMIT APPLICATION
  // ───────────────────────────────────────────────
  String? submitError;

  Future<bool> submitApplication() async {
    submitError = null;
    if (_token == null) return false;

    try {
      await AuthService.instance.submitApplication(_token!);
      return true;
    } catch (e) {
      submitError = e is String ? e : null;
      return false;
    }
  }

  // ───────────────────────────────────────────────
  // LOGOUT
  // ───────────────────────────────────────────────
  Future<void> logout() async {
    await AuthService.instance.logout();
    await SessionCache.clearDriver();
    _driver = null;
    _token = null;
    notifyListeners();
  }

  // ───────────────────────────────────────────────
  // INTERNAL HELPERS
  // ───────────────────────────────────────────────
  void _begin() {
    _load = true;
    _error = null;
    notifyListeners();
  }

  void _fail(String e) {
    _error = e;
    _load = false;
    notifyListeners();
  }
}
