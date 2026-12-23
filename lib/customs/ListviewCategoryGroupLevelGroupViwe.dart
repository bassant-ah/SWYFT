import 'package:flutter/material.dart';
import 'package:swimmer_app/customs/smallContinareofGroupview.dart';

class Listviewcategorygrouplevel extends StatefulWidget {
  const Listviewcategorygrouplevel({super.key});

  @override
  State<Listviewcategorygrouplevel> createState() => ListviewcategorygrouplevelState();
}

class ListviewcategorygrouplevelState extends State<Listviewcategorygrouplevel> {
  final groups = ['All Groups (4)', 'Competitive', 'Junior Squad', 'Beginners'];
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: groups.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          return Smallcontinareofgroupview(
            text: groups[index],
            isSelected: index == _selectedIndex,
            onTap: () => setState(() => _selectedIndex = index),
          );
        },
      ),
    );
  }
}
