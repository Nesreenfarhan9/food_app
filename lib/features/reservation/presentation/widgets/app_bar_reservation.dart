import 'package:app_food/core/theme/app_colors.dart';
import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class AppBarReservation extends StatelessWidget {
  const AppBarReservation({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back_ios,color: AppColors.white,)),

      Text(
        textAlign: TextAlign.center,
        "confirm reservation",style: Styles.textStyle26_500,)
    ],);
  }
}