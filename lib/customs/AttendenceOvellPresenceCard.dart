import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/Models/AttendentOverallPreseceCard.dart';

class OverallPresenceCard extends StatelessWidget {
  const OverallPresenceCard({super.key, required this.presence});
  final OverallPresenceModel presence;

  @override
  Widget build(BuildContext context) {
    final present = presence.present;
    final total = presence.total;
    final percent = total == 0 ? 0.0 : present / total * 100;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.navy, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('OVERALL PRESENCE', style: style(11, FontWeight.w700, AppColors.aqua)),
                const SizedBox(height: 6),
                Text.rich(
                  TextSpan(
                    text: '${percent.toStringAsFixed(1)}% ',
                    style: style(28, FontWeight.w800, Colors.white),
                    children: [
                      TextSpan(
                        text: '($present / $total Present)',
                        style: style(12, FontWeight.w500, const Color(0xB3FFFFFF)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const CircleAvatar(
            radius: 24,
            backgroundColor: AppColors.aqua,
            child: CircleAvatar(
              radius: 21,
              backgroundColor: AppColors.navy,
              child: Icon(Icons.pool, color: AppColors.aqua),
            ),
          ),
        ],
      ),
    );
  }
}
