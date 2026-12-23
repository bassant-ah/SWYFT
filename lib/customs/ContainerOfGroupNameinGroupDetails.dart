import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/Models/containarGroupDetailsmodel.dart';
import 'package:swimmer_app/customs/infoRowinGroupCountainer.dart';

class GroupditealsContainer extends StatelessWidget {
  const GroupditealsContainer({super.key, required this.group});

  final GroupModel group;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14006875),
            blurRadius: 16,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (group.division.isNotEmpty)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.fieldBorder,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    "● ${group.division.toUpperCase()}",
                    style: const TextStyle(
                      color: AppColors.navy,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                )
              else
                const SizedBox(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.smallcontanir,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.verified_outlined,
                      size: 16,
                      color: AppColors.navy,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      group.level,
                      style: const TextStyle(
                        color: AppColors.navy,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            group.title,
            style: const TextStyle(
              color: AppColors.navy,
              fontSize: 22,
              fontWeight: FontWeight.w700,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 12),
          infoRow(
            icon: Icons.access_time,
            first: group.days,
            second: group.time,
            boldFirst: false,
            boldSecond: false,
          ),
          const SizedBox(height: 6),
          infoRow(
            icon: Icons.pool,
            first: group.pool,
            second: group.lanes,
            boldFirst: false,
            boldSecond: false,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              stat('${group.swimmersCount}', 'ENROLLED'),
              const SizedBox(width: 8),
              stat('${group.attendance}%', 'ATTENDANCE'),
              const SizedBox(width: 8),
              stat('${group.pbMonth}', 'PB MONTH', icon: Icons.bolt),
            ],
          ),
        ],
      ),
    );
  }
}

Widget stat(String value, String label, {IconData? icon}) {
  return Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.smallcontanir,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.navy,
                ),
              ),
              if (icon != null)
                Icon(icon, size: 18, color: const Color(0xFF3DD598)),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: AppColors.label,
            ),
          ),
        ],
      ),
    ),
  );
}
