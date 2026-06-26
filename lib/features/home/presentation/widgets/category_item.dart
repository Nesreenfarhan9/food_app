import 'package:app_food/core/theme/app_colors.dart';
import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({
    super.key,
    required this.image,
    required this.text,
    required this.isSelected,
    this.onTap,
  });

  final String image;
  final String text;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected
                    ? AppColors.yellow
                    : Colors.transparent,
                width: 2,
              ),
            ),
            child: ClipOval(
              child: Image.asset(
                image,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            text,
            style: Styles.textStyle10_600.copyWith(
              color: isSelected
                  ? AppColors.yellow
                  : Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}