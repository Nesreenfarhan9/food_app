import 'package:app_food/core/theme/app_colors.dart';
import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class GoToCartButton extends StatelessWidget {
  const GoToCartButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentGeometry.bottomCenter,
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            height: 88,
            decoration: BoxDecoration(
              color: AppColors.grey1,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(40),
                topRight: Radius.circular(40),
              ),
            ),
          ),
          Positioned(
            left: 40,
            right: 40,
            top: 10,

            child: SizedBox(
              height: 62,
              width: 280,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.grey,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(40),
                  ),
                ),
                onPressed: () {},
                child: Text("Go to Cart", style: Styles.textStyle18_400),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
