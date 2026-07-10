import 'package:app_food/core/theme/app_colors.dart';
import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class ReserveTitle extends StatelessWidget {
  const ReserveTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Hello, Hammam",
             style: Styles.textStyle16_600.copyWith( color: AppColors.white.withValues(alpha: .45),
            ),
          ),

          SizedBox(height: 12),

          Text(
            "Reserve A Table\nAt Pargon",
            style: Styles.textStyle24_500,
          ),
        ],
      ),
    );
  }
}