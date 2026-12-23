import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/Models/SwimmerProfileCoachNote.dart';

class CoachNotesCard extends StatelessWidget {
  const CoachNotesCard({
    super.key,
    required this.note,
    this.onStartDrill,
    this.onAddNote,
  });
  final CoachNoteModel note;
  final VoidCallback? onStartDrill;
  final VoidCallback? onAddNote;

  String _recordedText() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(
      note.recordedAt.year,
      note.recordedAt.month,
      note.recordedAt.day,
    );
    final diff = today.difference(day).inDays;
    if (diff == 0) return 'Today';
    if (diff == 1) return 'Yesterday';
    return '${day.day}/${day.month}/${day.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: const BoxDecoration(
                  color: AppColors.smallcontanir,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.sports, color: AppColors.navy),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Coach Assessment Notes',
                      style: style(17, FontWeight.w800),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Recorded ${_recordedText()} • ${note.sessionName}',
                      style: style(11, FontWeight.bold, Colors.grey.shade700),
                    ),
                  ],
                ),
              ),
              if (note.isVerified)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.success.withAlpha(30),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Verified',
                    style: style(11, FontWeight.bold, AppColors.success),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.basic,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: Icon(
                    Icons.format_quote,
                    size: 22,
                    color: AppColors.aqua.withAlpha(200),
                  ),
                ),
                Text(
                  '“${note.note}”',
                  style: style(16, FontWeight.w500).copyWith(height: 1.6),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 14,
                      backgroundColor: AppColors.smallcontanir,
                      backgroundImage: note.coachImageUrl != null
                          ? NetworkImage(note.coachImageUrl!)
                          : null,
                      child: note.coachImageUrl == null
                          ? const Icon(
                              Icons.person,
                              size: 16,
                              color: AppColors.navy,
                            )
                          : null,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text.rich(
                        TextSpan(
                          text: note.coachName,
                          style: style(
                            12,
                            FontWeight.bold,
                            Colors.grey.shade700,
                          ),
                          children: [
                            TextSpan(
                              text: ' • ${note.coachRole}',
                              style: style(
                                12,
                                FontWeight.bold,
                                AppColors.activecolor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                flex: 3,
                child: FilledButton.icon(
                  onPressed: onStartDrill,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.navy,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  icon: const Icon(Icons.timer_outlined),
                  label: const Text('Start Drill Heat'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 2,
                child: FilledButton.icon(
                  onPressed: onAddNote,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.smallcontanir,
                    foregroundColor: AppColors.navy,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  icon: const Icon(Icons.edit_note),
                  label: const Text('Add Note'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
