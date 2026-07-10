import 'package:app_food/core/theme/app_colors.dart';
import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class Reservationinfo extends StatelessWidget {
  const Reservationinfo({
    super.key,
    required this.title,
    required this.value,
  });

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 20,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style:
                        Styles.textStyle15_500.copyWith(
                      color: AppColors.white.withValues(
                        alpha: 0.60,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    value,
                    style:
                        Styles.textStyle15_500.copyWith(
                      color: AppColors.white.withValues(
                        alpha: 0.60,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Divider(
            height: 1,
            color: AppColors.white.withValues(
              alpha: 0.20,
            ),
          ),
        ],
      ),
    );
  }
}