import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/Models/AttendanceStatusChip.dart';

class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.model});
  final StatusChipModel model;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: model.background, borderRadius: BorderRadius.circular(20)),
      child: Text(model.text, style: style(10, FontWeight.w700, model.color)),
    );
  }
}
