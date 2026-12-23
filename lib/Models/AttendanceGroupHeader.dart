class GroupHeaderModel {
  //////الجزء اللي فوق في الكارد/////

  final String session; // Morning Elite
  final String name; // Group A
  final String time;
  final String lanes;
  final String? upcomingText; ////بدات المجموعه ولا لسه////
  final int presentCount;
  final int totalCount;

  const GroupHeaderModel({
    required this.session,
    required this.name,
    required this.time,
    required this.lanes,
    required this.presentCount,
    required this.totalCount,
    this.upcomingText,
  });
  bool get isUpcoming => upcomingText != null;
}
