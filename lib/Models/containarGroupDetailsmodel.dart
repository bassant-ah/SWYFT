import 'package:flutter/material.dart';

////داتا بتاعت كاردات الجروبات
class GroupModel {
  final int id;
  final String title;
  final String division; // Division Elite
  final String level; // Competitive Level 5
  final String statusLabel; // Active Block
  final bool isActive;
  final String days;
  final String time;
  final String pool;
  final String lanes;
  final int swimmersCount;
  final String coaches;
  final int attendance;
  final int pbMonth;
  final List<String> initials;
  final Color? statusColor;
  final Color? statusTextColor;
  final Color? levelBg;
  final Color? levelTextColor; 
  final String? footerNote;
final IconData? footerIcon;
final Color? footerIconColor;// ["A", "S"]

  const GroupModel({
    this.id = 0,
    required this.title,
    this.division = "",
    required this.level,
    this.statusLabel = "",
    required this.isActive,
    required this.days,
    required this.time,
    required this.pool,
    required this.lanes,
    required this.swimmersCount,
    required this.coaches,
    required this.attendance,
    this.pbMonth = 0,
    this.initials = const [],
    this.statusColor,
    this.statusTextColor,
    this.levelBg,
    this.levelTextColor, this.footerNote, this.footerIcon, this.footerIconColor,
  });
}
