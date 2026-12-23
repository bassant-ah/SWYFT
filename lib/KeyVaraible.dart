import 'package:flutter/material.dart';

String klogo =
    "assets/the_exact_same_swyft_logo_and_text_from_the_reference_image_but_change_the.png";
String splashScreenImage = "assets/1138918193306708796.jfif";
String fontfamily = "Inter";

class AppColors {
  static const Color navy = Color(0xFF0B3B5C);
  static const background = Color(0xFFF4F6F9);
  static const fieldBg = Color(0xFFF3F4F6);
  static const fieldBorder = Color(0xFFE5E7EB);
  static const hint = Color(0xFF9CA3AF);
  static const label = Color(0xFF1F2937);
  static const basic = Color(0xffECF5FF);
  static const smallcontanir = Color(0xffD6EBFE);
  static const activecolor = Color(0xff006973);
  static const aqua = Color(0xFF6BEBFC);
  static const success = Color(0xFF10B981);
}

TextStyle style(
  double size,
  FontWeight weight, [
  Color color = AppColors.navy,
]) => TextStyle(
  fontFamily: "Inter",
  fontSize: size,
  fontWeight: weight,
  color: color,
);
