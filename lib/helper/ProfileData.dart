import 'package:flutter/material.dart';
import 'package:swimmer_app/Models/ProfileAcadmyInfo.dart';
import 'package:swimmer_app/Models/ProfileCertification.dart';
import 'package:swimmer_app/Models/ProfileCoachExperience.dart';
import 'package:swimmer_app/Models/ProfileCoachHeader.dart';
import 'package:swimmer_app/Models/ProfileSetting.dart';

class CoachProfileData {
  static const header = CoachHeaderModel(
    name: 'Coach Alex Morgan',
    role: 'Head Swimming Coach & Technical Director',
    academy: 'Aquamarine Swimming Academy',
    buttonText: 'Edit Coach Profile',
  );

  static const academy = CoachAcademyModel(
    season: 'Season 2024 / 2025',
    name: 'Aquamarine Swimming Academy',
    location: 'Olympic Training Center & Flume Lab',
    squads: '4 Active (A-D)',
    athletes: '38 Swimmers',
    facility: 'Olympic 50m (Lanes 1-6) • High-Speed Flume Lab',
  );

  static const experiences = [
    CoachExperienceModel(
      title: 'Head Coach',
      club: 'Aquamarine Swimming Academy',
      period: '2021 - Present',
      description:
          'Leading elite competitive division with 14 national championship medals and modern lactate-guided training protocols.',
    ),
    CoachExperienceModel(
      title: 'Assistant Senior Coach',
      club: 'Metropolitan Aquatic Club',
      period: '2017 - 2021',
      description:
          'Managed distance & sprint training regimens, bio-mechanical stroke diagnostics, and dryland cross-training modules.',
    ),
  ];

  static const certifications = CoachCertificationsModel(
    title: 'Certifications & Accreditations',
    items: [
      'ASCA Level 4 Certified Coach',
      'FINA / World Aquatics Coaching License',
      'Red Cross Lifeguard & CPR Pro Certified',
    ],
  );

  static const settings = [
    CoachSettingModel(
      title: 'Notifications & Heat Alerts',
      subtitle: 'Sound alerts during active heats',
      icon: Icons.notifications_active_outlined,
    ),
    CoachSettingModel(
      title: 'Sync with Lane Timers',
      subtitle: 'Quantum touchpads & digital boards',
      icon: Icons.timer_outlined,
      trailing: 'Active',
    ),
    CoachSettingModel(
      title: 'Language',
      subtitle: 'Interface localization',
      icon: Icons.translate,
      trailing: 'English (US) >',
    ),
    CoachSettingModel(
      title: 'Logout',
      subtitle: 'Sign out of Captain Console',
      icon: Icons.logout,
      danger: true,
    ),
  ];

  static const version = 'Sebbah Swyft Aquatic Captain v2.4.1';
}
