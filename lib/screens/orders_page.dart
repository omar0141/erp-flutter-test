import 'package:flutter/material.dart';
import 'package:om_data_grid/om_data_grid.dart';
import '../data/dummy_orders.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/desktop_orders_view.dart';
import '../widgets/mobile_orders_view.dart';
import '../widgets/order_grid_columns.dart';

/// Below this width we switch to the mobile (card-based) layout.
const double kDesktopBreakpoint = 900;

class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  late List<Map<String, dynamic>> _orders;
  late OmDataGridController _controller;
  Map<String, dynamic>? _selectedOrder;

  @override
  void initState() {
    super.initState();
    _orders = dummyOrders.map((o) => Map<String, dynamic>.from(o)).toList();
    _controller = OmDataGridController(
      data: _orders,
      columnModels: OrderGridColumns.build(
        onView: _openDetail,
        onDuplicate: _duplicateOrder,
        onCancel: _cancelOrder,
      ),
      configuration: _buildConfig(),
    );
    _controller.updateColumnAggregation('amount', OmAggregationType.sum);
  }

  OmDataGridConfiguration _buildConfig() {
    return OmDataGridConfiguration.fromTheme(
      theme: AppTheme.gridTheme,
      rowHeight: 52,
      headerHeight: 46,
      minColumnWidth: 90,
      allowSorting: true,
      allowColumnReordering: true,
      selectionMode: OmSelectionMode.multiple,
      allowPagination: true,
      rowsPerPage: 8,
      rowsPerPageOptions: const [8, 16, 24, 50],
      paginationMode: OmPaginationMode.pages,
      frozenColumnCount: 1,
      footerFrozenColumnCount: 1,
      showGlobalSearch: false,
      showQuickSearch: false,
      showSettingsButton: true,
      showClearFiltersButton: true,
      enableGrouping: true,
      allowGrouping: true,
      showGroupingPanel: false,
      showColumnsTab: true,
      showFiltersTab: true,
      showChartsMenuItem: true,
      quickFilters: const [
        OmQuickFilterConfig(columnKey: 'status', isMultiSelect: true, showTitle: true),
        OmQuickFilterConfig(columnKey: 'priority', isMultiSelect: true, showTitle: true),
      ],
      contextMenuItems: [
        OmDataGridContextMenuItem(
          label: 'Mark as Delivered',
          icon: Icons.local_shipping_outlined,
          value: 'mark_delivered',
          onPressed: (rows, _) => _bulkUpdateStatus(rows, 'Delivered'),
        ),
        OmDataGridContextMenuItem(
          label: 'Delete selected',
          icon: Icons.delete_outline,
          value: 'delete_selected',
          isDestructive: true,
          onPressed: (rows, _) => _bulkDelete(rows),
        ),
      ],
    );
  }

  void _openDetail(Map<String, dynamic> row) => setState(() => _selectedOrder = row);

  void _closeDetail() => setState(() => _selectedOrder = null);

  void _duplicateOrder(Map<String, dynamic> row) {
    final copy = Map<String, dynamic>.from(row);
    copy['id'] = DateTime.now().millisecondsSinceEpoch;
    copy['orderId'] = '${row['orderId']}-COPY';
    copy['status'] = 'Pending';
    copy['date'] = DateTime.now();
    setState(() => _orders = [..._orders, copy]);
    _controller.updateData(_orders);
    _toast('Order duplicated as ${copy['orderId']}');
  }

  void _cancelOrder(Map<String, dynamic> row) {
    setState(() {
      final idx = _orders.indexWhere((o) => o['id'] == row['id']);
      if (idx != -1) _orders[idx] = {..._orders[idx], 'status': 'Cancelled'};
      if (_selectedOrder != null && _selectedOrder!['id'] == row['id']) {
        _selectedOrder = {...row, 'status': 'Cancelled'};
      }
    });
    _controller.updateData(_orders);
    _toast('Order ${row['orderId']} cancelled');
  }

  void _markDelivered(Map<String, dynamic> row) => _bulkUpdateStatus([row], 'Delivered');

  void _bulkUpdateStatus(List<Map<String, dynamic>> rows, String status) {
    final ids = rows.map((r) => r['id']).toSet();
    setState(() {
      _orders = _orders.map((o) => ids.contains(o['id']) ? {...o, 'status': status} : o).toList();
      if (_selectedOrder != null && ids.contains(_selectedOrder!['id'])) {
        _selectedOrder = {..._selectedOrder!, 'status': status};
      }
    });
    _controller.updateData(_orders);
    _toast('${rows.length} order(s) marked as $status');
  }

  void _bulkDelete(List<Map<String, dynamic>> rows) {
    final ids = rows.map((r) => r['id']).toSet();
    setState(() {
      _orders = _orders.where((o) => !ids.contains(o['id'])).toList();
      if (_selectedOrder != null && ids.contains(_selectedOrder!['id'])) {
        _selectedOrder = null;
      }
    });
    _controller.updateData(_orders);
    _toast('${rows.length} order(s) deleted');
  }

  void _addOrder() {
    final newOrder = <String, dynamic>{
      'id': DateTime.now().millisecondsSinceEpoch,
      'orderId': 'ORD-${2300 + _orders.length + 1}',
      'customer': 'New Customer',
      'product': 'Exterior Acrylic Paint 20L',
      'amount': 4200.0,
      'status': 'Pending',
      'priority': 'Medium',
      'rep': 'Sara Hassan',
      'date': DateTime.now(),
      'region': 'Cairo',
    };
    setState(() => _orders = [..._orders, newOrder]);
    _controller.updateData(_orders);
    _toast('New order created');
  }

  void _toast(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.ink,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth >= kDesktopBreakpoint;
          if (isDesktop) {
            return DesktopOrdersView(
              orders: _orders,
              controller: _controller,
              selectedOrder: _selectedOrder,
              onAddOrder: _addOrder,
              onCloseDetail: _closeDetail,
              onSelectOrder: _openDetail,
              onMarkDelivered: _markDelivered,
              onDuplicateOrder: _duplicateOrder,
              onCancelOrder: _cancelOrder,
            );
          }
          return MobileOrdersView(
            orders: _orders,
            controller: _controller,
            onAddOrder: _addOrder,
            onMarkDelivered: _markDelivered,
            onDuplicateOrder: _duplicateOrder,
            onCancelOrder: _cancelOrder,
          );
        },
      ),
    );
  }
}
