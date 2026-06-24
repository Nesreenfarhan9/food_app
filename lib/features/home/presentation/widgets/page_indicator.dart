import 'package:app_food/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class PageIndicator extends StatelessWidget {
  const PageIndicator({
    super.key,
    required this.controller,
    required this.count,
  });

  final PageController controller;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SmoothPageIndicator(
        controller: controller,
        count: count,
        effect: WormEffect(
          dotWidth: 10,
          dotHeight: 10,
          spacing: 8,
          activeDotColor: AppColors.white,
          dotColor: Colors.grey.shade400,
        ),
      ),
    );
  }
}