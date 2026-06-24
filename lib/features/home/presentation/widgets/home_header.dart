import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(
          "assets/images/image_profile.png",
          width: 45,
          height: 45,
        ),

        const SizedBox(width: 12),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              
              Text(
                "Palazhi, Calicut",
                style: Styles.textStyle15_500,
              ),
            ],
          ),
        ),

        SvgPicture.asset(
          "assets/icons/notification.svg",
          width: 24,
          height: 24,
        ),
      ],
    );
  }
}