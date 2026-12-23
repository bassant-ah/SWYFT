import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/Models/AttendanceDataSelector.dart';
import 'package:swimmer_app/Models/AttendanceGroupCard.dart';
import 'package:swimmer_app/Models/AttendanceGroupHeader.dart';
import 'package:swimmer_app/Models/AttendanceSwimmertileCheck.dart';
import 'package:swimmer_app/Models/AttendentOverallPreseceCard.dart';
import 'package:swimmer_app/customs/AttendenceDataSelector.dart';
import 'package:swimmer_app/customs/AttendenceGroupCard.dart';
import 'package:swimmer_app/customs/AttendenceOvellPresenceCard.dart';
import 'package:swimmer_app/customs/custom%20AppBar.dart';
import 'package:swimmer_app/helper/AttendanceData.dart';

class AttendanceView extends StatefulWidget {
  const AttendanceView({super.key});

  @override
  State<AttendanceView> createState() => _AttendanceViewState();
}

class _AttendanceViewState extends State<AttendanceView> {
  DateTime _date = DateTime.now();
  final List<TrainingGroupModel> _groups = List.of(AttendanceData.groups);
  int _overallPresent = AttendanceData.overallPresence.present;

    void _setStatus(int g, int i, AttendanceStatus status) {
    final group = _groups[g];
    final header = group.header;
    final list = List.of(group.swimmers);
    final s = list[i];
    final was = s.status == AttendanceStatus.present;
    final now = status == AttendanceStatus.present;
    final diff = (now ? 1 : 0) - (was ? 1 : 0);

    list[i] = SwimmerAttendanceModel(
      id: s.id,
      name: s.name,
      lane: s.lane,
      focus: s.focus,
      imageUrl: s.imageUrl,
      note: s.note,
      status: status,
      checkInTime: now ? (s.checkInTime ?? TimeOfDay.now().format(context)) : null,
    );

    _groups[g] = TrainingGroupModel(
      header: GroupHeaderModel(
        session: header.session,
        name: header.name,
        time: header.time,
        lanes: header.lanes,
        upcomingText: header.upcomingText,
        totalCount: header.totalCount,
        presentCount: header.presentCount + diff,
      ),
      swimmers: list,
    );

    // الحصة اللي لسه مبدأتش مش بتتحسب في النسبة
    if (!header.isUpcoming) _overallPresent += diff;
  }

  void _toggle(int g, int i) {
    final group = _groups[g];
    final present = group.swimmers[i].status == AttendanceStatus.present;
    final off = group.header.isUpcoming
        ? AttendanceStatus.pending
        : AttendanceStatus.absent;
    setState(() => _setStatus(g, i, present ? off : AttendanceStatus.present));
  }

  void _markAll(int g) => setState(() {
    for (var i = 0; i < _groups[g].swimmers.length; i++) {
      _setStatus(g, i, AttendanceStatus.present);
    }
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            customAppBar(text: "Attendance"),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  DateSelector(
                    model: DateSelectorModel(date: _date),
                    onChanged: (d) => setState(() => _date = d),
                  ),
                  const SizedBox(height: 12),
                  OverallPresenceCard(
                    presence: OverallPresenceModel(
                      present: _overallPresent,
                      total: AttendanceData.overallPresence.total,
                    ),
                  ),
                  for (var g = 0; g < _groups.length; g++) ...[
                    const SizedBox(height: 16),
                    GroupCard(
                      group: _groups[g],
                      onToggle: (i) => _toggle(g, i),
                      onMarkAll: () => _markAll(g),
                    ),
                  ],
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: () {},////post Api/////
                    icon: const Icon(Icons.sync),
                    label: Text(
                      'Save Attendance', 
                      style: style(14, FontWeight.w700, Colors.white),
                    ),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.navy,
                      minimumSize: const Size.fromHeight(52),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
