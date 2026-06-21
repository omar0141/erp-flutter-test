import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/status_styles.dart';

/// Simple vertical bar chart — deliberately built from plain `Container`s
/// instead of a charting package, so there's no extra dependency / version
/// risk for a handful of bars.
class StatusBarChart extends StatelessWidget {
  final Map<String, int> counts;
  const StatusBarChart({super.key, required this.counts});

  @override
  Widget build(BuildContext context) {
    final maxV = counts.values.fold<int>(0, (m, v) => v > m ? v : m).clamp(1, 1 << 30);
    return SizedBox(
      height: 170,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: counts.entries.map((e) {
          final style = statusStyleFor(e.key);
          final h = 110.0 * (e.value / maxV);
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text('${e.value}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.ink)),
                  const SizedBox(height: 6),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    height: h < 6 ? 6 : h,
                    decoration: BoxDecoration(
                      color: style.color.withOpacity(.85),
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    e.key,
                    style: const TextStyle(fontSize: 10.5, color: AppColors.ink3),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

/// Ranked horizontal-bar list — same "no extra dependency" reasoning as
/// [StatusBarChart], using [LinearProgressIndicator] as a ready-made bar.
class RepRevenueList extends StatelessWidget {
  final Map<String, double> revenueByRep;
  const RepRevenueList({super.key, required this.revenueByRep});

  @override
  Widget build(BuildContext context) {
    final entries = revenueByRep.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    final maxV = entries.isEmpty ? 1.0 : entries.first.value;

    return Column(
      children: entries.map((e) {
        final pct = maxV == 0 ? 0.0 : (e.value / maxV).clamp(0.0, 1.0);
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(e.key, style: const TextStyle(fontSize: 12.5, color: AppColors.ink, fontWeight: FontWeight.w600)),
                  ),
                  Text('EGP ${e.value.toStringAsFixed(0)}', style: const TextStyle(fontSize: 12, color: AppColors.ink3)),
                ],
              ),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(3),
                child: LinearProgressIndicator(
                  value: pct,
                  minHeight: 6,
                  backgroundColor: AppColors.hover,
                  valueColor: const AlwaysStoppedAnimation(AppColors.ink),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
