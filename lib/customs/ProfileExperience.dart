import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/Models/AttendanceStatusChip.dart';
import 'package:swimmer_app/Models/ProfileCoachExperience.dart';

import 'package:swimmer_app/customs/AttendenceStatechip.dart';

class CoachExperience extends StatelessWidget {
  const CoachExperience({super.key, required this.model});
  final CoachExperienceModel model;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(model.title, style: style(14, FontWeight.w800)),
              ),
              StatusChip(
                model: StatusChipModel(
                  text: model.period,
                  background: AppColors.basic,
                  color: AppColors.activecolor,
                ),
              ),
            ],
          ),
          Text(
            model.club,
            style: style(11, FontWeight.w600, AppColors.activecolor),
          ),
          const SizedBox(height: 8),
          Text(
            model.description,
            style: style(11, FontWeight.w500, Colors.blueGrey),
          ),
        ],
      ),
    );
  }
}
