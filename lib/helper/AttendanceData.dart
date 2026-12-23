import 'package:swimmer_app/Models/AttendanceGroupCard.dart';
import 'package:swimmer_app/Models/AttendanceGroupHeader.dart';
import 'package:swimmer_app/Models/AttendanceSwimmertileCheck.dart';
import 'package:swimmer_app/Models/AttendentOverallPreseceCard.dart';

class AttendanceData {
  static const overallPresence = OverallPresenceModel(present: 34, total: 36);


  static const groups = [
    TrainingGroupModel(
      header: GroupHeaderModel(
        session: 'Morning Elite',
        name: 'Group A',
        time: '06:00 AM',
        lanes: 'Lanes 3–5',
        presentCount: 11,
        totalCount: 12,
      ),
      swimmers: [///////AttendanceSwimmerYileCheck//////
        SwimmerAttendanceModel(id: '1', name: 'Ahmed Khalil', lane: 3, focus: 'Freestyle focus', status: AttendanceStatus.present, checkInTime: '05:55 AM'),
        SwimmerAttendanceModel(id: '2', name: 'Youssef Mansour', lane: 4, focus: 'Butterfly', status: AttendanceStatus.present, checkInTime: '05:58 AM'),
        SwimmerAttendanceModel(id: '3', name: 'Mohamed Tarek', lane: 3, focus: 'Breaststroke', status: AttendanceStatus.absent, note: 'Unexcused note'),
        SwimmerAttendanceModel(id: '4', name: 'Omar Farouk', lane: 5, focus: 'Distance Free', status: AttendanceStatus.present, checkInTime: '06:02 AM'),
        SwimmerAttendanceModel(id: '5', name: 'Ziad Nabil', lane: 4, focus: 'Backstroke', status: AttendanceStatus.present, checkInTime: '05:52 AM'),
      ],
    ),
    TrainingGroupModel(
      header: GroupHeaderModel(
        session: 'Afternoon Sprint',
        name: 'Group B',
        time: '04:30 PM',
        lanes: 'Lanes 1–2',
        upcomingText: 'Upcoming in 45m',
        presentCount: 0,
        totalCount: 3,
      ),
      swimmers: [
        SwimmerAttendanceModel(id: '6', name: 'Karim Adel', lane: 1, focus: '50m Sprint'),
        SwimmerAttendanceModel(id: '7', name: 'Nour Salem', lane: 2, focus: 'Turn Mechanics'),
        SwimmerAttendanceModel(id: '8', name: 'Rami Essam', lane: 2, focus: 'Reaction Starts'),
      ],
    ),
  ];
}
