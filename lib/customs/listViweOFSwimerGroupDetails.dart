import 'package:flutter/material.dart';
import 'package:swimmer_app/Models/SwimmerCardModel.dart';
import 'package:swimmer_app/customs/CardOfSwimmerGroupDetails.dart';


class Listviweofswimer extends StatelessWidget {
  const Listviweofswimer({super.key});

  // بيانات مؤقتة لحد ما الـ API يجهز
  static const swimmers = [
    SwimmerCardModel(
      id: 1,
      name: "Ahmed Khalil",
      isPresent: true,
      status: "On Deck",
      level: 5,
      specialty: "Sprint Sp",
      event: "50m Freestyle",
      bestTime: 26.4,
    ),
    SwimmerCardModel(
      id: 2,
      name: "Omar Samy",
      isPresent: false,
      status: "Excused",
      level: 4,
      specialty: "Backstroke",
      event: "100m Backstroke",
      bestTime: 68.2,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: swimmers.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) =>SwimmerCard (
        swimmer: swimmers[index],
        onTap: () {},
      ),
    );
  }
}