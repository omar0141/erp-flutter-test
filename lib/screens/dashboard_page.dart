import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../theme/app_colors.dart';
import '../theme/status_styles.dart';
import '../widgets/common.dart';
import '../widgets/kpi_card.dart';
import '../widgets/simple_charts.dart';

class DashboardContent extends StatelessWidget {
  final List<Map<String, dynamic>> orders;
  final VoidCallback onViewOrders;
  const DashboardContent({super.key, required this.orders, required this.onViewOrders});

  @override
  Widget build(BuildContext context) {
    final money = NumberFormat.currency(locale: 'en_US', symbol: 'EGP ', decimalDigits: 0);
    final total = orders.length;
    final revenue = orders.fold<double>(0, (s, o) => s + (o['amount'] as num).toDouble());
    final avg = total == 0 ? 0.0 : revenue / total;
    final pending = orders.where((o) => o['status'] == 'Pending').length;

    final statusCounts = <String, int>{};
    for (final s in orderStatusStyles.keys) {
      statusCounts[s] = orders.where((o) => o['status'] == s).length;
    }

    final revenueByRep = <String, double>{};
    for (final o in orders) {
      final rep = o['rep'] as String;
      revenueByRep[rep] = (revenueByRep[rep] ?? 0) + (o['amount'] as num).toDouble();
    }

    final recent = [...orders]..sort((a, b) => (b['date'] as DateTime).compareTo(a['date'] as DateTime));
    final recentTop = recent.take(6).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Dashboard', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, letterSpacing: -.3)),
          const SizedBox(height: 4),
          const Text(
            'Overview of order activity across the Coatings Division',
            style: TextStyle(fontSize: 13, color: AppColors.ink3),
          ),
          const SizedBox(height: 20),
          LayoutBuilder(
            builder: (context, c) {
              final cross = c.maxWidth > 900 ? 4 : (c.maxWidth > 560 ? 2 : 1);
              return GridView.count(
                crossAxisCount: cross,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 1.9,
                children: [
                  KpiCard(label: 'Total orders', value: '$total', icon: Icons.receipt_long_outlined),
                  KpiCard(label: 'Pending', value: '$pending', icon: Icons.hourglass_empty, accent: AppColors.neutral),
                  KpiCard(label: 'Revenue', value: money.format(revenue), icon: Icons.payments_outlined, accent: AppColors.success),
                  KpiCard(label: 'Avg. order value', value: money.format(avg), icon: Icons.show_chart, accent: AppColors.info),
                ],
              );
            },
          ),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, c) {
              final statusCard = _Card(title: 'Orders by status', child: StatusBarChart(counts: statusCounts));
              final repCard = _Card(title: 'Revenue by sales rep', child: RepRevenueList(revenueByRep: revenueByRep));
              if (c.maxWidth > 800) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: statusCard),
                    const SizedBox(width: 16),
                    Expanded(child: repCard),
                  ],
                );
              }
              return Column(children: [statusCard, const SizedBox(height: 16), repCard]);
            },
          ),
          const SizedBox(height: 16),
          _Card(
            title: 'Recent orders',
            trailing: TextButton(onPressed: onViewOrders, child: const Text('View all')),
            child: Column(
              children: recentTop.map((o) {
                final status = statusStyleFor(o['status'] as String?);
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    children: [
                      InitialsAvatar(name: o['rep'] as String, size: 24),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(o['customer'] as String,
                                maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                            Text(o['product'] as String,
                                maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11.5, color: AppColors.ink3)),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      StatusPill(label: status.label, color: status.color, background: status.bg),
                      const SizedBox(width: 12),
                      SizedBox(
                        width: 92,
                        child: Text(
                          money.format((o['amount'] as num).toDouble()),
                          textAlign: TextAlign.right,
                          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _Card extends StatelessWidget {
  final String title;
  final Widget child;
  final Widget? trailing;
  const _Card({required this.title, required this.child, this.trailing});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700))),
              if (trailing != null) trailing!,
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}
