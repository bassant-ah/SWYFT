import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/Models/MilestoneModel.dart';
import 'package:swimmer_app/customs/WhiteCard.dart';

class RecentMilestoneCard extends StatelessWidget {
  const RecentMilestoneCard({super.key, required this.milestone});

  final Milestone milestone;

  String _timeAgo(DateTime date) {
    final diff = DateTime.now().difference(date);
    if (diff.inMinutes < 1) return "Just now";
    if (diff.inHours < 1) return "${diff.inMinutes}m ago";
    if (diff.inDays < 1) return "${diff.inHours}h ago";
    return "${diff.inDays}d ago";
  }

  @override
  Widget build(BuildContext context) {
    final hasImage = milestone.imageUrl.isNotEmpty;

    return WhiteCard(
      child: Column(
        children: [
          Row(
            children: [
              const Icon(
                Icons.bolt_outlined,
                size: 20,
                color: AppColors.activecolor,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  "Recent Milestone",
                  style: style(14, FontWeight.w800),
                ),
              ),
              Text(
                _timeAgo(milestone.achievedAt),
                style: style(11, FontWeight.w700, AppColors.label),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.basic,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: AppColors.smallcontanir,
                  backgroundImage: hasImage
                      ? NetworkImage(milestone.imageUrl)
                      : null,
                  child: hasImage
                      ? null
                      : const Icon(Icons.person, color: AppColors.navy),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              milestone.swimmerName,
                              style: style(14, FontWeight.w800),
                            ),
                          ),
                          if (milestone.timeDiff < 0)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.smallcontanir,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                "NEW PB",
                                style: style(
                                  9,
                                  FontWeight.w800,
                                  AppColors.activecolor,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text.rich(
                        TextSpan(
                          text: "${milestone.event} • ",
                          style: style(12, FontWeight.w400, AppColors.label),
                          children: [
                            TextSpan(
                              text: "${milestone.time}s ",
                              style: style(12, FontWeight.w800),
                            ),
                            TextSpan(
                              text: "(${milestone.timeDiff}s)",
                              style: style(
                                12,
                                FontWeight.w500,
                                AppColors.success,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
