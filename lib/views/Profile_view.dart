import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/customs/ProfilAcademy.dart';
import 'package:swimmer_app/customs/ProfileCertification.dart';
import 'package:swimmer_app/customs/ProfileExperience.dart';
import 'package:swimmer_app/customs/ProfileSetting.dart';
import 'package:swimmer_app/customs/ProfleHeader.dart';
import 'package:swimmer_app/customs/custom%20AppBar.dart';
import 'package:swimmer_app/helper/ProfileData.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  void _soon(String title) => ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text('$title: coming soon')));

  Widget _section(String text) => Padding(
    padding: const EdgeInsets.fromLTRB(4, 6, 4, 8),
    child: Text(text, style: style(10, FontWeight.w800, AppColors.activecolor)),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            customAppBar(text: "Profile"),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                children: [
                  CoachHeader(
                    model: CoachProfileData.header,
                    onEdit: () => _soon('Edit profile'),
                  ),
                  const CoachAcademy(model: CoachProfileData.academy),
                  _section('CAREER & ACCREDITATIONS'),
                  for (final e in CoachProfileData.experiences)
                    CoachExperience(model: e),
                  const CoachCertifications(
                    model: CoachProfileData.certifications,
                  ),
                  _section('SETTINGS & EQUIPMENT'),
                  for (final s in CoachProfileData.settings)
                    CoachSettingTile(model: s, onTap: () => _soon(s.title)),
                  const SizedBox(height: 8),
                  Center(
                    child: Text(
                      CoachProfileData.version,
                      style: style(10, FontWeight.w500, Colors.blueGrey),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
