import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';

class AiCard extends StatelessWidget {
  const AiCard({super.key, required this.onSummary, required this.onDrills});
  final VoidCallback onSummary;
  final VoidCallback onDrills;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.navy, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(Icons.auto_awesome, color: AppColors.aqua),
              const SizedBox(width: 8),
              Expanded(child: Text('Captain AI Drill & Note Assistant', style: style(15, FontWeight.w800, Colors.white))),
            ],
          ),
          const SizedBox(height: 6),
          Text("Summarize today's lap telemetry or generate personalized technique drills.", style: style(12, FontWeight.w500, const Color(0xB3FFFFFF))),
          const SizedBox(height: 10),
          FilledButton.icon(
            onPressed: onSummary,
            style: FilledButton.styleFrom(backgroundColor: const Color(0x26FFFFFF)),
            icon: const Icon(Icons.auto_awesome, size: 16, color: Colors.white),
            label: Text('Generate Summary Note', style: style(12, FontWeight.w700, Colors.white)),
          ),
          FilledButton.icon(
            onPressed: onDrills,
            style: FilledButton.styleFrom(backgroundColor: AppColors.aqua),
            icon: const Icon(Icons.bolt, size: 16, color: AppColors.navy),
            label: Text('Suggest Next Set Drills', style: style(12, FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}
