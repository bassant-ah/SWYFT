import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/Models/CoachStateHomepage.dart';
import 'package:swimmer_app/Models/HeaderDataHomepage.dart';
import 'package:swimmer_app/Models/MilestoneModel.dart';
import 'package:swimmer_app/Models/NextSessionHomepage.dart';
import 'package:swimmer_app/Models/CoachingGroupsDataHomepage.dart';
import 'package:swimmer_app/customs/CaochingGroupsCard.dart';
import 'package:swimmer_app/customs/CoachingStateRow.dart';
import 'package:swimmer_app/customs/GreetingHeader.dart';
import 'package:swimmer_app/customs/PoolsideChronoCardHomepage.dart';
import 'package:swimmer_app/customs/RecentMilestoneCard.dart';
import 'package:swimmer_app/customs/custom%20AppBar.dart';
import 'package:swimmer_app/customs/NextSession.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => HomeViewState();
}

class HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    const gap = SizedBox(height: 12);

    return Scaffold(
      backgroundColor: AppColors.basic,
      body: Column(
        children: [
          customAppBar(text: "Home"),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              children: [
                GreetingHeader(
                  dataheader: Dataofheaderofhomepage(
                    name: "Coach Alex",
                    date: DateTime.now(),
                    profileImage: "assets/images/profile.png",
                    hasNotification: true,
                  ),
                ),
                NextSessionCard(
                  session: Nextsessionmodel(
                    groupName: "Group A",
                    startTime: DateTime(2026, 12, 14, 16, 30),
                    lanes: "4-5",
                  ),
                  onRosterTap: () {},
                ),
                gap,
                CoachingGroupsCard(
                  data: CoachingGroupsData(
                    activeSquads: 4,
                    swimmersCount: 38,
                    squadA: 10,
                    squadB: 12,
                    junior: 8,
                    masters: 8,
                  ),
                  onManageTap: () {},
                ),
                gap,
                CoachStatsRow(
                  stats: const CoachStats(
                    attendancePercent: 96,
                    presentCount: 34,
                    totalCount: 36,
                    excusedCount: 2,
                    evaluationsCount: 5,
                  ),
                  onReviewTap: () {},
                ),
                gap,
                const PoolsideChronoCard(),
                gap,
                RecentMilestoneCard(
                  milestone: Milestone(
                    swimmerName: "Ahmed K.",
                    imageUrl: "",
                    event: "50m Freestyle",
                    time: 26.4,
                    timeDiff: -0.8,
                    achievedAt: DateTime.now().subtract(
                      const Duration(minutes: 10),
                    ),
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
