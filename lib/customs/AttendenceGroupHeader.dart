import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/Models/AttendanceGroupHeader.dart';
import 'package:swimmer_app/Models/AttendanceStatusChip.dart';
import 'package:swimmer_app/customs/AttendenceStatechip.dart';


class GroupHeader extends StatelessWidget {
  const GroupHeader({super.key, required this.model, required this.onMarkAll});
  final GroupHeaderModel model;
  final VoidCallback onMarkAll;

  @override
  Widget build(BuildContext context) {
    return Container(
            color: AppColors.basic,
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(model.session.toUpperCase(), style: style(10, FontWeight.w800, AppColors.activecolor)),
                          if (model.isUpcoming)
                            StatusChip(
                            model: StatusChipModel(text: model.upcomingText!, background: AppColors.smallcontanir, color: AppColors.navy),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text.rich(
                        TextSpan(
                          text: model.name,
                          style: style(18, FontWeight.w800),
                          children: [
                            TextSpan(
                              text: ' • ${model.time} (${model.lanes})',
                              style: style(11, FontWeight.w500, Colors.blueGrey),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                if (model.isUpcoming)
                  TextButton.icon(
                    onPressed: onMarkAll,
                    icon: const Icon(Icons.done_all, size: 16, color: AppColors.navy),
                    label: Text('Mark All', style: style(11, FontWeight.w700)),
                    style: TextButton.styleFrom(backgroundColor: Colors.white),
                  )
                else
                  StatusChip(
                    model: StatusChipModel(
                      text: '${model.presentCount} / ${model.totalCount} Present',
                      background: const Color(0xFFD1FAE5),
                      color: AppColors.activecolor,
                    ),
                  ),
              ],
            ),
          );
  }
}