import 'package:app_food/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    required this.textStyle,
    required this.isActive
  });

  final String text;
  final VoidCallback onPressed;
  final TextStyle textStyle;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 281,
      height: 61,
      child: ElevatedButton(
        onPressed: isActive ?onPressed:null,
        style: ElevatedButton.styleFrom(
          
          backgroundColor: isActive? AppColors.textFieldColorBackgound:AppColors.white,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 0,
        ),
        child: Text(text, style: textStyle.copyWith(color: isActive?AppColors.dark:AppColors.white)),
      ),
    );
  }
}
