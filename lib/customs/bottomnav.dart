import 'package:flutter/material.dart';

const teal = Color(0xFF0E7C86);
const lightBlue = Color(0xFFE3F1FA);
const badgeBlue = Color(0xFFBFE9F5);

class CustomBottomNav extends StatelessWidget {
  const CustomBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  static const items = [
    (Icons.home_rounded, "Home"),
    (Icons.groups_rounded, "Groups"),
    (Icons.fact_check_outlined, "Attendance"),
    (Icons.trending_up_rounded, "Evaluation"),
    (Icons.person_outline_rounded, "Profile"),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF0B3A5C),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 70,
          child: Row(
            children: List.generate(items.length, (i) {
              final selected = i == currentIndex;
              final (icon, label) = items[i];
              return Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onTap(i),
                  child: Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.center,
                    children: [
                      if (selected)
                        Positioned(
                          top: -22,
                          child: Container(
                            width: 52,
                            height: 52,
                            decoration: BoxDecoration(
                              color: const Color(0xFF0B3A5C),
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 3),
                            ),
                            child: Icon(icon, color: Colors.white, size: 24),
                          ),
                        ),
                      Positioned(
                        bottom: 10,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (!selected)
                              Icon(icon, color: Colors.white60, size: 22),
                            if (!selected) const SizedBox(height: 4),
                            Text(
                              label,
                              style: TextStyle(
                                color: selected ? Colors.white : Colors.white60,
                                fontFamily: "Inter",
                                fontSize: 10,
                                fontWeight: selected
                                    ? FontWeight.w800
                                    : FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
