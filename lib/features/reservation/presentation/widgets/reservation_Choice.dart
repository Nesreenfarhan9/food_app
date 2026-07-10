
import 'package:app_food/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class ReservationChoice extends StatelessWidget {
  const ReservationChoice({
    super.key,
    required this.number,
    this.dayName,
    required this.selected,
    required this.ontap,
    this.width = 50,
    this.height = 70,
  });

  final String number;
  final String? dayName;
  final bool selected;
  final VoidCallback ontap;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: selected ? AppColors.yellow : AppColors.grey2,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              number,
              style: TextStyle(
                fontSize: selected ? 22 : 20,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),

            if (selected && dayName != null) ...[
              const SizedBox(height: 2),
              Text(
                dayName!,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
