import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/Models/CoachingGroupsDataHomepage.dart';


class CoachingGroupsCard extends StatelessWidget {
  const CoachingGroupsCard({super.key, required this.data, this.onManageTap});

  final CoachingGroupsData data;
  final VoidCallback? onManageTap;

  TextStyle _style(double size, FontWeight weight, Color color) => TextStyle(
        fontFamily: "Inter",
        fontSize: size,
        fontWeight: weight,
        color: color,
      );

  @override
  Widget build(BuildContext context) {
    final extra = data.swimmersCount - 2; // صورتين ظاهرين

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.navy,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // اسم الأكاديمية
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.pool, size: 14, color: AppColors.aqua),
                    const SizedBox(width: 6),
                    Text("Aquamarine Academy",
                        style: _style(10, FontWeight.w700, AppColors.aqua)),
                  ],
                ),
              ),

              ///////الصور المتداخلة/////////
              SizedBox(
                width: 68,
                height: 30,
                child: Stack(
                  children: [
                    // حطي مسارات صورك هنا
                    _avatar(0, image: "assets/images/swimmer1.png"),
                    _avatar(19, image: "assets/images/swimmer2.png"),
                    if (extra > 0) _avatar(38, text: "+$extra"),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text("My Coaching Groups",
              style: _style(22, FontWeight.w800, Colors.white)),
          const SizedBox(height: 4),
          Text(
            "${data.activeSquads} Active Squads • ${data.swimmersCount} Swimmers Enrolled",///////API//////
            style: _style(
                12, FontWeight.w400, Colors.white.withValues(alpha: 0.5)),
          ),
          const SizedBox(height: 16),

          // المربعات
          Row(
            children: [
              box("SQUAD A", data.squadA),
              const SizedBox(width: 6),
              box("SQUAD B", data.squadB),
              const SizedBox(width: 6),
              box("JUNIOR", data.junior),
              const SizedBox(width: 6),
              box("MASTERS", data.masters),
            ],
          ),
          const SizedBox(height: 16),

          // الزرار
          SizedBox(
            width: double.infinity,
            height: 46,
            child: ElevatedButton(
              onPressed: onManageTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.aqua,
                foregroundColor: AppColors.navy,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Manage Groups & Rosters",
                      style: _style(14, FontWeight.w700, AppColors.navy)),
                  const SizedBox(width: 6),
                  const Icon(Icons.arrow_forward_rounded, size: 18),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _avatar(double left, {String? image, String? text}) {
    return Positioned(
      left: left,
      child: Container(
        width: 30,
        height: 30,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.aqua,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.navy, width: 2),
          image: image == null
              ? null
              : DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
        ),
        child: text == null
            ? null
            : Text(text, style: _style(9, FontWeight.w800, AppColors.navy)),
      ),
    );
  }
/////////////المربعات///////////
  Widget box(String title, int count) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Text(title, style: _style(10, FontWeight.w700, AppColors.aqua)),
            const SizedBox(height: 4),
            Text("$count", style: _style(14, FontWeight.w800, Colors.white)),
          ],
        ),
      ),
    );
  }
}