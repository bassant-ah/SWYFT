import 'package:swimmer_app/Models/AttendanceGroupHeader.dart';
import 'package:swimmer_app/Models/AttendanceSwimmertileCheck.dart';

class TrainingGroupModel {
  final GroupHeaderModel header;
  final List<SwimmerAttendanceModel> swimmers;

  const TrainingGroupModel({required this.header, required this.swimmers});
}