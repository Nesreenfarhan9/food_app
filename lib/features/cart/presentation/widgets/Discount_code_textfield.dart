import 'package:app_food/core/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';

class DiscountCodeTextfield extends StatelessWidget {
   DiscountCodeTextfield({super.key});
  final TextEditingController discountController=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      hintText: "Discount code",
       controller: discountController,
        obscureText: false,
        prefixIcon:Padding(
          padding: const EdgeInsets.all(15.0),
          child: Image.asset("assets/images/image.png"),
        ) ,
       
        );
  }
}