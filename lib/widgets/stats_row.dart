import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../theme/app_colors.dart';

class StatsRow extends StatelessWidget {
  final List<Map<String, dynamic>> orders;
  const StatsRow({super.key, required this.orders});

  @override
  Widget build(BuildContext context) {
    final total = orders.length;
    final pending = orders.where((o) => o['status'] == 'Pending').length;
    final processing = orders.where((o) => o['status'] == 'Processing').length;
    final revenue = orders.fold<double>(0, (sum, o) => sum + (o['amount'] as num).toDouble());
    final avg = total == 0 ? 0.0 : revenue / total;
    final money = NumberFormat.currency(locale: 'en_US', symbol: 'EGP ', decimalDigits: 0);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: const BoxDecoration(
        color: AppColors.bg,
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            _Stat(label: 'Total orders', value: '$total'),
            _Stat(label: 'Pending', value: '$pending', dot: AppColors.neutral),
            _Stat(label: 'Processing', value: '$processing', dot: AppColors.info),
            _Stat(label: 'Revenue', value: money.format(revenue)),
            _Stat(label: 'Avg. order value', value: money.format(avg)),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String label;
  final String value;
  final Color? dot;
  const _Stat({required this.label, required this.value, this.dot});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (dot != null) ...[
            Container(width: 6, height: 6, decoration: BoxDecoration(color: dot, shape: BoxShape.circle)),
            const SizedBox(width: 6),
          ],
          Text(value, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: AppColors.ink)),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(fontSize: 11.5, color: AppColors.ink3)),
        ],
      ),
    );
  }
}
