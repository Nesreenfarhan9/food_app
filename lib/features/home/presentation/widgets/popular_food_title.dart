import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class PopularFoodTitle extends StatelessWidget {
  const PopularFoodTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      "Popular",
      style: Styles.textStyle26_700,
    );
  }
}