
import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';

class circleImage extends StatelessWidget {
  const circleImage({
    super.key,
    required this.height,
    required this.width,
    required this.opacity,
    required this.image,
  });
  final double height;
  final double width;
  final double opacity;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: height,
      height: width,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        //color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: AppColors.label.withValues(alpha: 0.10),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipOval(
        child: Stack(
          fit: StackFit.expand,
          children: [
            
            Opacity(
              opacity: opacity,
              child: Image.asset(image, fit: BoxFit.cover),
            ),
          ],
        ),
      ),
    );
  }
}
