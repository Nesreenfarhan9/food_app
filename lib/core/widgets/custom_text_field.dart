import 'package:app_food/core/theme/app_colors.dart';
import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.hintText,
    required this.controller,
    this.validator,
    this.keyboardType,
    required this.obscureText,
    this.prefixIcon,
    this.suffixIcon,
    this.prefixIconColor,
    this.onChanged
  });
  final String hintText;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final bool obscureText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Color? prefixIconColor;
   final void Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      onChanged: onChanged,
      keyboardType: keyboardType,
      obscureText: obscureText,
      style: Styles.textStyle18_400.copyWith( color: AppColors.white),
      decoration: InputDecoration(
        
        hintText: hintText,
        hintStyle: Styles.textStyle18_400.copyWith(
          color: AppColors.white.withValues(alpha: 0.59),
        ),
        prefixIcon: prefixIcon,
        prefixIconConstraints: const BoxConstraints(
          minWidth: 24,
          minHeight: 24,
        ),
        

        suffixIcon: suffixIcon,
        prefixIconColor:
            prefixIconColor ?? AppColors.white.withValues(alpha: 0.59),
        fillColor: AppColors.textFieldColorBackgound.withValues(alpha: 0.32),
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
          
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: const BorderSide(color: AppColors.yellow),
        ),
      ),
    );
  }
}
