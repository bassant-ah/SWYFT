enum AttendanceStatus { pending, present, absent } ////ليها حالات ثابته/////

class SwimmerAttendanceModel {
  final String id;
  final String name;
  final int lane;
  final String focus; ////نوع التدريب/////
  final String? imageUrl;
  final String? checkInTime;
  final String? note;
  final AttendanceStatus status;

  const SwimmerAttendanceModel({
    required this.id,
    required this.name,
    required this.lane,
    required this.focus,
    this.imageUrl,
    this.checkInTime,
    this.note,
    this.status = AttendanceStatus.pending,
  });
}
