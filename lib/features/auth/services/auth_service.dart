// lib/features/auth/services/auth_service.dart
import 'dart:convert';
import 'dart:io';
import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import '../models/auth_model.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/utils/resilient_http.dart';
import '../../../../core/utils/auth_errors.dart';

/// What happened when the app tried to renew its session.
enum RefreshOutcome { refreshed, transientFailure, sessionInvalid, noSession }

class AuthService {
  AuthService._();
  static AuthService instance = AuthService._();
  static const _storage = FlutterSecureStorage();
  static const _refreshKey = 'driver_refresh_token';
  Future<RefreshOutcome>? _refreshing;

  static const _h = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };
  Map<String, String> _auth(String t) => {..._h, 'Authorization': 'Bearer $t'};

  Future<void> sendOtp(
    String phone, {
    String role = 'DRIVER',
    bool forLogin = false,
  }) async {
    try {
      final body = <String, dynamic>{'phone': phone, 'role': role};
      if (forLogin) body['intent'] = 'login';

      final res = await ResilientHttp.authSendPost(
        Uri.parse('${Api.base}${Api.sendOtp}'),
        headers: _h,
        body: jsonEncode(body),
      );
      if (res.statusCode == 404) {
        throw authErrAccountNotFound;
      }
      final data = ResilientHttp.decodeJson(res);
      if (res.statusCode == 400 && data['code'] == 'SMS_DELIVERY_FAILED') {
        throw 'تعذّر إرسال SMS — حاول بعد قليل';
      }
      _check(res);
    } on SocketException {
      throw 'تعذّر الاتصال بالخادم — تحقق من الإنترنت';
    } on TimeoutException {
      throw 'الخادم تأخر في الرد — حاول مجدداً';
    }
  }

  Future<AuthResult> verifyOtp(
    String phone,
    String otp, {
    String role = 'DRIVER',
    List<Map<String, String>>? consents,
  }) async {
    try {
      final body = <String, dynamic>{'phone': phone, 'otp': otp, 'role': role};
      if (consents != null && consents.isNotEmpty) {
        body['consents'] = consents;
      }

      final res = await ResilientHttp.authPost(
        Uri.parse('${Api.base}${Api.verifyOtp}'),
        headers: _h,
        body: jsonEncode(body),
      );
      final data = _check(res);
      final r = AuthResult.fromJson(data);
      await _storage.write(key: 'driver_token', value: r.accessToken);
      if (r.refreshToken != null) {
        await _storage.write(key: _refreshKey, value: r.refreshToken);
      }
      return r;
    } on SocketException {
      throw 'تعذّر الاتصال بالخادم — تحقق من الإنترنت';
    } on TimeoutException {
      throw 'الخادم تأخر في الرد — حاول مجدداً';
    }
  }

  Future<void> updateStatus(String token, bool online) async {
    try {
      final res = await ResilientHttp.patch(
        Uri.parse('${Api.base}${Api.driverStatus}'),
        headers: _auth(token),
        body: jsonEncode({'isAvailable': online}),
      );
      _check(res);
    } on SocketException {
      throw 'تعذّر الاتصال بالخادم — تحقق من الإنترنت';
    } on TimeoutException {
      throw 'الخادم تأخر في الرد — حاول مجدداً';
    }
  }

  Future<DriverModel> getMe(String token, {bool session = false}) async {
    final uri = Uri.parse('${Api.base}${Api.driversMe}');
    final headers = _auth(token);
    final res = session
        ? await ResilientHttp.sessionGet(uri, headers: headers)
        : await ResilientHttp.get(uri, headers: headers);
    if (res.statusCode == 401) throw const SessionExpiredException();
    return DriverModel.fromJson(_check(res));
  }

  Future<void> updateDriver(String token, Map<String, dynamic> data) async {
    final res = await ResilientHttp.patch(
      Uri.parse('${Api.base}${Api.driversMe}'),
      headers: _auth(token),
      body: jsonEncode(data),
    );
    _check(res);
  }

  Future<void> submitApplication(String token) async {
    final res = await ResilientHttp.post(
      Uri.parse('${Api.base}${Api.submitApplication}'),
      headers: _auth(token),
    );
    _check(res);
  }

  // Secure storage's encrypted entry can become undecipherable (e.g. the
  // app was previously installed with a different signing key, or the
  // Android Keystore entry was invalidated by the OS) and throws instead
  // of returning null. Treat that like "no token" and wipe the now-unreadable
  // entry so later reads of the same key stop throwing too — this is what
  // was crashing the app instantly on launch instead of just logging out.
  Future<String?> getToken() async {
    try {
      return await _storage.read(key: 'driver_token');
    } catch (e) {
      debugPrint('Secure storage read failed, clearing token: $e');
      try {
        await _storage.delete(key: 'driver_token');
      } catch (_) {}
      return null;
    }
  }

  Future<bool> isLoggedIn() async => (await getToken()) != null;

  Future<String?> getRefreshToken() async {
    try {
      return await _storage.read(key: _refreshKey);
    } catch (_) {
      try {
        await _storage.delete(key: _refreshKey);
      } catch (_) {}
      return null;
    }
  }

  /// Trades the stored refresh token for a new access token (and the next
  /// refresh token — each one works once). Calls made while one is already
  /// running share its result, so a resume and a timer can't use the same
  /// token twice.
  Future<RefreshOutcome> refreshSession() {
    return _refreshing ??= _doRefresh().whenComplete(() => _refreshing = null);
  }

  Future<RefreshOutcome> _doRefresh() async {
    final refresh = await getRefreshToken();
    if (refresh == null) return RefreshOutcome.noSession;

    try {
      final res = await http
          .post(
            Uri.parse('${Api.base}/auth/refresh'),
            headers: _h,
            body: jsonEncode({'refresh_token': refresh}),
          )
          .timeout(const Duration(seconds: 20));

      if (res.statusCode >= 200 && res.statusCode < 300) {
        final data = ResilientHttp.decodeJson(res);
        final access = data['access_token']?.toString();
        final next = data['refresh_token']?.toString();
        if (access == null || next == null)
          return RefreshOutcome.transientFailure;
        await _storage.write(key: 'driver_token', value: access);
        await _storage.write(key: _refreshKey, value: next);
        return RefreshOutcome.refreshed;
      }

      if (res.statusCode == 401) {
        final data = ResilientHttp.decodeJson(res);
        final msg = data['message'];
        final code = data['code'] ?? (msg is Map ? msg['code'] : null);
        if (code == 'REFRESH_RACE') {
          // Another call rotated it a moment ago; its result is already stored.
          final now = await getRefreshToken();
          return now != null && now != refresh
              ? RefreshOutcome.refreshed
              : RefreshOutcome.transientFailure;
        }
        return RefreshOutcome.sessionInvalid;
      }
      return RefreshOutcome.transientFailure;
    } catch (e) {
      debugPrint('Session refresh failed: $e');
      return RefreshOutcome.transientFailure;
    }
  }

  Future<void> logout() async {
    final refresh = await getRefreshToken();
    if (refresh != null) {
      // Best effort: ending the session server-side must never block signing out.
      try {
        await http
            .post(
              Uri.parse('${Api.base}/auth/logout'),
              headers: _h,
              body: jsonEncode({'refresh_token': refresh}),
            )
            .timeout(const Duration(seconds: 6));
      } catch (_) {}
    }
    await _storage.delete(key: 'driver_token');
    await _storage.delete(key: _refreshKey);
  }

  Map<String, dynamic> _check(http.Response res) {
    final data = ResilientHttp.decodeJson(res);
    if (res.statusCode >= 200 && res.statusCode < 300) {
      if (data['data'] is Map<String, dynamic>) {
        return Map<String, dynamic>.from(data['data'] as Map<String, dynamic>);
      }
      return data;
    }

    final raw = data['message'] ?? data['error'] ?? data['errors'];
    if (data['code'] == 'ACCOUNT_NOT_FOUND') throw authErrAccountNotFound;
    if (raw is String && raw.isNotEmpty) throw raw;
    if (raw is List) throw raw.join(', ');
    if (raw is Map && raw['message'] != null) throw raw['message'].toString();
    if (res.statusCode == 401) throw 'Invalid or expired OTP';
    if (res.statusCode == 404) throw authErrAccountNotFound;
    throw 'Request failed (${res.statusCode})';
  }
}
