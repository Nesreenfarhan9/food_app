import 'package:app_food/core/theme/app_colors.dart';
import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class TotalPriceCard extends StatelessWidget {
  const TotalPriceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      width: double.infinity,
      height: 67,
      decoration: BoxDecoration(
        color: AppColors.grey1,
        borderRadius: BorderRadius.circular(40),
      ),
      child: Row(
        children: [
          Text("Total", style: Styles.textStyle18_400),

          const SizedBox(width: 10),

          const Expanded(child: Divider(color: Colors.white)),

          const SizedBox(width: 10),

          Text("\$140", style: Styles.textStyle18_400),
        ],
      ),
    );
  }
}
