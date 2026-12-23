import 'package:swimmer_app/Models/EvaluationSkillMetric.dart';
///ده الكارد كله كامل////
class TrialCardModel {
  final String title;
  final double seconds;
  final double pbDiff;
  final List<SkillMetricModel> metrics;

  const TrialCardModel({
    required this.title,
    required this.seconds,
    required this.pbDiff,
    required this.metrics,
  });
}
