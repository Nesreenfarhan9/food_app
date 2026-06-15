import 'package:app_food/features/onboarding/presentation/widgets/onboarding_screen_body.dart';
import 'package:flutter/material.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:OnboardingScreenBody() ,
    );
  }
}