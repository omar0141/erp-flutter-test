import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:om_data_grid/om_data_grid.dart';
import '../theme/app_colors.dart';
import '../theme/status_styles.dart';
import 'common.dart';
import 'order_detail_content.dart';

class MobileOrdersView extends StatefulWidget {
  final List<Map<String, dynamic>> orders;
  final OmDataGridController controller;
  final VoidCallback onAddOrder;
  final void Function(Map<String, dynamic>) onMarkDelivered;
  final void Function(Map<String, dynamic>) onDuplicateOrder;
  final void Function(Map<String, dynamic>) onCancelOrder;

  const MobileOrdersView({
    super.key,
    required this.orders,
    required this.controller,
    required this.onAddOrder,
    required this.onMarkDelivered,
    required this.onDuplicateOrder,
    required this.onCancelOrder,
  });

  @override
  State<MobileOrdersView> createState() => _MobileOrdersViewState();
}

class _MobileOrdersViewState extends State<MobileOrdersView> {
  void _openSheet(Map<String, dynamic> order) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (sheetCtx) {
        return DraggableScrollableSheet(
          initialChildSize: 0.62,
          minChildSize: 0.4,
          maxChildSize: 0.92,
          expand: false,
          builder: (_, scrollController) {
            return SingleChildScrollView(
              controller: scrollController,
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 36,
                      height: 4,
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(color: AppColors.border2, borderRadius: BorderRadius.circular(2)),
                    ),
                  ),
                  OrderDetailContent(
                    order: order,
                    onMarkDelivered: () {
                      widget.onMarkDelivered(order);
                      Navigator.pop(sheetCtx);
                    },
                    onDuplicate: () {
                      widget.onDuplicateOrder(order);
                      Navigator.pop(sheetCtx);
                    },
                    onCancel: () {
                      widget.onCancelOrder(order);
                      Navigator.pop(sheetCtx);
                    },
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        surfaceTintColor: AppColors.surface,
        elevation: 0,
        scrolledUnderElevation: 0,
        foregroundColor: AppColors.ink,
        titleSpacing: 16,
        title: const Text('Orders', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 17)),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: AppColors.border),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.ink,
        onPressed: widget.onAddOrder,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: AppSearchField(
              hint: 'Search orders…',
              onChanged: widget.controller.updateGlobalSearchText,
            ),
          ),
          Expanded(
            child: OmMobileDataGrid(
              controller: widget.controller,
              viewType: OmMobileViewType.list,
              scrollMode: OmMobileScrollMode.pagination,
              contentPadding: const EdgeInsets.fromLTRB(12, 4, 12, 90),
              cardBuilder: (row, cols, searchTerm) => _OrderCard(
                order: row as Map<String, dynamic>,
                onTap: () => _openSheet(row),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  final Map<String, dynamic> order;
  final VoidCallback onTap;
  const _OrderCard({required this.order, required this.onTap});

  static final _money = NumberFormat.currency(locale: 'en_US', symbol: 'EGP ', decimalDigits: 0);
  static final _date = DateFormat('dd MMM');

  @override
  Widget build(BuildContext context) {
    final status = statusStyleFor(order['status'] as String?);
    final priority = priorityStyleFor(order['priority'] as String?);
    final amount = (order['amount'] as num).toDouble();
    final date = order['date'] as DateTime;

    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.surface,
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Container(
                width: 4,
                height: 64,
                decoration: BoxDecoration(
                  color: priority.color,
                  borderRadius: const BorderRadius.horizontal(left: Radius.circular(10)),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              order['customer'] as String,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.ink),
                            ),
                          ),
                          const SizedBox(width: 8),
                          StatusPill(label: status.label, color: status.color, background: status.bg),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        order['product'] as String,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 12.5, color: AppColors.ink2),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          InitialsAvatar(name: order['rep'] as String, size: 18),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              order['rep'] as String,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 11.5, color: AppColors.ink3),
                            ),
                          ),
                          Text(_date.format(date), style: const TextStyle(fontSize: 11.5, color: AppColors.ink3)),
                          const SizedBox(width: 10),
                          Text(
                            _money.format(amount),
                            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.ink),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
