import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';

class infoRow extends StatelessWidget {
  const infoRow({
    super.key,
    required this.icon,
    required this.first,
    required this.second,
   this.boldFirst,
   this.boldSecond,

  });
  final IconData icon;
  final String first;
  final String second;
  final bool? boldFirst ;
  final bool ?boldSecond ;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppColors.activecolor, size: 20),
        const SizedBox(width: 12),
        Flexible(
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: first,
                  style: TextStyle(
                    color: boldFirst! ? AppColors.navy : Colors.grey[700],
                    fontWeight: boldFirst! ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
                const TextSpan(
                  text: '  •  ',
                  style: TextStyle(color: Color(0xFFC4C7CC)),
                ),
                TextSpan(
                  text: second,
                  style: TextStyle(
                    color: boldSecond! ? AppColors.navy : Colors.grey[700],
                    fontWeight: boldSecond! ? FontWeight.w700 : FontWeight.w400,
                  ),
                ),
              ],
            ),
            style: const TextStyle(fontSize: 14),
          ),
        ),
      ],
    );
  }
}
