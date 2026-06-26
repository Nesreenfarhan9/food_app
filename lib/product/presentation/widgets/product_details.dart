import 'package:app_food/core/theme/app_colors.dart';
import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:app_food/product/presentation/widgets/quantity_selector.dart';
import 'package:flutter/material.dart';

class ProductDetails extends StatelessWidget {
  ProductDetails({
    super.key,

    required this.name,
    required this.price,
    required this.kcal,
    required this.fat,
    required this.des,
    required this.carbao,
    required this.protein,
    required this.rate,
  });

  final String name;
  final String price;
  final String kcal;
  final String fat;
  final String carbao;
  final String protein;
  final String des;
  final String rate;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(name, style: Styles.textStyle26_700),
          Row(
            children: [
              ...List.generate(
                5,
                (index) => Icon(Icons.star, color: Colors.amber, size: 25),
              ),
              SizedBox(width: 10),
              Text(rate, style: Styles.textStyle12_600),
              Spacer(),
              QuantitySelector(),
            ],
          ),
          SizedBox(height: 16),

          Text(des, style: Styles.textStyle15_500),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ProductInfo(title: "Carbo", value: kcal),
              ProductInfo(title: "gms", value: carbao),
              ProductInfo(title: "Fat", value: fat),
              ProductInfo(title: "Protein", value: protein),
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
