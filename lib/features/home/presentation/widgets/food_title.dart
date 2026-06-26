import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';



class FoodTitle extends StatelessWidget {
  const FoodTitle({
    super.key,
    required this.title,
  });

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Styles.textStyle26_700,
    );
  }
}