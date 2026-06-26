
import 'package:app_food/features/home/presentation/widgets/food_list.dart';
import 'package:app_food/features/home/presentation/widgets/food_title.dart';
import 'package:flutter/material.dart';

class FoodSection extends StatelessWidget {
  const FoodSection({
    super.key,
    required this.title,
  });

  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FoodTitle(title: title),
        const SizedBox(height: 20),
        FoodList(category: title),
      ],
    );
  }
}