import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/Models/ProfileCertification.dart';

class CoachCertifications extends StatelessWidget {
  const CoachCertifications({super.key, required this.model});
  final CoachCertificationsModel model;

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
          Text(model.title, style: style(13, FontWeight.w800)),
          for (final item in model.items)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Row(
                children: [
                  const Icon(
                    Icons.check_circle,
                    size: 16,
                    color: AppColors.success,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(item, style: style(12, FontWeight.w500)),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
