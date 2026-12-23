import 'package:flutter/material.dart';
import 'package:swimmer_app/Models/AttendanceGroupCard.dart';
import 'package:swimmer_app/customs/AttendanceSwimmerTile.dart';
import 'package:swimmer_app/customs/AttendenceGroupHeader.dart';


class GroupCard extends StatelessWidget {
  const GroupCard({super.key, required this.group, required this.onToggle, required this.onMarkAll});
  final TrainingGroupModel group;
  final ValueChanged<int> onToggle;
  final VoidCallback onMarkAll;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          GroupHeader(model: group.header, onMarkAll: onMarkAll),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
            child: Column(
              children: [
                for (var i = 0; i < group.swimmers.length; i++)
                  SwimmerTile(swimmer: group.swimmers[i], onTap: () => onToggle(i)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
