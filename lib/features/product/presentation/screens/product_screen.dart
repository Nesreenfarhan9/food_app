import 'package:app_food/features/home/data/model/popular/product_model.dart';
import 'package:app_food/features/product/presentation/widgets/go_to_cart_button_product.dart';
import 'package:app_food/features/product/presentation/widgets/product_app_bar.dart';
import 'package:app_food/features/product/presentation/widgets/product_details.dart';

import 'package:flutter/material.dart';

class ProductScreen extends StatelessWidget {
  const ProductScreen({required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar:  GoToCartButtonProduct(product: product,),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Column(
              children: [
                ProductAppBar(product: product,),
                SizedBox(height: 20),
                ProductDetails(product: product),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
