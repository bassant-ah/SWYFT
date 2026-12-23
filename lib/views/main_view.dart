import 'package:flutter/material.dart';
import 'package:swimmer_app/customs/bottomnav.dart';
import 'package:swimmer_app/views/Attendance_View.dart';
import 'package:swimmer_app/views/Evaluation_view.dart';
import 'package:swimmer_app/views/Groups_view.dart';
import 'package:swimmer_app/views/Profile_view.dart';
import 'package:swimmer_app/views/home_view.dart';

class MainView extends StatefulWidget {
  const MainView({super.key});

  @override
  State<MainView> createState() => _MainViewState();
}

class _MainViewState extends State<MainView> {
  int index = 0;

  final List<Widget> pages = const [
    HomeView(), // 0 Home
    GroupsView(), // 1 Groups
    AttendanceView(), // 2
    EvaluationView(), // 3
    ProfileView(), // 4
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: index, children: pages),
      bottomNavigationBar: CustomBottomNav(
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
      ),
    );
  }
}
