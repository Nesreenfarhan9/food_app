import 'package:app_food/core/theme/app_colors.dart';
import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class SuccessOrderScreen extends StatelessWidget {
  const SuccessOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal:30),
        child: Center(
          child: Column(
               mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset("assets/images/success.png",width: 182,height: 185,),
              SizedBox(height: 32,),
              Text("Done",style: Styles.textStyle18_500,),
              SizedBox(height: 16,),
                Text(
                   textAlign: TextAlign.center,
                  "your Order successfully booked",style: Styles.textStyle18_500.copyWith(color: AppColors.grey3),),
          
          ],),
        ),
      ),
    );
  }
}