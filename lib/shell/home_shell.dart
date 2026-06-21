import 'package:flutter/material.dart';
import 'package:om_data_grid/om_data_grid.dart';
import '../data/dummy_orders.dart';
import '../screens/dashboard_page.dart';
import '../screens/placeholder_page.dart';
import '../shell/app_section.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/app_sidebar.dart';
import '../widgets/desktop_orders_view.dart';
import '../widgets/mobile_orders_view.dart';
import '../widgets/order_form.dart';
import '../widgets/order_grid_columns.dart';

const double kDesktopBreakpoint = 900;

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  AppSection _section = AppSection.dashboard;

  late List<Map<String, dynamic>> _orders;
  late OmDataGridController _controller;
  Map<String, dynamic>? _selectedOrder;

  static const _reps = ['Sara Hassan', 'Youssef Adel', 'Mona Farid', 'Karim Said'];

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

  /// Every color below flows from the same `AppColors` tokens as the rest of
  /// the app — this is what was missing before: the grid was only getting a
  /// 3-color seed theme, so its side panel rail, pagination footer and menus
  /// were still using the package's stock colors instead of ours.
  OmDataGridConfiguration _buildConfig() {
    return OmDataGridConfiguration.fromTheme(
      theme: AppTheme.gridTheme,
      rowHeight: 50,
      headerHeight: 44,
      minColumnWidth: 90,
      allowSorting: true,
      allowColumnReordering: true,
      selectionMode: OmSelectionMode.multiple,
      allowPagination: true,
      rowsPerPage: 10,
      rowsPerPageOptions: const [10, 25, 50],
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
      headerBackgroundColor: AppColors.bg,
      headerForegroundColor: AppColors.ink2,
      headerTextStyle: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, letterSpacing: .3, color: AppColors.ink2),
      gridBackgroundColor: AppColors.surface,
      gridBorderColor: AppColors.border,
      rowBorderColor: AppColors.border,
      rowHoverColor: AppColors.hover,
      selectedRowColor: const Color(0x14090909),
      filterIconColor: AppColors.ink3,
      sortIconColor: AppColors.ink3,
      paginationBackgroundColor: AppColors.surface,
      paginationSelectedBackgroundColor: AppColors.ink,
      paginationSelectedForegroundColor: Colors.white,
      paginationUnselectedBackgroundColor: AppColors.surface,
      paginationUnselectedForegroundColor: AppColors.ink3,
      paginationTextColor: AppColors.ink2,
      menuBackgroundColor: AppColors.surface,
      menuTextColor: AppColors.ink2,
      dialogBackgroundColor: AppColors.surface,
      contextMenuTextColor: AppColors.ink,
      contextMenuIconColor: AppColors.ink2,
      contextMenuDestructiveColor: AppColors.danger,
      sidePanelConfiguration: OmSidePanelConfiguration(
        backgroundColor: AppColors.bg,
        activeTabColor: AppColors.surface,
        inactiveTabColor: Colors.transparent,
        activeIconColor: AppColors.ink,
        inactiveIconColor: AppColors.ink3,
        collapsedWidth: 38,
      ),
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

  void _createOrder(OrderFormResult r) {
    final newOrder = <String, dynamic>{
      'id': DateTime.now().millisecondsSinceEpoch,
      'orderId': 'ORD-${2300 + _orders.length + 1}',
      'customer': r.customer,
      'product': r.product,
      'amount': r.amount,
      'status': r.status,
      'priority': r.priority,
      'rep': r.rep,
      'date': r.date,
      'region': r.region,
    };
    setState(() => _orders = [..._orders, newOrder]);
    _controller.updateData(_orders);
    _toast('Order ${newOrder['orderId']} created');
  }

  void _openNewOrderForm({required bool isDesktop}) {
    if (isDesktop) {
      showDialog(context: context, builder: (_) => OrderFormDialog(reps: _reps, onSubmit: _createOrder));
    } else {
      Navigator.push(context, MaterialPageRoute(builder: (_) => OrderFormPage(reps: _reps, onSubmit: _createOrder)));
    }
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

  Widget _pageFor(AppSection section, bool isDesktop) {
    switch (section) {
      case AppSection.dashboard:
        return DashboardContent(orders: _orders, onViewOrders: () => setState(() => _section = AppSection.orders));
      case AppSection.orders:
        return isDesktop
            ? DesktopOrdersContent(
                orders: _orders,
                controller: _controller,
                selectedOrder: _selectedOrder,
                onAddOrder: () => _openNewOrderForm(isDesktop: true),
                onCloseDetail: _closeDetail,
                onSelectOrder: _openDetail,
                onMarkDelivered: _markDelivered,
                onDuplicateOrder: _duplicateOrder,
                onCancelOrder: _cancelOrder,
              )
            : OrdersMobileContent(
                orders: _orders,
                controller: _controller,
                onMarkDelivered: _markDelivered,
                onDuplicateOrder: _duplicateOrder,
                onCancelOrder: _cancelOrder,
              );
      case AppSection.inventory:
        return const PlaceholderContent(
          title: 'Inventory',
          description: 'Stock levels, warehouse transfers and reorder thresholds will live here.',
          icon: Icons.inventory_2_outlined,
        );
      case AppSection.partners:
        return const PlaceholderContent(
          title: 'Partners',
          description: 'Distributor and contractor accounts, contracts and payouts will live here.',
          icon: Icons.groups_outlined,
        );
      case AppSection.reports:
        return const PlaceholderContent(
          title: 'Reports',
          description: 'Exportable financial and operational reports will live here.',
          icon: Icons.bar_chart_outlined,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth >= kDesktopBreakpoint;
          if (isDesktop) {
            return Row(
              children: [
                AppSidebar(selected: _section, onSelect: (s) => setState(() => _section = s)),
                Expanded(child: _pageFor(_section, true)),
              ],
            );
          }
          return _MobileShell(
            section: _section,
            onSelect: (s) => setState(() => _section = s),
            onAddOrder: () => _openNewOrderForm(isDesktop: false),
            child: _pageFor(_section, false),
          );
        },
      ),
    );
  }
}

