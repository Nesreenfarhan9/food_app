
import 'package:app_food/core/routing/routes_names.dart';
import 'package:app_food/core/theme/app_colors.dart';
import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SecondOnboardScreen extends StatelessWidget {
  const SecondOnboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:  Padding(
        padding: const EdgeInsets.only(top: 56, right: 9, left: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: (){
                 GoRouter.of(context).push(RoutesNames.login);
      
              },
              child: Align(
                alignment: AlignmentGeometry.topRight,
                child: Text("Skip", style: Styles.textStyle20_700),
              ),
            ),
            Image.asset("assets/images/onboarding_page.png", width: 335),
            SizedBox(height: 104),
            Text(
              textAlign: TextAlign.center,
              "Track your meals, monitor your progress, and achieve your health goals.Stay on top of your nutrition and fuel your body the right way! Let’s get started! 🥗💪",
              style: Styles.textStyle10_700,
            ),
            SizedBox(height: 120),
            Align(
              alignment: AlignmentGeometry.bottomRight,
              child: IconButton(
                onPressed: () {
                  GoRouter.of(context).push(RoutesNames.login);
                },
                icon: Icon(Icons.arrow_forward_ios, color: AppColors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
