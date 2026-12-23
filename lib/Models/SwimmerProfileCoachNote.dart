class CoachNoteModel {
  final int id;
  final String note;
  final DateTime recordedAt;
  final String sessionName; // Turn Analysis Set
  final bool isVerified;
  final String coachName; // Coach Alex Rivera
  final String coachRole; // Head Coach, Sprint Division
  final String? coachImageUrl; // ممكن تبقى null

  const CoachNoteModel({
    required this.id,
    required this.note,
    required this.recordedAt,
    required this.sessionName,
    required this.isVerified,
    required this.coachName,
    required this.coachRole,
    this.coachImageUrl,
  });
}