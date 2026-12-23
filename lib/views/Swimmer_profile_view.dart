import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/Models/SwimmerProfileCoachNote.dart';
import 'package:swimmer_app/Models/SwimmerProfileModel.dart';
import 'package:swimmer_app/Models/SwimmerProfileProgrees.dart';
import 'package:swimmer_app/Models/SwimmerProfileProgressLevelCard.dart';
import 'package:swimmer_app/Models/SwimmerProfileProgressPoint.dart';
import 'package:swimmer_app/Models/SwimmerProfileStateModel.dart';
import 'package:swimmer_app/Models/SwimmerProfileStrokeSkilles.dart';
import 'package:swimmer_app/customs/SwimmerProfileCoachNote.dart';
import 'package:swimmer_app/customs/SwimmerProfileDataCard.dart';
import 'package:swimmer_app/customs/SwimmerProfileProgressionChartCard.dart';
import 'package:swimmer_app/customs/SwimmerProfileStateRow.dart';
import 'package:swimmer_app/customs/SwimmerProfileStroke.dart';
import 'package:swimmer_app/customs/SwimmerProfileprogressLevelCard.dart';
import 'package:swimmer_app/customs/SwimmerprofileHeaderTop.dart';
import 'package:swimmer_app/customs/custom%20AppBar.dart';

class SwimmerProfileView extends StatelessWidget {
  const SwimmerProfileView({super.key});

  // ===== بيانات مؤقتة لحد ما الـ API يجهز =====
  static const profile = SwimmerProfileModel(
    id: 1,
    name: "Ahmed Khalil",
    groupName: "Group A",
    lane: 4,
    age: 17,
    level: 5,
    specialty: "Competitive Sprinter",
    academy: "Aquamarine Academy",
    parentName: "Mona K",
    parentPhone: "+1 (555) 392-1084",
  );

  static const stats = SwimmerStatsModel(
    seasonPb: 26.42,
    pbChange: -0.38,
    attendancePercent: 96.8,
    attendedSets: 24,
    totalSets: 25,
    strokeRate: 48,
    cadenceLabel: "High Cadence",
  );

  static const levelProgress = LevelProgressModel(
    title: "Level 5 Mastery",
    nextLevel: "Senior Elite Squad",
    progress: 0.88,
    currentStandard: "Regional Standard",
    targetGoal: "25.90s Breakout",
  );

  static const progression = ProgressionModel(
    event: "50m Freestyle",
    pbTime: 26.4,
    points: [
      ProgressPointModel(label: "Nov", time: 28.1),
      ProgressPointModel(label: "Dec", time: 27.6),
      ProgressPointModel(label: "Jan", time: 27.3),
      ProgressPointModel(label: "Feb", time: 26.95),
      ProgressPointModel(label: "Mar", time: 26.55),
      ProgressPointModel(label: "Apr", time: 26.4),
    ],
  );

  static const strokeSkills = [
    StrokeSkillModel(
      stroke: "Freestyle",
      skill: "Advanced Sprint Cadence",
      percent: 94,
    ),
    StrokeSkillModel(
      stroke: "Butterfly",
      skill: "High Kick Efficiency",
      percent: 82,
    ),
    StrokeSkillModel(
      stroke: "Backstroke",
      skill: "Flip Turn Velocity",
      percent: 76,
    ),
    StrokeSkillModel(
      stroke: "Breaststroke",
      skill: "Glide Duration",
      percent: 68,
    ),
  ];

  static final coachNote = CoachNoteModel(
    id: 1,
    note:
        "Superb kick frequency in the final 15m. Focus next week on breath control during turn breakout to avoid early hydro-drag.",
    recordedAt: DateTime.now().subtract(const Duration(days: 1)),
    sessionName: "Turn Analysis Set",
    isVerified: true,
    coachName: "Coach Alex Rivera",
    coachRole: "Head Coach, Sprint Division",
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.basic,
      body: SafeArea(
        child: Column(
          children: [
            customAppBar(text: "Swimmer Details"),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                child: Column(
                  children: [
                    ProfileTopBar(groupName: profile.groupName),
                    const SizedBox(height: 16),
                    ProfileHeaderCard(swimmer: profile),
                    const SizedBox(height: 16),
                    ProfileStatsRow(stats: stats),
                    const SizedBox(height: 16),
                    const LevelProgressCard(level: levelProgress),
                    const SizedBox(height: 16),
                    const ProgressionChartCard(progression: progression),
                    const SizedBox(height: 16),
                    const StrokeCompetencyCard(skills: strokeSkills),
                    const SizedBox(height: 16),
                    CoachNotesCard(
                      note: coachNote,
                      onStartDrill: () {},
                      onAddNote: () {},
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
