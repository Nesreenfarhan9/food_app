import 'package:app_food/core/theme/app_colors.dart';
import 'package:app_food/features/home/presentation/widgets/popular_food_item.dart';
import 'package:flutter/material.dart';

class PopularFoodList extends StatelessWidget {
  const PopularFoodList({
    super.key,
    required this.onViewAll,
  });

  final VoidCallback onViewAll;

  @override
  Widget build(BuildContext context) {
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
    ];

    return SizedBox(
      height: 255,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: foods.length + 1,
        separatorBuilder: (_, __) => const SizedBox(width: 18),
        itemBuilder: (context, index) {
          if (index == foods.length) {
            return GestureDetector(
              onTap: onViewAll,
              child: Container(
                width: 173,
                decoration: BoxDecoration(
                  color: AppColors.grey,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 30,
                      color:AppColors.white,
                    ),
                    SizedBox(height: 10),
                    Text(
                      "View All",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.white
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          final item = foods[index];

          return PopularFoodItem(
            image: item["image"],
            name: item["name"],
            price: item["price"],
            kcal: item["kcal"],
            weight: item["weight"],
           
          );
        },
      ),
    );
  }
}