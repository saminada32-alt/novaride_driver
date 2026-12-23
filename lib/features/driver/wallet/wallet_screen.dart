import '../../../core/widgets/skeleton.dart';
import 'package:novaride_driver/core/utils/api_error_messages.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/services/driver_balance_service.dart';
import '../../../core/utils/currency_utils.dart';
import '../../../l10n/app_localizations.dart';

class DriverWalletScreen extends StatefulWidget {
  const DriverWalletScreen({super.key});

  @override
  State<DriverWalletScreen> createState() => _DriverWalletScreenState();
}

class _DriverWalletScreenState extends State<DriverWalletScreen> {
  double _balance = 0;
  PayoutAccount _acct = const PayoutAccount();
  String _method = 'sham_cash'; // or 'cash'
  bool _methodChosen = false;
  List<Map<String, dynamic>> _payouts = [];
  bool _loading = true;
  bool _error = false;
  final _amountCtrl = TextEditingController();

  @override
  void dispose() {
    _amountCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = false;
    });
    try {
      final bal = await DriverBalanceService.instance.getBalance();
      final payouts = await DriverBalanceService.instance.getPayouts();
      final acct = await DriverBalanceService.instance.getPayoutAccount();
      if (!mounted) return;
      setState(() {
        _balance = bal;
        _payouts = payouts;
        _acct = acct;
        // A driver with no Sham Cash account starts on cash instead of a dead end.
        if (!_methodChosen) _method = acct.hasAccount ? 'sham_cash' : 'cash';
      });
    } catch (_) {
      if (mounted) setState(() => _error = true);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _withdraw() async {
    final t = AppLocalizations.of(context)!;
    final amount = double.tryParse(_amountCtrl.text.trim());
    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(t.walletInvalidAmount)),
      );
      return;
    }
    if (amount > _balance) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(t.walletInsufficient)),
      );
      return;
    }
    // The money is sent to the saved Sham Cash account, so there must be one.
    if (_method == 'sham_cash' && !_acct.hasAccount) {
      await _editAccount();
      return;
    }
    if (amount < _acct.minAmount) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(t.payoutBelowMin)),
      );
      return;
    }
    if (amount > _maxWithdraw) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(t.payoutKeepReserve)),
      );
      return;
    }

    try {
      await DriverBalanceService.instance.requestPayout(amount, method: _method);
      _amountCtrl.clear();
      await _load();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(t.walletPayoutRequested),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(localizeApiError(e.toString(), AppLocalizations.of(context)!)), backgroundColor: Colors.red),
      );
    }
  }

  /// What can leave the wallet: the balance minus the reserve that always stays.
  double get _maxWithdraw {
    final v = _balance - _acct.reserveAmount;
    return v > 0 ? v : 0;
  }

  Widget _methodPicker(AppLocalizations t) {
    Widget chip(String value, String label, IconData icon) => ChoiceChip(
      avatar: Icon(icon, size: 18),
      label: Text(label),
      selected: _method == value,
      onSelected: (_) => setState(() {
        _method = value;
        _methodChosen = true;
      }),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(t.payoutMethodTitle, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            chip('sham_cash', t.payoutMethodShamCash, Icons.account_balance_wallet_rounded),
            chip('cash', t.payoutMethodCash, Icons.payments_rounded),
          ],
        ),
        if (_method == 'cash') ...[
          const SizedBox(height: 8),
          Text(t.payoutMethodCashNote, style: TextStyle(color: Colors.grey[700], fontSize: 13)),
        ],
      ],
    );
  }

  /// Add or change the Sham Cash account earnings are paid to.
  Future<void> _editAccount() async {
    final t = AppLocalizations.of(context)!;
    final accountCtrl = TextEditingController(text: _acct.account ?? '');
    final nameCtrl = TextEditingController(text: _acct.accountName ?? '');
    final valid = RegExp(r'^[A-Za-z0-9+_.-]{6,64}$');
    String? error;

    final saved = await showDialog<PayoutAccount>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: Text(t.payoutAccountTitle),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.payoutAccountHint,
                  style: TextStyle(color: Colors.grey[700], fontSize: 13),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: accountCtrl,
                  autofocus: true,
                  textDirection: TextDirection.ltr,
                  decoration: InputDecoration(
                    labelText: t.payoutAccountField,
                    errorText: error,
                    border: const OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: nameCtrl,
                  decoration: InputDecoration(
                    labelText: t.payoutAccountNameField,
                    border: const OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(t.cancel),
            ),
            ElevatedButton(
              onPressed: () async {
                final account = accountCtrl.text.trim();
                if (!valid.hasMatch(account)) {
                  setLocal(() => error = t.payoutAccountInvalid);
                  return;
                }
                try {
                  final result = await DriverBalanceService.instance
                      .savePayoutAccount(account, nameCtrl.text);
                  if (ctx.mounted) Navigator.pop(ctx, result);
                } catch (e) {
                  setLocal(() => error = localizeApiError(e.toString(), t));
                }
              },
              child: Text(t.payoutAccountSave),
            ),
          ],
        ),
      ),
    );

    accountCtrl.dispose();
    nameCtrl.dispose();
    if (saved == null || !mounted) return;
    setState(() => _acct = saved);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(t.payoutAccountSaved),
        backgroundColor: Colors.green,
      ),
    );
  }

  Widget _accountCard(AppLocalizations t) {
    final has = _acct.hasAccount;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: has ? Colors.green.shade50 : Colors.orange.shade50,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: has ? Colors.green.shade200 : Colors.orange.shade300,
        ),
      ),
      child: Row(
        children: [
          Icon(
            has ? Icons.account_balance_wallet_rounded : Icons.info_outline_rounded,
            color: has ? Colors.green.shade700 : Colors.orange.shade800,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.payoutAccountTitle,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 2),
                Text(
                  has
                      ? [
                          _acct.account!,
                          if ((_acct.accountName ?? '').isNotEmpty) _acct.accountName!,
                        ].join(' · ')
                      : t.payoutAccountMissing,
                  textDirection: has ? TextDirection.ltr : null,
                  style: TextStyle(color: Colors.grey[800], fontSize: 13),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: _editAccount,
            child: Text(has ? t.payoutAccountEdit : t.payoutAccountAdd),
          ),
        ],
      ),
    );
  }

  /// One line per fact worth showing about a payout: where it went, the
  /// transfer reference once paid, and why it was refused.
  List<Widget> _payoutDetails(Map<String, dynamic> p, AppLocalizations t) {
    final lines = <String>[
      _payoutStatusLabel(p['status']?.toString(), t),
      if (p['method'] == 'cash')
        t.payoutMethodCash
      else if ((p['destination'] ?? '').toString().isNotEmpty)
        '${t.payoutSentTo}: ${p['destination']}',
      if (p['method'] != 'cash' && (p['reference'] ?? '').toString().isNotEmpty)
        '${t.payoutReferenceLabel}: ${p['reference']}',
      if ((p['rejectNote'] ?? '').toString().isNotEmpty)
        '${t.payoutReasonLabel}: ${p['rejectNote']}',
    ];
    return [for (final l in lines) Text(l)];
  }

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(t.walletTitle),
        centerTitle: true,
      ),
      body: _loading
          ? const SkeletonPage()
          : _error
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.cloud_off_rounded, size: 64, color: Colors.grey.shade400),
                    const SizedBox(height: 16),
                    Text(
                      t.genericLoadError,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _load,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF111111),
                      ),
                      child: Text(t.retry, style: const TextStyle(color: Colors.white)),
                    ),
                  ],
                ),
              ),
            )
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.green.shade700, Colors.green.shade500],
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          t.walletAvailable,
                          style: const TextStyle(color: Colors.white70),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          CurrencyUtils.formatSyp(_balance),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  _methodPicker(t),
                  if (_method == 'sham_cash') ...[
                    const SizedBox(height: 12),
                    _accountCard(t),
                  ],
                  const SizedBox(height: 24),
                  TextField(
                    controller: _amountCtrl,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(
                      labelText: t.walletWithdrawAmount,
                      helperMaxLines: 3,
                      helperText: [
                        '${t.payoutMaxWithdraw}: ${CurrencyUtils.formatSyp(_maxWithdraw)}',
                        if (_acct.minAmount > 0)
                          '${t.payoutMinAmount}: ${CurrencyUtils.formatSyp(_acct.minAmount)}',
                        if (_acct.reserveAmount > 0) t.payoutReserveNote,
                      ].join('\n'),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _withdraw,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF111111),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        t.walletRequestPayout,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  Text(
                    t.walletPayoutHistory,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (_payouts.isEmpty)
                    Text(t.walletNoPayouts, style: TextStyle(color: Colors.grey[600]))
                  else
                    ..._payouts.map(
                      (p) => Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          title: Text(
                            CurrencyUtils.formatSyp(
                              double.tryParse(p['amount']?.toString() ?? '0') ?? 0,
                            ),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: _payoutDetails(p, t),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
    );
  }

  String _payoutStatusLabel(String? status, AppLocalizations t) {
    switch (status?.toUpperCase()) {
      case 'PENDING':
        return t.payoutStatusPending;
      case 'PAID':
        return t.payoutStatusPaid;
      case 'REJECTED':
        return t.payoutStatusRejected;
      default:
        return status ?? '';
    }
  }
}
