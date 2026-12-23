import 'package:flutter/material.dart';

class CoachSettingModel {
  final String title;
  final String subtitle;
  final IconData icon;
  final String? trailing;
  final bool? danger;

  const CoachSettingModel({
    required this.title,
    required this.subtitle,
    required this.icon,
    this.trailing,
    this.danger,
  });
}
