import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';

import 'package:swimmer_app/Models/AttendanceStatusChip.dart';
import 'package:swimmer_app/Models/EvaluationSkillMetric.dart';

import 'package:swimmer_app/customs/AttendenceStatechip.dart';

class SkillMetric extends StatelessWidget {
  const SkillMetric({super.key, required this.model});
  final SkillMetricModel model;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.basic,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(model.icon, size: 16, color: model.color),
              const SizedBox(width: 6),
              Expanded(
                child: Text(model.title, style: style(12, FontWeight.w700)),
              ),
              StatusChip(
                model: StatusChipModel(
                  text: model.rating,
                  background: model.color.withOpacity(0.15),
                  color: AppColors.navy,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                model.score.toStringAsFixed(1),
                style: style(18, FontWeight.w800),
              ),
              Text('/5', style: style(10, FontWeight.w500, Colors.blueGrey)),
            ],
          ),
          const SizedBox(height: 6),
          LinearProgressIndicator(
            value: model.score / 5,
            minHeight: 7,
            borderRadius: BorderRadius.circular(8),
            color: model.color,
            backgroundColor: Colors.white,
          ),
        ],
      ),
    );
  }
}
