import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/Models/SwimmerProfileStrokeSkilles.dart';

class StrokeCompetencyCard extends StatelessWidget {
  const StrokeCompetencyCard({super.key, required this.skills});
  final List<StrokeSkillModel> skills;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text('Stroke Competency',
                    style: style(20, FontWeight.w800)),
              ),
              const Icon(Icons.sports_score,
                  size: 20, color: AppColors.activecolor),
            ],
          ),
          const SizedBox(height: 14),
          for (final s in skills) ...[
            _SkillRow(skill: s),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}

class _SkillRow extends StatelessWidget {
  const _SkillRow({required this.skill});
  final StrokeSkillModel skill;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            const Icon(Icons.circle, size: 8, color: AppColors.activecolor),
            const SizedBox(width: 8),
            Text(skill.stroke, style: style(14, FontWeight.bold)),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                skill.skill,
                textAlign: TextAlign.end,
                overflow: TextOverflow.ellipsis,
                style: style(13, FontWeight.w500, Colors.grey.shade700),
              ),
            ),
            const SizedBox(width: 8),
            Text('${skill.percent}%', style: style(14, FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: skill.percent / 100,
            minHeight: 10,
            backgroundColor: AppColors.smallcontanir,
            valueColor: const AlwaysStoppedAnimation(AppColors.activecolor),
          ),
        ),
      ],
    );
  }
}