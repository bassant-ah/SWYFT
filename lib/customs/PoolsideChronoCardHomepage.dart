import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/customs/WhiteCard.dart';
import 'package:swimmer_app/views/ChronoScreen.dart';

class PoolsideChronoCard extends StatelessWidget {
  const PoolsideChronoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return WhiteCard(
      child: Row(
        children: [
          // الأيقونة
          Container(
            width: 40,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.navy,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.timer_outlined, color: AppColors.aqua),
          ),
          const SizedBox(width: 12),

          // النصوص
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Poolside Chrono",
                  style: TextStyle(
                    color: AppColors.navy,
                    fontFamily: "Inter",
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  "Multi-lane split recorder & heat timer",
                  style: TextStyle(
                    color: AppColors.label,
                    fontFamily: "Inter",
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),

          // زرار Launch
          FilledButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ChronoScreen(
                    swimmers: ["Ahmed K.", "Omar S.", "Youssef M."],
                  ),
                ),
              );
            },
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.navy,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Launch"),
                SizedBox(width: 4),
                Icon(Icons.play_arrow_outlined, size: 18),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
