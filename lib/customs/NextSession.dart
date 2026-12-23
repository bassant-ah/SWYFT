import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/Models/NextSessionHomepage.dart';
import 'package:swimmer_app/customs/WhiteCard.dart';


class NextSessionCard extends StatelessWidget {
  const NextSessionCard({
    super.key,
    required this.session,
    this.onRosterTap,
  });

  final Nextsessionmodel session;/////هنستخدم هنا API///////

  final VoidCallback? onRosterTap;

  @override
  Widget build(BuildContext context) {
    final time = DateFormat('hh:mm a').format(session.startTime);//////

    return WhiteCard(
      child: Row(
        children: [
          // النقطة
          Container(
            width: 10,
            height: 10,
            decoration: const BoxDecoration(
              color: AppColors.activecolor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 10),

          // النصوص
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "NEXT SESSION",
                  style: TextStyle(
                    color: AppColors.label,
                    fontFamily: "Inter",
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 2),
                Text.rich(
                  TextSpan(
                    text: "${session.groupName} • $time ",////
                    style: const TextStyle(
                      color: AppColors.navy,
                      fontFamily: "Inter",
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                    children: [
                      TextSpan(
                        text: "(Lane ${session.lanes})",////
                        style: const TextStyle(
                          color: AppColors.activecolor,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          TextButton(
            onPressed: onRosterTap,
            style: TextButton.styleFrom(
              backgroundColor: AppColors.basic,
              foregroundColor: AppColors.navy,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text(
              "Roster",
              style: TextStyle(
                fontFamily: "Inter",
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}