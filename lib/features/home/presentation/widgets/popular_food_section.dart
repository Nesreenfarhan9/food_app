import 'package:app_food/features/home/presentation/widgets/popular_food_list.dart';
import 'package:app_food/features/home/presentation/widgets/popular_food_title.dart';
import 'package:flutter/material.dart';

class PopularFoodSection extends StatelessWidget {
  const PopularFoodSection({
    super.key,
    required this.onViewAll,
  });

  final VoidCallback onViewAll;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const PopularFoodTitle(),
        const SizedBox(height: 20),
        PopularFoodList(
          onViewAll: onViewAll,
        ),
      ],
    );
  }
}