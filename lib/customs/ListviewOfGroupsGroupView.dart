import 'package:flutter/material.dart';
import 'package:swimmer_app/Models/containarGroupDetailsmodel.dart';
import 'package:swimmer_app/customs/ContairnerOfGroups.dart';

class GroupsListView extends StatelessWidget {
  GroupsListView({super.key});

  final List<GroupModel> groups = [/////داتا وهمبه\\\\\\\

    GroupModel(
      title: 'Group A - Morning Elite',
      level: 'Competitive Level 5',
      days: 'Mon, Wed, Fri',
      time: '06:00 AM - 07:30 AM',
      pool: 'Olympic Main Pool',
      lanes: 'Lanes 3-5',
      swimmersCount: 12,
      coaches: 'Coach Alex & Coach Sarah',
      attendance: 92,
      isActive: true,
    ),
    GroupModel(
      title: 'Group B - Afternoon Sprint',
      level: 'Intermediate Level 4',
      days: 'Tue, Thu',
      time: '04:30 PM - 06:00 PM',
      pool: 'Indoor Aquatic Center',
      lanes: 'Lanes 1-2',
      swimmersCount: 10,
      coaches: 'Coach Alex',
      attendance: 85,
      isActive: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      itemCount: groups.length,
      separatorBuilder: (_, _) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        final group = groups[index];

        return Groupcardview(dataGroup: group);
      },
    );
  }
}
