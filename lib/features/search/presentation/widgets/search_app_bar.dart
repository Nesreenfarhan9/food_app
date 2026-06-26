import 'package:app_food/core/theme/app_colors.dart';
import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SearchAppBar extends StatelessWidget {
  const SearchAppBar({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(onPressed: (){
          GoRouter.of(context).pop();
        }, icon: Icon(Icons.arrow_back_ios), color: AppColors.white),
        SizedBox(width: 3,),
        Text(title,style: Styles.textStyle24_500,),
         SizedBox(height: 25,),
         

      ],
    );
  }
}
