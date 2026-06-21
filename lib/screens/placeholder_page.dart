import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class PlaceholderContent extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  const PlaceholderContent({super.key, required this.title, required this.description, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(color: AppColors.hover, borderRadius: BorderRadius.circular(14)),
              alignment: Alignment.center,
              child: Icon(icon, size: 26, color: AppColors.ink3),
            ),
            const SizedBox(height: 16),
            Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Text(
              description,
              style: const TextStyle(fontSize: 13, color: AppColors.ink3),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(color: AppColors.neutralBg, borderRadius: BorderRadius.circular(100)),
              child: const Text('Coming soon', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.neutral)),
            ),
          ],
        ),
      ),
    );
  }
}
