import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/Models/SwimmerProfileStateModel.dart';

class ProfileStatsRow extends StatelessWidget {
  const ProfileStatsRow({super.key, required this.stats});
  final SwimmerStatsModel stats;//////////SwimmerProfileStateModel//////////////////////

  @override
  Widget build(BuildContext context) {
    final improved = stats.pbChange <= 0;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _StatCard(
              label: 'SEASON PB',
              value: stats.seasonPb.toStringAsFixed(2),
              unit: 's',
              footerIcon: improved ? Icons.trending_down : Icons.trending_up,
              footer: '${stats.pbChange.abs().toStringAsFixed(2)}s',
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _StatCard(
              label: 'ATTENDANCE',
              value: stats.attendancePercent.toStringAsFixed(1),
              unit: '%',
              footerIcon: Icons.check_circle_outline,
              footer: '${stats.attendedSets}/${stats.totalSets} Sets',
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _StatCard(
              label: 'STROKE RATE',
              value: '${stats.strokeRate}',
              unit: 'spm',
              footerIcon: Icons.speed,
              footer: stats.cadenceLabel,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.unit,
    required this.footerIcon,
    required this.footer,
  });
  final String label, value, unit, footer;
  final IconData footerIcon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.basic,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: style(11, FontWeight.bold, AppColors.label)),
          const SizedBox(height: 8),
          Text.rich(
            TextSpan(
              text: value,
              style: style(22, FontWeight.w800),
              children: [
                TextSpan(
                  text: unit,
                  style: style(12, FontWeight.w500, AppColors.label),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(footerIcon, size: 14, color: AppColors.activecolor),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  footer,
                  style: style(11, FontWeight.bold, AppColors.activecolor),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
