import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class AuthActionText extends StatelessWidget {
  const AuthActionText({
    super.key,
    required this.firstText,
    required this.actionText,
    required this.onTap,
  });

  final String firstText;
  final String actionText;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: firstText,
              style: Styles.textStyle13_400,
            ),
            TextSpan(
              text: actionText,
              style: Styles.textStyle13_400Orange,
            ),
          ],
        ),
      ),
    );
  }
}