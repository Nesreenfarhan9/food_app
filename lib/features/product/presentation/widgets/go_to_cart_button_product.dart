import 'package:app_food/core/theme/app_colors.dart';
import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:app_food/features/home/data/model/popular/product_model.dart';
import 'package:flutter/material.dart';



class GoToCartButtonProduct extends StatelessWidget {
  const GoToCartButtonProduct({super.key, required this.product});
     final ProductModel product;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 90,
              decoration: const BoxDecoration(
                color: AppColors.grey1,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
            ),
          ),

          Positioned(
            top: 50,
         
            right: 30,
            child: SizedBox(
              height: 52,
              width: 200,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.grey,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {},
                child: Text(
                  "NEXT",
                  style: Styles.textStyle18_400,
                ),
              ),
            ),
          ),
          Positioned(
            left: 20,
            top: 40,
            bottom: 10,
            child: Column(
              children: [
                Text("Total Price",style: Styles.textStyle20_500),
                
                 Text("\$${product.price.toString()}",style: Styles.textStyle16_700),
            
              ],
            ),
          )
        ],
      ),
    );
  }
}