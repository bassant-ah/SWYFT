class SwimmerStatsModel {////////////داتا بتاعت المربعات الصغيره بتاعت البروفيل/////
  final double seasonPb; // 26.42 (seconds)
  final double pbChange; // -0.38 (سالب = تحسن)
  final double attendancePercent; // 96.8
  final int attendedSets; // 24
  final int totalSets; // 25
  final int strokeRate; // 48 spm
  final String cadenceLabel; // High Cadence

  const SwimmerStatsModel({
    required this.seasonPb,
    required this.pbChange,
    required this.attendancePercent,
    required this.attendedSets,
    required this.totalSets,
    required this.strokeRate,
    required this.cadenceLabel,
  });
}
