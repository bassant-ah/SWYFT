import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/Models/ProfileCoachHeader.dart';

class CoachHeader extends StatelessWidget {
  const CoachHeader({super.key, required this.model, required this.onEdit});
  final CoachHeaderModel model;
  final VoidCallback onEdit;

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
          Center(
            child: CircleAvatar(
              radius: 44,
              backgroundColor: AppColors.smallcontanir,
              backgroundImage: model.imageUrl == null
                  ? null
                  : NetworkImage(model.imageUrl!),
              child: model.imageUrl == null
                  ? const Icon(Icons.person, size: 44, color: AppColors.navy)
                  : null,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            model.name,
            textAlign: TextAlign.center,
            style: style(20, FontWeight.w800),
          ),
          Text(
            model.role,
            textAlign: TextAlign.center,
            style: style(11, FontWeight.w500, Colors.blueGrey),
          ),
          const SizedBox(height: 8),
          Text(
            model.academy,
            textAlign: TextAlign.center,
            style: style(12, FontWeight.w700, AppColors.activecolor),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: onEdit,
            style: FilledButton.styleFrom(backgroundColor: AppColors.navy),
            icon: const Icon(Icons.edit_note),
            label: Text(
              model.buttonText,
              style: style(13, FontWeight.w700, Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
