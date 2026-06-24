import 'package:app_food/features/search/presentation/widgets/grid_item.dart';
import 'package:flutter/material.dart';

class FoodGrid extends StatelessWidget {
  FoodGrid({super.key});
  final List<Map<String, dynamic>> foods = [
    {
      "image": "assets/images/image_banner2.jpg",
      "name": "Plain Dosa",
      "price": "\$80",
      "kcal": "320",
      "weight": "320",
    },
    {
      "image": "assets/images/image_banner2.jpg",
      "name": "Chicken Burger",
      "price": "\$120",
      "kcal": "450",
      "weight": "420",
    },
    {
      "image": "assets/images/image_banner2.jpg",
      "name": "Cheese Pizza",
      "price": "\$180",
      "kcal": "650",
      "weight": "520",
    },
     {
      "image": "assets/images/image_banner2.jpg",
      "name": "Cheese Pizza",
      "price": "\$180",
      "kcal": "650",
      "weight": "520",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 255,
      child: GridView.builder(
        itemCount: foods.length,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.27,
        ),
        itemBuilder: (context, index) {
          final item = foods[index];
          return GridItem(
            image: item["image"]!,
            name: item["name"]!,
            price: item["price"]!,
            kcal: item["kcal"]!,
            weight: item["weight"]!,
          );
        },
      ),
    );
  }
}
