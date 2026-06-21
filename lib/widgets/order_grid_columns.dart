import 'package:flutter/material.dart';
import 'package:om_data_grid/om_data_grid.dart';
import '../theme/status_styles.dart';

/// Builds the column set for the Orders grid. The `actions` column drives
/// the per-row right-click menu (View / Duplicate / Cancel); the grid-level
/// right-click menu (bulk actions, copy, sort, charts, …) is configured
/// separately on [OmDataGridConfiguration.contextMenuItems].
class OrderGridColumns {
  OrderGridColumns._();

  static Map<String, OmStateConfig> _stateConfigFrom(Map<String, StatusStyle> styles) {
    return styles.map(
      (key, style) => MapEntry(
        key,
        OmStateConfig(style: OmStateStyle.tinted, color: style.color, label: style.label),
      ),
    );
  }

  static List<OmGridColumnModel> build({
    required void Function(Map<String, dynamic> row) onView,
    required void Function(Map<String, dynamic> row) onDuplicate,
    required void Function(Map<String, dynamic> row) onCancel,
  }) {
    return [
      OmGridColumnModel(
        column: OmGridColumn(
          key: 'orderId',
          title: 'Order ID',
          width: 110,
          textAlign: TextAlign.left,
          type: OmGridRowTypeEnum.text,
        ),
      ),
      OmGridColumnModel(
        column: OmGridColumn(
          key: 'customer',
          title: 'Customer',
          width: 210,
          textAlign: TextAlign.left,
          type: OmGridRowTypeEnum.text,
          canBeXAxis: true,
        ),
      ),
      OmGridColumnModel(
        column: OmGridColumn(
          key: 'product',
          title: 'Product',
          width: 220,
          textAlign: TextAlign.left,
          type: OmGridRowTypeEnum.text,
        ),
      ),
      OmGridColumnModel(
        column: OmGridColumn(
          key: 'amount',
          title: 'Amount (EGP)',
          width: 140,
          textAlign: TextAlign.right,
          type: OmGridRowTypeEnum.double,
          decimalDigits: 2,
          thousandsSeparator: ',',
          decimalSeparator: '.',
          canBeYAxis: true,
        ),
      ),
      OmGridColumnModel(
        column: OmGridColumn(
          key: 'status',
          title: 'Status',
          width: 130,
          type: OmGridRowTypeEnum.state,
          stateConfig: _stateConfigFrom(orderStatusStyles),
        ),
      ),
      OmGridColumnModel(
        column: OmGridColumn(
          key: 'priority',
          title: 'Priority',
          width: 110,
          type: OmGridRowTypeEnum.state,
          stateConfig: _stateConfigFrom(orderPriorityStyles),
        ),
      ),
      OmGridColumnModel(
        column: OmGridColumn(
          key: 'rep',
          title: 'Sales Rep',
          width: 150,
          textAlign: TextAlign.left,
          type: OmGridRowTypeEnum.text,
        ),
      ),
      OmGridColumnModel(
        column: OmGridColumn(
          key: 'region',
          title: 'Region',
          width: 130,
          textAlign: TextAlign.left,
          type: OmGridRowTypeEnum.text,
        ),
      ),
      OmGridColumnModel(
        column: OmGridColumn(
          key: 'date',
          title: 'Order Date',
          width: 130,
          type: OmGridRowTypeEnum.date,
          customDateFormat: 'dd MMM yyyy',
        ),
      ),
      OmGridColumnModel(
        column: OmGridColumn(
          key: 'actions',
          title: '',
          width: 56,
          resizable: false,
          allowSorting: false,
          allowFiltering: false,
          type: OmGridRowTypeEnum.contextMenu,
          contextMenuOptions: [
            OmRowContextMenuItem(
              label: 'View details',
              icon: Icons.visibility_outlined,
              value: 'view',
              onTap: (row) => onView(row as Map<String, dynamic>),
            ),
            OmRowContextMenuItem(
              label: 'Duplicate order',
              icon: Icons.copy_outlined,
              value: 'duplicate',
              onTap: (row) => onDuplicate(row as Map<String, dynamic>),
            ),
            OmRowContextMenuItem(
              label: 'Cancel order',
              icon: Icons.cancel_outlined,
              value: 'cancel',
              onTap: (row) => onCancel(row as Map<String, dynamic>),
            ),
          ],
        ),
      ),
    ];
  }
}
