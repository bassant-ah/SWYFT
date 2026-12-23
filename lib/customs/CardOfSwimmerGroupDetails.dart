import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/Models/SwimmerCardModel.dart';
import 'package:swimmer_app/customs/WhiteCard.dart';
import 'package:swimmer_app/views/Swimmer_profile_view.dart';

class SwimmerCard extends StatelessWidget {
  const SwimmerCard({super.key, required this.swimmer, this.onTap});

  final SwimmerCardModel swimmer;///////model//////
  final VoidCallback? onTap;

  Widget badge(String text, Color color) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Text(text, style: style(10, FontWeight.w700, color)),
  );

  @override
  Widget build(BuildContext context) {
    final statusColor = swimmer.isPresent ? AppColors.success : AppColors.hint;
    final hasImage = swimmer.imageUrl?.isNotEmpty == true;

    return GestureDetector(
      onTap: () {
         Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const SwimmerProfileView()),
    );
      },
      child: WhiteCard(
        child: Row(
          children: [
            // الصورة + النقطة
            Stack(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: AppColors.navy,
                  backgroundImage: hasImage
                      ? NetworkImage(swimmer.imageUrl!)
                      : null,
                  child: hasImage
                      ? null
                      : const Icon(Icons.person, color: Colors.white),
                ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      color: statusColor,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 12),
      
            // البيانات
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(swimmer.name, style: style(15, FontWeight.w800)),
                  const SizedBox(height: 4),
                  badge(
                    "${swimmer.isPresent ? 'Present' : 'Absent'} • ${swimmer.status}",
                    statusColor,
                  ),
                  const SizedBox(height: 4),
                  Text.rich(
                    TextSpan(
                      text: "Level ${swimmer.level}",
                      style: style(11, FontWeight.w600, AppColors.activecolor),
                      children: [
                        TextSpan(
                          text: "  •  ${swimmer.specialty}",
                          style: style(11, FontWeight.w600, AppColors.label),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      const Icon(
                        Icons.timer_outlined,
                        size: 14,
                        color: AppColors.activecolor,
                      ),
                      Text(swimmer.event, style: style(11, FontWeight.w700)),
                      badge("${swimmer.bestTime}s PB", AppColors.activecolor),
                    ],
                  ),
                ],
              ),
            ),
      
            // السهم
            IconButton(
              onPressed: onTap,
              style: IconButton.styleFrom(backgroundColor: AppColors.basic),
              icon: const Icon(
                Icons.chevron_right_rounded,
                color: AppColors.navy,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
