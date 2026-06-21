import 'package:flutter/material.dart';
import 'package:om_data_grid/om_data_grid.dart';
import '../theme/app_colors.dart';
import 'common.dart';

class AppTopBar extends StatefulWidget {
  final OmDataGridController controller;
  final VoidCallback onAddOrder;
  const AppTopBar({super.key, required this.controller, required this.onAddOrder});

  @override
  State<AppTopBar> createState() => _AppTopBarState();
}

class _AppTopBarState extends State<AppTopBar> {
  final _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          const Text(
            'Orders',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, letterSpacing: -0.2),
          ),
          const SizedBox(width: 24),
          Expanded(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 340),
              child: AppSearchField(
                controller: _searchCtrl,
                hint: 'Search orders, customers, reps…',
                onChanged: widget.controller.updateGlobalSearchText,
              ),
            ),
          ),
          const SizedBox(width: 12),
          OutlinedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Export is a demo placeholder'), behavior: SnackBarBehavior.floating),
              );
            },
            icon: const Icon(Icons.ios_share, size: 15),
            label: const Text('Export'),
          ),
          const SizedBox(width: 8),
          ElevatedButton.icon(
            onPressed: widget.onAddOrder,
            icon: const Icon(Icons.add, size: 16, color: Colors.white),
            label: const Text('New order'),
          ),
          const SizedBox(width: 16),
          const InitialsAvatar(name: 'Omar Taha', size: 30),
        ],
      ),
    );
  }
}
