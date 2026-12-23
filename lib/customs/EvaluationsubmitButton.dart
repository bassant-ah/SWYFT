import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';

class SubmitButton extends StatelessWidget {
  const SubmitButton({super.key, required this.onPressed});
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        FilledButton.icon(
          onPressed: onPressed,
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.navy,
            minimumSize: const Size.fromHeight(54),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          ),
          icon: const Icon(Icons.send),
          label: Text('Submit Evaluation & Send to Swimmer Portal', textAlign: TextAlign.center, style: style(13, FontWeight.w700, Colors.white)),
        ),
        const SizedBox(height: 8),
        Text('Synced with Sebbah Central Training Telemetry', style: style(11, FontWeight.w500, Colors.blueGrey)),
      ],
    );
  }
}
