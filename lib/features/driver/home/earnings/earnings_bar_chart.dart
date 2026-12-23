import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/utils/currency_utils.dart';
import '../../../../l10n/app_localizations.dart';
import 'model/earning_model.dart';
import 'provider/earning_provider.dart';

/// A plain bar chart of what the driver earned: the last 7 days, 4 weeks or
/// 6 months. The latest bar is dark, the rest grey; tap a bar for its amount.
class EarningsBarChart extends StatefulWidget {
  final EarningFilter filter;
  final List<DailyEarning> data;
  final ValueChanged<EarningFilter> onFilter;

  const EarningsBarChart({
    super.key,
    required this.filter,
    required this.data,
    required this.onFilter,
  });

  /// The bar's caption: weekday for days, day/month for weeks, month name.
  static String labelFor(EarningFilter f, String iso, String locale) {
    final d = DateTime.tryParse(iso);
    if (d == null) return iso;
    switch (f) {
      case EarningFilter.daily:
        return DateFormat.E(locale).format(d);
      case EarningFilter.weekly:
        return '${d.day}/${d.month}';
      case EarningFilter.monthly:
        return DateFormat.MMM(locale).format(d);
    }
  }

  @override
  State<EarningsBarChart> createState() => _EarningsBarChartState();
}

class _EarningsBarChartState extends State<EarningsBarChart> {
  int? _picked;

  @override
  void didUpdateWidget(covariant EarningsBarChart old) {
    super.didUpdateWidget(old);
    if (old.filter != widget.filter) _picked = null;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).languageCode;
    final data = widget.data;
    final total = data.fold<double>(0, (a, e) => a + e.amount);
    final maxV = data.fold<double>(0, (a, e) => e.amount > a ? e.amount : a);
    final shown = _picked ?? (data.isEmpty ? null : data.length - 1);

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _selector(t),
          const SizedBox(height: 16),
          Text(
            CurrencyUtils.formatSyp(
              shown == null ? total : data[shown].amount,
            ),
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w900,
              color: Color(0xFF111111),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            shown == null
                ? ''
                : '${EarningsBarChart.labelFor(widget.filter, data[shown].label, locale)}'
                    ' · ${t.earningsPeriodTotal(CurrencyUtils.formatSypCompact(total))}',
            style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 150,
            child: data.isEmpty || maxV <= 0
                ? Center(
                    child: Text(
                      t.noData,
                      style: TextStyle(color: Colors.grey.shade500),
                    ),
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      for (var i = 0; i < data.length; i++)
                        Expanded(
                          child: _bar(
                            data[i],
                            i,
                            maxV,
                            isLast: i == data.length - 1,
                            picked: shown == i,
                            locale: locale,
                          ),
                        ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _selector(AppLocalizations t) {
    Widget seg(EarningFilter f, String label) {
      final on = widget.filter == f;
      return Expanded(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => widget.onFilter(f),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            padding: const EdgeInsets.symmetric(vertical: 9),
            decoration: BoxDecoration(
              color: on ? const Color(0xFF111111) : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 13,
                color: on ? Colors.white : Colors.grey.shade700,
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          seg(EarningFilter.daily, t.daily),
          seg(EarningFilter.weekly, t.weekly),
          seg(EarningFilter.monthly, t.monthly),
        ],
      ),
    );
  }

  Widget _bar(
    DailyEarning e,
    int i,
    double maxV, {
    required bool isLast,
    required bool picked,
    required String locale,
  }) {
    const chartH = 112.0;
    final h = e.amount <= 0 ? 4.0 : (e.amount / maxV * chartH).clamp(6.0, chartH);
    final color = picked || (isLast && _picked == null)
        ? const Color(0xFF111111)
        : Colors.grey.shade300;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => setState(() => _picked = i),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
            width: 22,
            height: h,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(7),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            EarningsBarChart.labelFor(widget.filter, e.label, locale),
            maxLines: 1,
            overflow: TextOverflow.clip,
            style: TextStyle(
              fontSize: 11,
              fontWeight: picked ? FontWeight.w800 : FontWeight.w500,
              color: picked ? const Color(0xFF111111) : Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }
}
