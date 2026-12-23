//////الكارد بتاع اللعيبه المتفوقه
class Milestone {
  final String swimmerName;
  final String imageUrl;
  final String event; // 50m Freestyle
  final double time; // 26.4
  final double timeDiff; // -0.8
  final DateTime achievedAt;

  const Milestone({
    required this.swimmerName,
    required this.imageUrl,
    required this.event,
    required this.time,
    required this.timeDiff,
    required this.achievedAt,
  });
}
