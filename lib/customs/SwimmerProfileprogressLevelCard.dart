import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/Models/SwimmerProfileProgressLevelCard.dart';

class LevelProgressCard extends StatelessWidget {
  const LevelProgressCard({super.key, required this.level});
  final LevelProgressModel level;//////////SwimmerProfileProgreesLevelCard////////

  @override
  Widget build(BuildContext context) {
    const white70 = Color(0xB3FFFFFF);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.navy,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0x26FFFFFF),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.workspace_premium,
                  size: 20,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      level.title,
                      style: style(16, FontWeight.bold, Colors.white),
                    ),
                    Text(
                      'Next: ${level.nextLevel}',
                      style: style(12, FontWeight.w500, white70),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0x26FFFFFF),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${(level.progress * 100).round()}%',
                  style: style(14, FontWeight.bold, Colors.white),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: level.progress,
              minHeight: 10,
              backgroundColor: const Color(0x26FFFFFF),
              valueColor: const AlwaysStoppedAnimation(AppColors.aqua),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Current: ${level.currentStandard}',
                style: style(12, FontWeight.w500, white70),
              ),
              Text(
                'Target: ${level.targetGoal}',
                style: style(12, FontWeight.w500, white70),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
