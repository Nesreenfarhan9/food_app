import 'package:app_food/features/home/presentation/widgets/category_item.dart';
import 'package:flutter/material.dart';

class CategoryList extends StatelessWidget {
  const CategoryList({
    super.key,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  final String selectedCategory;
  final ValueChanged<String> onCategorySelected;

  @override
  Widget build(BuildContext context) {
    final categories = [
      {
        "title": "Breakfast",
        "image": "assets/images/breakfast.jpeg",
      },
      {
        "title": "Lunch",
        "image": "assets/images/lunch.jpeg",
      },
      {
        "title": "Dinner",
        "image": "assets/images/dinner.jpeg",
      },
      {
        "title": "Healthy",
        "image": "assets/images/health.jpeg",
      },
    ];

    return SizedBox(
      height: 100,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 26),
        itemBuilder: (context, index) {
          final category = categories[index];

          return CategoryItem(
            image: category["image"]!,
            text: category["title"]!,
            isSelected: selectedCategory == category["title"],
            onTap: () {
              onCategorySelected(category["title"]!);
            },
          );
        },
      ),
    );
  }
}