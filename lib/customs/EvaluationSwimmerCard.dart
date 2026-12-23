import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/Models/EvaluationSwimmerCard.dart';

////الكارد اللي فيها اسمه وصوره وكدا//////

class AssessmentSwimmerCard extends StatelessWidget {
  const AssessmentSwimmerCard({super.key, required this.model, required this.onChange});
  final AssessmentSwimmerModel model;
  final VoidCallback onChange;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: AppColors.smallcontanir,
            backgroundImage: model.imageUrl == null ? null : NetworkImage(model.imageUrl!),
            child: model.imageUrl == null ? Text(model.name[0], style: style(14, FontWeight.bold)) : null,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${model.name}  Lvl ${model.level}', style: style(15, FontWeight.w800)),
                Text(model.info, style: style(11, FontWeight.w500, Colors.blueGrey)),
              ],
            ),
          ),
          IconButton(onPressed: onChange, icon: const Icon(Icons.unfold_more, color: AppColors.navy)),
        ],
      ),
    );
  }
}
