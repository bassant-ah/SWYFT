import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/Models/EvaluationTrialCardModel.dart';

import 'package:swimmer_app/customs/EvaluationSkillsMertic.dart';

class TrialCard extends StatelessWidget {
  const TrialCard({super.key, required this.model});
  final TrialCardModel model;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'TIMED TRIAL TARGET',
                      style: style(10, FontWeight.w800, AppColors.activecolor),
                    ),
                    Text(model.title, style: style(16, FontWeight.w800)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${model.seconds.toStringAsFixed(2)}s',
                    style: style(22, FontWeight.w800, AppColors.activecolor),
                  ),
                  Text(
                    '${model.pbDiff.toStringAsFixed(2)}s PB',
                    style: style(10, FontWeight.w700),
                  ),
                ],
              ),
            ],
          ),
          for (final metric in model.metrics) SkillMetric(model: metric),
        ],
      ),
    );
  }
}
