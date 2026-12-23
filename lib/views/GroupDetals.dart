import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/Models/containarGroupDetailsmodel.dart';
import 'package:swimmer_app/customs/ContainerOfGroupNameinGroupDetails.dart';
import 'package:swimmer_app/customs/ListviewCategoryGroupLevelGroupViwe.dart';
import 'package:swimmer_app/customs/custom%20AppBar.dart';
import 'package:swimmer_app/customs/listViweOFSwimerGroupDetails.dart';

class Groupdetals extends StatelessWidget {
  const Groupdetals({super.key, required this.group});
  final GroupModel group;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            customAppBar(text: "Group Details"),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    GroupditealsContainer(group: group),
                    const SizedBox(height: 20),

                    // سطر Swimmer Roster
                    const Row(
                      children: [
                        Text(
                          'Swimmer Roster',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.navy,
                          ),
                        ),
                        SizedBox(width: 6),
                        Text(
                          '(5 Active Heats)',
                          style: TextStyle(fontSize: 11, color: Colors.grey),
                        ),
                        Spacer(), // بيزق اللي بعده لليمين
                        Icon(Icons.sort, size: 18, color: Color(0xFF006875)),
                        SizedBox(width: 4),
                        Text(
                          'By Lane',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF006875),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // الفلاتر الأفقية لازم لها ارتفاع
                    SizedBox(height: 44, child: Listviewcategorygrouplevel()),
                    const SizedBox(height: 12),

                    // قائمة السباحين تاخد باقي الصفحة
                    Expanded(child: Listviweofswimer()),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // الزراير الثابتة تحت
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: () {},
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.navy,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  icon: const Icon(Icons.timer_outlined),
                  label: const Text('Start Heat Stopwatch'),
                ),
              ),
              const SizedBox(width: 12),
              IconButton(
                onPressed: () {},
                style: IconButton.styleFrom(
                  backgroundColor: const Color(0xFFEAF6F9),
                ),
                icon: const Icon(Icons.checklist, color: AppColors.navy),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
