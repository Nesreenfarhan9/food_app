import 'package:app_food/product/presentation/widgets/go_to_cart_button_product.dart';
import 'package:app_food/product/presentation/widgets/product_app_bar.dart';
import 'package:app_food/product/presentation/widgets/product_details.dart';
import 'package:flutter/material.dart';

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const GoToCartButtonProduct(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 1),
          child: Column(children: [
            ProductAppBar(),
            SizedBox(height: 20,),
            ProductDetails(
               name: "Plain Dosa",
                price: "100", 
                kcal: "200",
                 fat: "200",
                  des: " Meal Content A 200g grilled chicken breast marinated with herbs, garlic, olive oil, and lemon juice, served with buttered basmati rice or garlic mashed potatoes, steamed broccoli, carrots, and green beans",
                   carbao: "200",
                    protein: "200",
                     rate: "4.6")

            ]),
        ),
      ),
    );
  }
}
