import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AuthWithGoogleAndFacebook extends StatelessWidget {
  const AuthWithGoogleAndFacebook({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset("assets/icons/logos_google.svg",width: 20,height: 20,),
              const SizedBox(width: 8),
              Text("Login With Google", style: Styles.textStyle12_600),
            ],
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
             SvgPicture.asset("assets/icons/logos_facebook.svg",width: 20,height: 20,),
              const SizedBox(width: 8),
              Text("Login With Facebook", style: Styles.textStyle12_600),
            ],
          ),
        ),
      ],
    );
  }
}



