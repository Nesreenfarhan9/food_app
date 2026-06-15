import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class SignUpHeader extends StatelessWidget {
  const SignUpHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
     alignment: AlignmentGeometry.topCenter,
      child: Text(
                    
       " Create a new account ", style: Styles.textStyle20_500),
    );
  }
}