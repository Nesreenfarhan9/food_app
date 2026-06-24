import 'package:app_food/core/theme/app_colors.dart';
import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AppNavBar extends StatefulWidget {
  const AppNavBar({super.key});

  @override
  State<AppNavBar> createState() => _AppNavBarState();
}

class _AppNavBarState extends State<AppNavBar> {
  
  final List<String> icons = [
    "assets/icons/map_restaurant.svg",
    "assets/icons/Group.svg",
    "assets/icons/cart-svgrepo-com.svg",
    "assets/icons/uil_setting.svg",
  ];

  final List<String> label = ["Home", "Tables", "Cart", "Settings"];

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: AppColors.grey,
        borderRadius: BorderRadius.circular(35),
      ),
      child: Row(
        children: List.generate(icons.length, (index) {
          final bool isSelected = currentIndex == index;
          return GestureDetector(
            onTap: () {
              setState(() {
                currentIndex = index;
              });
            },
            child: AnimatedContainer(
              duration: Duration(milliseconds: 300),
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: isSelected ? 16 : 0,
                vertical: 10,
              ),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.yellow : AppColors.grey,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                children: [
                  SvgPicture.asset(icons[index], width: 25, height: 25),
                  if (isSelected) ...[
                    const SizedBox(width: 8),
                    Text(label[index], style: Styles.textStyle19_500),
                  ],
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
