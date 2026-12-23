import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/Models/CoachStateHomepage.dart';
import 'package:swimmer_app/customs/WhiteCard.dart';


class CoachStatsRow extends StatelessWidget {
  const CoachStatsRow({super.key, required this.stats, this.onReviewTap});

  final CoachStats stats;
  final VoidCallback? onReviewTap;

  

  Widget _header(String title, IconData icon) {
    return Row(
      children: [
        Expanded(
          child: Text(title,
              style:style(10, FontWeight.w700, AppColors.label)),
        ),
        Container(
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            color: AppColors.smallcontanir,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, size: 18, color: AppColors.activecolor),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // الحضور
          Expanded(
            child: WhiteCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _header("ATTENDANCE", Icons.check_circle_outline_rounded),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      SizedBox(
                        width: 46,
                        height: 46,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            CircularProgressIndicator(
                              value: stats.attendancePercent / 100,
                              strokeWidth: 5,
                              color: AppColors.activecolor,
                              backgroundColor: AppColors.smallcontanir,
                            ),
                            Center(
                              child: Text("${stats.attendancePercent}%",
                                  style: style(11, FontWeight.w800)),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                                "${stats.presentCount}/${stats.totalCount}",
                                style: style(17, FontWeight.w800)),
                            Text("Present",
                                style: style(12, FontWeight.w400,
                                    AppColors.activecolor)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text("+${stats.excusedCount} excused absent",//////model/////
                      style: style(10, FontWeight.w700, AppColors.label)),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),

          // التقييمات
          Expanded(
            child: WhiteCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _header("EVALUATIONS", Icons.assignment_add),
                  const SizedBox(height: 10),
                  Text.rich(
                    TextSpan(
                      text: "${stats.evaluationsCount} ",////model////
                      style: style(24, FontWeight.w800),
                      children: [
                        TextSpan(
                          text: "Swimmers",
                          style: style(
                              12, FontWeight.w700, AppColors.activecolor),
                        ),
                      ],
                    ),
                  ),
                  Text("Due today • Stroke tests",
                      style: style(10, FontWeight.w700, AppColors.label)),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: TextButton(
                      onPressed: onReviewTap,
                      style: TextButton.styleFrom(
                        backgroundColor: AppColors.basic,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text("Start Review",
                          style: style(11, FontWeight.w700)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}