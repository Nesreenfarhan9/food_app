import 'package:app_food/core/theme/app_colors.dart';
import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:app_food/features/cart/presentation/widgets/quantity_selector.dart';
import 'package:app_food/features/home/data/model/popular/product_model.dart';

import 'package:flutter/material.dart';

class ProductDetails extends StatelessWidget {
  ProductDetails({
   
   required this.product});

  
final ProductModel product;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(product.name, style: Styles.textStyle26_700),
          Row(
            children: [
              ...List.generate(
                5,
                (index) => Icon(Icons.star, color: Colors.amber, size: 25),
              ),
              SizedBox(width: 10),
              Text("(4.5)", style: Styles.textStyle12_600),
              Spacer(),
              QuantitySelector(),
            ],
          ),
          SizedBox(height: 16),

          Text( product.description, style: Styles.textStyle15_500),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ProductInfo(title: "Carbo", value: product.carb.toString()),
              ProductInfo(title: "cal", value:  product.totalCalories.toString()),
              ProductInfo(title: "Fat", value: product.fat.toString(),),
              ProductInfo(title: "Protein", value: product.protein.toString(),),
            ],
          ),
        ],
      ),
    );
  }
}

class ProductInfo extends StatelessWidget {
  const ProductInfo({super.key, required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 65,
      height: 95,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Container(
            width: 100,
            height: 90,
            decoration: BoxDecoration(
              color: Colors.black87,
              borderRadius: BorderRadius.circular(25),
            ),
            alignment: Alignment.bottomCenter,
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              title,
              style: Styles.textStyle15_600.copyWith(color: AppColors.white),
            ),
          ),

          Positioned(
            top: 5,
            child: Container(
              width: 45,
              height: 45,
              decoration: const BoxDecoration(
                color: AppColors.grey,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                value,
                style: Styles.textStyle15_500.copyWith(color: AppColors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
