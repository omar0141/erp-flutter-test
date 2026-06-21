import 'package:flutter/material.dart';
import '../shell/app_section.dart';
import '../theme/app_colors.dart';
import 'common.dart';

class AppSidebar extends StatelessWidget {
  final AppSection selected;
  final ValueChanged<AppSection> onSelect;
  const AppSidebar({super.key, required this.selected, required this.onSelect});

  static const _items = [
    (AppSection.dashboard, Icons.space_dashboard_outlined),
    (AppSection.orders, Icons.receipt_long_outlined),
    (AppSection.inventory, Icons.inventory_2_outlined),
    (AppSection.partners, Icons.groups_outlined),
    (AppSection.reports, Icons.bar_chart_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 232,
      color: AppColors.surface,
      decoration: const BoxDecoration(
        border: Border(right: BorderSide(color: AppColors.border)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const _Brand(),
          const SizedBox(height: 8),
          const _SectionLabel('Workspace'),
          for (final item in _items)
            _NavTile(
              icon: item.$2,
              label: item.$1.label,
              active: selected == item.$1,
              onTap: () => onSelect(item.$1),
            ),
          const SizedBox(height: 16),
          const _SectionLabel('Team'),
          const _TeamTile(name: 'Sara Hassan'),
          const _TeamTile(name: 'Youssef Adel'),
          const _TeamTile(name: 'Mona Farid'),
          const _TeamTile(name: 'Karim Said'),
          const Spacer(),
          const Divider(height: 1, color: AppColors.border),
          const _UserFooter(),
        ],
      ),
    );
  }
}

class _Brand extends StatelessWidget {
  const _Brand();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.border))),
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(color: AppColors.ink, borderRadius: BorderRadius.circular(6)),
            alignment: Alignment.center,
            child: const Icon(Icons.bolt, size: 14, color: Colors.white),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text('Atlas ERP', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, letterSpacing: -0.2)),
              Text('Coatings Division', style: TextStyle(fontSize: 11, color: AppColors.ink3)),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
      child: Text(
        text.toUpperCase(),
        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.ink3, letterSpacing: .6),
      ),
    );
  }
}

class _NavTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;
  const _NavTile({required this.icon, required this.label, required this.onTap, this.active = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
      child: Material(
        color: active ? AppColors.hover : Colors.transparent,
        borderRadius: BorderRadius.circular(6),
        child: InkWell(
          borderRadius: BorderRadius.circular(6),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
            child: Row(
              children: [
                Icon(icon, size: 16, color: active ? AppColors.ink : AppColors.ink3),
                const SizedBox(width: 9),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    color: active ? AppColors.ink : AppColors.ink2,
                    fontWeight: active ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TeamTile extends StatelessWidget {
  final String name;
  const _TeamTile({required this.name});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      child: Row(
        children: [
          InitialsAvatar(name: name, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(name, style: const TextStyle(fontSize: 12.5, color: AppColors.ink2), overflow: TextOverflow.ellipsis),
          ),
        ],
      ),
    );
  }
}

class _UserFooter extends StatelessWidget {
  const _UserFooter();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: const [
          InitialsAvatar(name: 'Omar Taha', size: 26),
          SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Omar Taha', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600)),
                Text('Operations Lead', style: TextStyle(fontSize: 11, color: AppColors.ink3)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
