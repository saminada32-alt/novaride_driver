import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import '../constants/api_constants.dart';

class DriverBalanceService {
  DriverBalanceService._();
  static DriverBalanceService instance = DriverBalanceService._();

  static const _storage = FlutterSecureStorage();

  Future<String?> _token() => _storage.read(key: 'driver_token');
  Map<String, String> _auth(String t) => {
    'Authorization': 'Bearer $t',
    'Accept': 'application/json',
    'Content-Type': 'application/json',
  };

  Future<double> getBalance() async {
    final tok = await _token();
    if (tok == null) return 0;

    final res = await http
        .get(Uri.parse('${Api.base}${Api.balanceMe}'), headers: _auth(tok))
        .timeout(const Duration(seconds: 12));

    if (res.statusCode >= 200 && res.statusCode < 300) {
      final data = jsonDecode(utf8.decode(res.bodyBytes));
      return double.tryParse(data['balance']?.toString() ?? '0') ?? 0;
    }
    return 0;
  }

  Future<List<Map<String, dynamic>>> getPayouts() async {
    final tok = await _token();
    if (tok == null) return [];

    final res = await http
        .get(
          Uri.parse('${Api.base}${Api.balancePayouts}'),
          headers: _auth(tok),
        )
        .timeout(const Duration(seconds: 12));

    if (res.statusCode >= 200 && res.statusCode < 300) {
      final data = jsonDecode(utf8.decode(res.bodyBytes));
      if (data is List) {
        return data.map((e) => Map<String, dynamic>.from(e as Map)).toList();
      }
    }
    return [];
  }

  Future<void> requestPayout(double amount, {String method = 'sham_cash'}) async {
    final tok = await _token();
    if (tok == null) throw Exception('Not authenticated');

    final res = await http
        .post(
          Uri.parse('${Api.base}${Api.balancePayout}'),
          headers: _auth(tok),
          body: jsonEncode({'amount': amount, 'method': method}),
        )
        .timeout(const Duration(seconds: 15));

    if (res.statusCode < 200 || res.statusCode >= 300) {
      final data = jsonDecode(utf8.decode(res.bodyBytes));
      final msg = data['message'];
      throw Exception(msg is List ? msg.join(', ') : msg?.toString() ?? 'Error');
    }
  }

  /// Where earnings are paid (Sham Cash) and the smallest amount that can be withdrawn.
  Future<PayoutAccount> getPayoutAccount() async {
    final tok = await _token();
    if (tok == null) return const PayoutAccount();

    final res = await http
        .get(
          Uri.parse('${Api.base}${Api.balancePayoutAccount}'),
          headers: _auth(tok),
        )
        .timeout(const Duration(seconds: 12));

    if (res.statusCode >= 200 && res.statusCode < 300) {
      return PayoutAccount.fromJson(
        Map<String, dynamic>.from(jsonDecode(utf8.decode(res.bodyBytes)) as Map),
      );
    }
    throw Exception('Error');
  }

  Future<PayoutAccount> savePayoutAccount(String account, String? name) async {
    final tok = await _token();
    if (tok == null) throw Exception('Not authenticated');

    final res = await http
        .put(
          Uri.parse('${Api.base}${Api.balancePayoutAccount}'),
          headers: _auth(tok),
          body: jsonEncode({
            'account': account,
            if (name != null && name.trim().isNotEmpty) 'accountName': name.trim(),
          }),
        )
        .timeout(const Duration(seconds: 15));

    final data = jsonDecode(utf8.decode(res.bodyBytes));
    if (res.statusCode < 200 || res.statusCode >= 300) {
      final msg = data['message'];
      throw Exception(msg is List ? msg.join(', ') : msg?.toString() ?? 'Error');
    }
    return PayoutAccount.fromJson(Map<String, dynamic>.from(data as Map));
  }
}

/// The driver's payout destination. [account] is null until they add one.
class PayoutAccount {
  final String? account;
  final String? accountName;
  final double minAmount;

  /// Always left in the balance after a withdrawal.
  final double reserveAmount;

  const PayoutAccount({
    this.account,
    this.accountName,
    this.minAmount = 0,
    this.reserveAmount = 0,
  });

  bool get hasAccount => account != null && account!.isNotEmpty;

  factory PayoutAccount.fromJson(Map<String, dynamic> j) => PayoutAccount(
    account: j['account']?.toString(),
    accountName: j['accountName']?.toString(),
    minAmount: double.tryParse(j['minAmount']?.toString() ?? '') ?? 0,
    reserveAmount: double.tryParse(j['reserveAmount']?.toString() ?? '') ?? 0,
  );
}
