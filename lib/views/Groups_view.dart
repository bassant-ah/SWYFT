import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/customs/ActiveHeatBanner.dart';
import 'package:swimmer_app/customs/ListviewCategoryGroupLevelGroupViwe.dart';
import 'package:swimmer_app/customs/ListviewOfGroupsGroupView.dart';

import 'package:swimmer_app/customs/custom%20AppBar.dart';
import 'package:swimmer_app/customs/customTextField.dart';

class GroupsView extends StatefulWidget {
  const GroupsView({super.key});

  @override
  State<GroupsView> createState() => _GroupsViewState();
}

class _GroupsViewState extends State<GroupsView> {
  int index = 0;

  final searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    const side = EdgeInsets.symmetric(horizontal: 16);
    const gap = SizedBox(height: 12);

    return Scaffold(
      backgroundColor: AppColors.basic,
      body: Column(
        children: [
          customAppBar(text: "Groups"),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(top: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // العنوان + زرار الـ +
                  Padding(
                    padding: side,
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "My Coaching Groups",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.navy,
                                  fontFamily: fontfamily,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                "Select a squad to view roster, attendance, and drills",
                                style: TextStyle(
                                  fontSize: 11,
                                  color: const Color(0xff42474E),
                                  fontFamily: fontfamily,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Material(
                          color: Colors.white,
                          shape: const CircleBorder(),
                          elevation: 1,
                          child: IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.add, color: AppColors.navy),
                          ),
                        ),
                      ],
                    ),
                  ),
                  gap,

                  // شريط Active Pool Heat
                  const Padding(
                    padding: side,
                    child: ActiveHeatBanner(
                      groupName: "Group A",
                      lanes: "Lane 3-5",
                    ),
                  ),
                  gap,

                  // البحث
                  Padding(
                    padding: side,
                    child: InputField(
                      controller: searchController,
                      hint: "Search squads, lanes, or swimmers...",
                      prefix: const Icon(Icons.search),
                    ),
                  ),
                  gap,

                  // الكبسولات
                  Listviewcategorygrouplevel(),
                  gap,

                  // الكروت
                  GroupsListView(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
