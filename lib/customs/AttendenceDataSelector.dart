import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/Models/AttendanceDataSelector.dart';

class DateSelector extends StatelessWidget {
  const DateSelector({super.key, required this.model, required this.onChanged});
  final DateSelectorModel model;
  final ValueChanged<DateTime> onChanged;

  DateTime get date => model.date;

  String get _label {
    const m = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final today = DateUtils.isSameDay(date, DateTime.now()) ? 'Today, ' : '';
    return '$today${m[date.month - 1]} ${date.day}, ${date.year}';
  }

  Widget _button(
    IconData icon,
    VoidCallback onTap, [
    Color color = AppColors.fieldBg,
  ]) => IconButton(
    onPressed: onTap,
    icon: Icon(icon, size: 20, color: AppColors.navy),
    style: IconButton.styleFrom(
      backgroundColor: color,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          _button(
            Icons.chevron_left,
            () => onChanged(DateUtils.addDaysToDate(date, -1)),
          ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.calendar_today,
                  size: 16,
                  color: AppColors.navy,
                ),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(_label, style: style(14, FontWeight.w700)),
                ),
              ],
            ),
          ),
          _button(
            Icons.chevron_right,
            () => onChanged(DateUtils.addDaysToDate(date, 1)),
          ),
          const SizedBox(width: 4),
          _button(Icons.calendar_month, () async {
            final picked = await showDatePicker(
              context: context,
              initialDate: date,
              firstDate: DateTime(2020),
              lastDate: DateTime(2035),
            );
            if (picked != null) onChanged(picked);
          }, AppColors.smallcontanir),
        ],
      ),
    );
  }
}
