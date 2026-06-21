import 'package:flutter/material.dart';
import 'package:om_data_grid/om_data_grid.dart';
import '../theme/app_colors.dart';
import 'app_sidebar.dart';
import 'app_topbar.dart';
import 'order_detail_content.dart';
import 'stats_row.dart';

class DesktopOrdersView extends StatelessWidget {
  final List<Map<String, dynamic>> orders;
  final OmDataGridController controller;
  final Map<String, dynamic>? selectedOrder;
  final VoidCallback onAddOrder;
  final VoidCallback onCloseDetail;
  final void Function(Map<String, dynamic>) onSelectOrder;
  final void Function(Map<String, dynamic>) onMarkDelivered;
  final void Function(Map<String, dynamic>) onDuplicateOrder;
  final void Function(Map<String, dynamic>) onCancelOrder;

  const DesktopOrdersView({
    super.key,
    required this.orders,
    required this.controller,
    required this.selectedOrder,
    required this.onAddOrder,
    required this.onCloseDetail,
    required this.onSelectOrder,
    required this.onMarkDelivered,
    required this.onDuplicateOrder,
    required this.onCancelOrder,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Row(
          children: [
            const AppSidebar(),
            Expanded(
              child: Column(
                children: [
                  AppTopBar(controller: controller, onAddOrder: onAddOrder),
                  StatsRow(orders: orders),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          border: Border.all(color: AppColors.border),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: OmDataGrid(
                          controller: controller,
                          onRowTap: onSelectOrder,
                          onSelectionChanged: (_) {},
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        if (selectedOrder != null) ...[
          Positioned.fill(
            child: GestureDetector(
              onTap: onCloseDetail,
              child: Container(color: const Color(0x14000000)),
            ),
          ),
          Positioned(
            top: 0,
            bottom: 0,
            right: 0,
            width: 420,
            child: _DetailPanel(
              order: selectedOrder!,
              onClose: onCloseDetail,
              onMarkDelivered: () => onMarkDelivered(selectedOrder!),
              onDuplicate: () => onDuplicateOrder(selectedOrder!),
              onCancel: () => onCancelOrder(selectedOrder!),
            ),
          ),
        ],
      ],
    );
  }
}

class _DetailPanel extends StatelessWidget {
  final Map<String, dynamic> order;
  final VoidCallback onClose;
  final VoidCallback onMarkDelivered;
  final VoidCallback onDuplicate;
  final VoidCallback onCancel;

  const _DetailPanel({
    required this.order,
    required this.onClose,
    required this.onMarkDelivered,
    required this.onDuplicate,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 12,
      color: AppColors.surface,
      child: Container(
        decoration: const BoxDecoration(border: Border(left: BorderSide(color: AppColors.border))),
        child: Column(
          children: [
            Container(
              height: 56,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.border))),
              child: Row(
                children: [
                  const Text('Order details', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                  const Spacer(),
                  IconButton(icon: const Icon(Icons.close, size: 18), onPressed: onClose),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: OrderDetailContent(
                  order: order,
                  onMarkDelivered: onMarkDelivered,
                  onDuplicate: onDuplicate,
                  onCancel: onCancel,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
