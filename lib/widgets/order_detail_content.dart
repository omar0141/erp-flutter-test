import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../theme/app_colors.dart';
import '../theme/status_styles.dart';
import 'common.dart';

class OrderDetailContent extends StatelessWidget {
  final Map<String, dynamic> order;
  final VoidCallback onMarkDelivered;
  final VoidCallback onDuplicate;
  final VoidCallback onCancel;

  const OrderDetailContent({
    super.key,
    required this.order,
    required this.onMarkDelivered,
    required this.onDuplicate,
    required this.onCancel,
  });

  static final _money = NumberFormat.currency(locale: 'en_US', symbol: 'EGP ', decimalDigits: 2);
  static final _date = DateFormat('dd MMM yyyy');

  @override
  Widget build(BuildContext context) {
    final status = statusStyleFor(order['status'] as String?);
    final priority = priorityStyleFor(order['priority'] as String?);
    final amount = (order['amount'] as num).toDouble();
    final date = order['date'] as DateTime;
    final isCancelled = order['status'] == 'Cancelled';
    final isDelivered = order['status'] == 'Delivered';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            StatusPill(label: status.label, color: status.color, background: status.bg),
            const SizedBox(width: 8),
            StatusPill(label: priority.label, color: priority.color, background: priority.bg),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          order['orderId'] as String,
          style: const TextStyle(fontSize: 11, color: AppColors.ink3, fontWeight: FontWeight.w600, letterSpacing: .4),
        ),
        const SizedBox(height: 4),
        Text(
          order['customer'] as String,
          style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700, letterSpacing: -0.3, color: AppColors.ink),
        ),
        const SizedBox(height: 22),
        _field('Product', order['product'] as String),
        _fieldPair('Amount', _money.format(amount), 'Region', order['region'] as String),
        _fieldPairWidget(
          'Sales rep',
          Row(
            children: [
              InitialsAvatar(name: order['rep'] as String, size: 20),
              const SizedBox(width: 6),
              Text(order['rep'] as String, style: const TextStyle(fontSize: 14, color: AppColors.ink)),
            ],
          ),
          'Order date',
          Text(_date.format(date), style: const TextStyle(fontSize: 14, color: AppColors.ink)),
        ),
        const SizedBox(height: 8),
        const Divider(color: AppColors.border, height: 1),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            OutlinedButton.icon(
              onPressed: onDuplicate,
              icon: const Icon(Icons.copy_outlined, size: 16),
              label: const Text('Duplicate'),
            ),
            OutlinedButton.icon(
              onPressed: isCancelled ? null : onCancel,
              icon: const Icon(Icons.cancel_outlined, size: 16, color: AppColors.danger),
              label: const Text('Cancel order', style: TextStyle(color: AppColors.danger)),
              style: OutlinedButton.styleFrom(side: const BorderSide(color: AppColors.dangerBorder)),
            ),
            ElevatedButton.icon(
              onPressed: (isCancelled || isDelivered) ? null : onMarkDelivered,
              icon: const Icon(Icons.local_shipping_outlined, size: 16),
              label: const Text('Mark delivered'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _label(String text) => Text(
        text.toUpperCase(),
        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.ink3, letterSpacing: .5),
      );

  Widget _field(String label, String value) => Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _label(label),
            const SizedBox(height: 3),
            Text(value, style: const TextStyle(fontSize: 14, color: AppColors.ink)),
          ],
        ),
      );

  Widget _fieldPair(String label1, String value1, String label2, String value2) => _fieldPairWidget(
        label1,
        Text(value1, style: const TextStyle(fontSize: 14, color: AppColors.ink)),
        label2,
        Text(value2, style: const TextStyle(fontSize: 14, color: AppColors.ink)),
      );

  Widget _fieldPairWidget(String label1, Widget value1, String label2, Widget value2) => Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [_label(label1), const SizedBox(height: 4), value1],
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [_label(label2), const SizedBox(height: 4), value2],
              ),
            ),
          ],
        ),
      );
}
