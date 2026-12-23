import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/Models/EvaluationTopBar.dart';

class TopBar extends StatelessWidget {
  const TopBar({super.key, required this.model});
  final TopBarModel model;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(
          Icons.verified_outlined,
          size: 18,
          color: AppColors.activecolor,
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            "Biometric & Skill Assessment",
            style: style(13, FontWeight.w700, AppColors.activecolor),
          ),
        ),
        Text('SESSION #${model.session}', style: style(11, FontWeight.w800)),
      ],
    );
  }
}
