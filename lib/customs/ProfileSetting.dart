import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';

import 'package:swimmer_app/Models/ProfileSetting.dart';

class CoachSettingTile extends StatelessWidget {
  const CoachSettingTile({super.key, required this.model, required this.onTap});
  final CoachSettingModel model;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        onTap: onTap,
        tileColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        leading: Icon(
          model.icon,
          color: model.danger == true ? Colors.red : AppColors.navy,
        ),
        title: Text(
          model.title,
          style: style(
            13,
            FontWeight.w700,
            model.danger == true ? Colors.red : AppColors.navy,
          ),
        ),
        subtitle: Text(
          model.subtitle,
          style: style(11, FontWeight.w500, Colors.blueGrey),
        ),
        trailing: model.trailing != null
            ? Text(
                model.trailing!,
                style: style(11, FontWeight.w700, AppColors.activecolor),
              )
            : Icon(
                Icons.chevron_right,
                color: model.danger == true ? Colors.red : Colors.blueGrey,
              ),
      ),
    );
  }
}
