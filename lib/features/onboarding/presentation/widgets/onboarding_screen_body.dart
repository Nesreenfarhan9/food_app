
import 'package:app_food/core/routing/routes_names.dart';
import 'package:app_food/core/theme/app_colors.dart';
import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OnboardingScreenBody extends StatelessWidget {
  const OnboardingScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 56, right: 9, left: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          InkWell(
            onTap: (){
               GoRouter.of(context).go(RoutesNames.secondOnboarding);

            },
            child: Align(
              alignment: AlignmentGeometry.topRight,
              child: Text("Skip", style: Styles.textStyle20_700),
            ),
          ),
          Image.asset("assets/images/onboarding_page1.png", width: 335),
          SizedBox(height: 104),
          Text(
            textAlign: TextAlign.center,
            "Reserve your spot at your favorite restaurants in just a few taps.Skip the wait and savor every moment,your table is ready when you are! Let’s reserve your perfect dining experience! 🍽️✨",
            style: Styles.textStyle10_700,
          ),
          Spacer(),
          Align(
            alignment: AlignmentGeometry.bottomRight,
            child: IconButton(
              onPressed: () {
                GoRouter.of(context).push(RoutesNames.secondOnboarding);
              },
              icon: Icon(Icons.arrow_forward_ios, color: AppColors.white),
            ),
          ),
        ],
      ),
    );
  }
}
