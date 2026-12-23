import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';

class AssessmentTabs extends StatelessWidget {
  const AssessmentTabs({
    super.key,
    required this.titles,
    required this.selected,
    required this.onSelect,
  });
  final List<String> titles;
  final int selected;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (var i = 0; i < titles.length; i++)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: Text(
                  titles[i],
                  style: style(
                    12,
                    FontWeight.w700,
                    i == selected ? Colors.white : AppColors.navy,
                  ),
                ),
                selected: i == selected,
                showCheckmark: false,
                selectedColor: AppColors.navy,
                backgroundColor: Colors.white,
                onSelected: (_) => onSelect(i),
              ),
            ),
        ],
      ),
    );
  }
}
