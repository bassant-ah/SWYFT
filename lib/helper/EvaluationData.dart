import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/Models/EvaluationSkillMetric.dart';
import 'package:swimmer_app/Models/EvaluationSwimmerCard.dart';
import 'package:swimmer_app/Models/EvaluationTopBar.dart';
import 'package:swimmer_app/Models/EvaluationTrialCardModel.dart';


class AssessmentData {
  static const topBar = TopBarModel(session: 14);
  static const swimmer = AssessmentSwimmerModel(name: 'Ahmed Khalil', level: 5, info: 'Group A • Lane 4 • Squad Elite', imageUrl: null);
 static const trials = ["morningTrial", "drillsTrial", "enduranceTrial"];
  static const trial = TrialCardModel(
    title: 'Oct 24 • 50m Free Sprint Time-Trial',
    seconds: 23.84,
    pbDiff: -0.42,
    metrics: [
      SkillMetricModel(title: 'Dive & Breakout Velocity', rating: 'Excellent', score: 4.8, icon: Icons.rocket_launch, color: AppColors.aqua),
      SkillMetricModel(title: 'Stroke Rate & Cadence', rating: 'Optimal', score: 4.5, icon: Icons.speed, color: AppColors.activecolor),
      SkillMetricModel(title: 'Flip Turn Speed', rating: 'Good', score: 4.2, icon: Icons.chevron_right, color: AppColors.navy),
      SkillMetricModel(title: 'Breathing Rhythm', rating: 'Developing', score: 4.0, icon: Icons.air, color: Color(0xFFF59E0B)),
    ],
  );
  static const note = 'Ahmed demonstrated sharp entry power off the blocks. Needs to keep head aligned during the breath cycle at 35m mark.';
}
