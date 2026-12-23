import 'package:swimmer_app/Models/SwimmerProfileProgressPoint.dart';

class ProgressionModel {
  final String event; // 50m Freestyle
  final double pbTime; // 26.4
  final List<ProgressPointModel> points; // آخر 6 شهور

  const ProgressionModel({
    required this.event,
    required this.pbTime,
    required this.points,
  });
}
