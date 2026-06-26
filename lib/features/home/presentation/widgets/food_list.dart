
import 'package:app_food/features/home/presentation/widgets/food_item.dart';
import 'package:flutter/material.dart';

class FoodList extends StatelessWidget {
  const FoodList({
    super.key,
    required this.category,
  });

  final String category;

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> foods = [
      {
        "image": "assets/images/image_banner2.jpg",
        "name": "Appam & Stew - 2 nos",
        "price": "\$180",
        "kcal": "320",
        "weight": "320",
        "favorite": false,
        "category": "Breakfast",
      },
      {
        "image": "assets/images/image_banner2.jpg",
        "name": "Chicken Burger",
        "price": "\$220",
        "kcal": "450",
        "weight": "420",
        "favorite": false,
        
      },
      {
        "image": "assets/images/image_banner2.jpg",
        "name": "Butter Chicken",
        "price": "\$260",
        "kcal": "600",
        "weight": "500",
     
        
      },
      {
        "image": "assets/images/image_banner2.jpg",
        "name": "Healthy Salad",
        "price": "\$150",
        "kcal": "250",
        "weight": "280",
     
      
      },
    ];

   

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: foods.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
      
        final item = foods[index];

        return FoodItem(
          image: item["image"],
          name: item["name"],
          price: item["price"],
          kcal: item["kcal"],
          weight: item["weight"],
        
        );
      },
    );
  }
}