import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';

class InputField extends StatelessWidget {
  final TextEditingController controller;
  final IconData? icon;
  final String hint;
  final bool obscure;
  final Widget? suffix;
  final TextInputType? keyboardType;
  final String? label;
  final Widget? prefix;
  final String? errorText;

  const InputField({
    required this.controller,
    this.icon,
    required this.hint,
    this.obscure = false,
    this.suffix,
    this.keyboardType,
    this.label,
    this.errorText,
    this.prefix,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscure,

      keyboardType: keyboardType,

      style: TextStyle(fontSize: 14, color: AppColors.label),
      decoration: InputDecoration(
        errorText: errorText,
        labelText: label,
        labelStyle: TextStyle(
          fontSize: 12,
          //: FontWeight.w700,
          color: AppColors.label,
        ),

        suffixIcon: suffix,
        prefixIcon: prefix,
        prefixStyle: TextStyle(color: AppColors.label),
        filled: true,
        fillColor: AppColors.fieldBg,
        hintStyle: TextStyle(color: AppColors.navy),
        //contentPadding: EdgeInsets.symmetric(vertical: 16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: AppColors.fieldBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: AppColors.navy.withOpacity(0.5),
            width: 1.5,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Colors.red),
        ),
      ),
    );
  }
}
