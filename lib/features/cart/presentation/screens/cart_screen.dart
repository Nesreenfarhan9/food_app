import 'package:app_food/features/cart/presentation/widgets/Discount_code_textfield.dart';
import 'package:app_food/features/cart/presentation/widgets/cart_header.dart';
import 'package:app_food/features/cart/presentation/widgets/cart_list.dart';
import 'package:app_food/features/cart/presentation/widgets/order_button.dart';
import 'package:app_food/features/cart/presentation/widgets/total_price_card.dart';
import 'package:flutter/material.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: OrderButton(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(top: 20,left: 20,right: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
              CartHeader(),
               SizedBox(height: 30,),
              CartList(),
              SizedBox(height: 30,),
              DiscountCodeTextfield(),
               SizedBox(height: 30,),
               TotalPriceCard()
              
            
            
            ],),
          ),
        ),
      ),
    );
  }
}
