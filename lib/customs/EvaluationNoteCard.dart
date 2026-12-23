import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';

class NotesCard extends StatelessWidget {
  const NotesCard({super.key, required this.controller});
  static const _tags = ['Head position', 'Kick tempo', 'Great breakout'];
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Coaching Notes & Form Feedback',
                  style: style(13, FontWeight.w800),
                ),
              ),
              ValueListenableBuilder(
                valueListenable: controller,
                builder: (_, value, __) => Text(
                  '${value.text.length} chars',
                  style: style(10, FontWeight.w600),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          TextField(
            controller: controller,
            minLines: 3,
            maxLines: 6,
            style: style(13, FontWeight.w500),
            decoration: const InputDecoration(
              filled: true,
              fillColor: AppColors.basic,
              border: InputBorder.none,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            children: [
              for (final tag in _tags)
                ActionChip(
                  label: Text('+ $tag', style: style(10, FontWeight.w700)),
                  onPressed: () => addTag(tag),
                ),
            ],
          ),
        ],
      ),
    );
  }

  void addTag(String tag) {
    final text = '${controller.text} $tag.'.trim();
    controller.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}
