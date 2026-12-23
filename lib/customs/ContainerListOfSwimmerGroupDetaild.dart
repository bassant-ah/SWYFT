import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';

class Containatlistofswimmer extends StatelessWidget {
  const Containatlistofswimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          const Badge(
            alignment: Alignment.bottomRight,
            smallSize: 16,
            backgroundColor: Colors.greenAccent,
            child: CircleAvatar(
              radius: 32,
              backgroundColor: AppColors.navy,
              child: Text(
                'AK',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          ),
          const SizedBox(width: 16),

          // الكلام اللي في النص
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Ahmed Khalil',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.navy,
                  ),
                ),
                const SizedBox(height: 8),
                box(
                  'Present • On Deck',
                  const Color(0xFFE6F7F0),
                  const Color(0xFF0F6B4A),
                ),
                const SizedBox(height: 6),
                const Row(
                  children: [
                    Text('Level 5', style: TextStyle(color: Color(0xFF006875))),
                    Text('  •  ', style: TextStyle(color: Colors.grey)),
                    Flexible(
                      child: Text(
                        'Sprint Specialist',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(
                      Icons.timer_outlined,
                      size: 20,
                      color: Color(0xFF006875),
                    ),
                    const SizedBox(width: 6),
                    const Flexible(
                      child: Text(
                        '50m Freestyle',
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 6),
                    IconButton(
                      onPressed: () {},
                      style: IconButton.styleFrom(
                        backgroundColor: const Color(0xFFEAF6F9),
                      ),
                      icon: const Icon(
                        Icons.chevron_right,
                        color: AppColors.navy,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Widget box(String text, Color background, Color textColor) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
    decoration: BoxDecoration(
      color: background,
      borderRadius: BorderRadius.circular(8),
    ),
    child: Text(
      text,
      style: TextStyle(
        color: textColor,
        fontSize: 13,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}
