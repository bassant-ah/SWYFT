import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';

class ActiveHeatBanner extends StatelessWidget {
  const ActiveHeatBanner({
    super.key,
    required this.groupName,
    required this.lanes,
  });

  final String groupName;
  final String lanes;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.smallcontanir,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 4,
            backgroundColor: AppColors.activecolor,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              "Active Pool Heat: $groupName on deck",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.navy,
                fontFamily: fontfamily,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              lanes.toUpperCase(),
              style: TextStyle(
                color: AppColors.activecolor,
                fontFamily: fontfamily,
                fontWeight: FontWeight.bold,
                fontSize: 10,
              ),
            ),
          ),
        ],
      ),
    );
  }
}