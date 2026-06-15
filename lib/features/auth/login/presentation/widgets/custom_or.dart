import 'package:app_food/core/theme/app_colors.dart';
import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class  CustomOr extends StatelessWidget {
  const CustomOr({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Divider(color: AppColors.white, indent: 25, endIndent: 18),
        ),
        Text("OR", style: Styles.textStyle16_600),
        Expanded(
          child: Divider(color: AppColors.white, indent: 10, endIndent: 18),
        ),
      ],
    );
  }
}