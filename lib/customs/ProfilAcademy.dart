import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/Models/ProfileAcadmyInfo.dart';

class CoachAcademy extends StatelessWidget {
  const CoachAcademy({super.key, required this.model});
  final CoachAcademyModel model;

  Widget _box(IconData icon, String title, [String? subtitle]) => Container(
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: AppColors.basic,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Row(
      children: [
        Icon(icon, size: 18, color: AppColors.navy),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: style(12, FontWeight.w700)),
              if (subtitle != null)
                Text(
                  subtitle,
                  style: style(10, FontWeight.w500, Colors.blueGrey),
                ),
            ],
          ),
        ),
      ],
    ),
  );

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
                child: Text(
                  'ACADEMY ASSIGNMENT',
                  style: style(10, FontWeight.w800, AppColors.activecolor),
                ),
              ),
              Text(
                model.season,
                style: style(11, FontWeight.w500, Colors.blueGrey),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _box(Icons.location_on_outlined, model.name, model.location),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _box(Icons.groups_outlined, model.squads, 'Squads'),
              ),
              const SizedBox(width: 8),
              Expanded(child: _box(Icons.pool, model.athletes, 'Athletes')),
            ],
          ),
          const SizedBox(height: 8),
          _box(Icons.water, model.facility),
        ],
      ),
    );
  }
}
