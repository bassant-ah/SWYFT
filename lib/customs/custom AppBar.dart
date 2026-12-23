import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';

class customAppBar extends StatelessWidget {
  const customAppBar({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.background,
        border: Border(
          bottom: BorderSide(color: AppColors.label.withOpacity(0.1)),
        ),
      ),
      width: double.infinity,

      child: SafeArea(
        top: true,
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Container(
                height: 30,
                width: 30,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  image: DecorationImage(
                    image: AssetImage(klogo),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                text,
                style: TextStyle(
                  color: AppColors.navy,
                  fontFamily: "Inter",
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),

              GestureDetector(
                onTap: () {},
                child: CircleAvatar(
                  radius: 16,
                  backgroundImage: AssetImage(
                    "assets/1091419290985084861.jfif",
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