class _MobileShell extends StatelessWidget {
  final AppSection section;
  final ValueChanged<AppSection> onSelect;
  final VoidCallback onAddOrder;
  final Widget child;

  const _MobileShell({
    required this.section,
    required this.onSelect,
    required this.onAddOrder,
    required this.child,
  });

  static const _items = [
    (AppSection.dashboard, Icons.space_dashboard_outlined),
    (AppSection.orders, Icons.receipt_long_outlined),
    (AppSection.inventory, Icons.inventory_2_outlined),
    (AppSection.partners, Icons.groups_outlined),
    (AppSection.reports, Icons.bar_chart_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    final selectedIndex = _items.indexWhere((i) => i.$1 == section);
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        surfaceTintColor: AppColors.surface,
        elevation: 0,
        scrolledUnderElevation: 0,
        foregroundColor: AppColors.ink,
        titleSpacing: 16,
        title: Text(section.label, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 17)),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: AppColors.border),
        ),
      ),
      floatingActionButton: section == AppSection.orders
          ? FloatingActionButton(backgroundColor: AppColors.ink, onPressed: onAddOrder, child: const Icon(Icons.add, color: Colors.white))
          : null,
      body: child,
      bottomNavigationBar: NavigationBar(
        backgroundColor: AppColors.surface,
        indicatorColor: AppColors.hover,
        selectedIndex: selectedIndex < 0 ? 0 : selectedIndex,
        onDestinationSelected: (i) => onSelect(_items[i].$1),
        destinations: _items
            .map((i) => NavigationDestination(icon: Icon(i.$2, size: 20), label: i.$1.label))
            .toList(),
      ),
    );
  }
}
