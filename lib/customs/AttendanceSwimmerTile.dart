import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/Models/AttendanceStatusChip.dart';

import 'package:swimmer_app/Models/AttendanceSwimmertileCheck.dart';

import 'package:swimmer_app/customs/AttendenceStatechip.dart';
/////ده بتاع لما ادوس بقا علي الكونتينر وحالات /////

class SwimmerTile extends StatelessWidget {
  const SwimmerTile({super.key, required this.swimmer, required this.onTap});
  final SwimmerAttendanceModel swimmer;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final present = swimmer.status == AttendanceStatus.present;
    final absent = swimmer.status == AttendanceStatus.absent;
    final url = swimmer.imageUrl;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: absent ? Colors.red.shade50 : AppColors.background,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    color: present ? AppColors.navy : (absent ? Colors.transparent : Colors.white),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: present
                      ? const Icon(Icons.check, size: 16, color: Colors.white)
                      : absent
                          ? Icon(Icons.close, size: 20, color: Colors.red.shade700)
                          : null,
                ),
                const SizedBox(width: 10),
                CircleAvatar(
                  radius: 20,
                  backgroundColor: AppColors.smallcontanir,
                  backgroundImage: url == null ? null : NetworkImage(url),
                  child: url == null ? Text(swimmer.name[0], style: style(14, FontWeight.bold)) : null,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(swimmer.name, style: style(14, FontWeight.w700)),
                      Text('Lane ${swimmer.lane} • ${swimmer.focus}', style: style(11, FontWeight.w500, Colors.blueGrey)),
                    ],
                  ),
                ),
                StatusChip(
                  model: StatusChipModel(
                    text: present ? swimmer.checkInTime ?? '' : (absent ? swimmer.note ?? 'Absent' : 'Ready'),
                    background: absent ? Colors.red.shade100 : AppColors.basic,
                    color: present ? AppColors.activecolor : (absent ? Colors.red.shade700 : AppColors.navy),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
