import 'package:app_food/core/routing/routes_names.dart';
import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:app_food/features/auth/login/presentation/widgets/auth_action_text.dart';
import 'package:app_food/features/auth/login/presentation/widgets/auth_with_google_and_facebook.dart';
import 'package:app_food/features/auth/login/presentation/widgets/custom_or.dart';
import 'package:app_food/features/auth/login/presentation/widgets/login_button.dart';
import 'package:app_food/features/auth/login/presentation/widgets/text_field_login.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(top: 130, left: 15, right: 15),
          child: Column(
            children: [
              Text(" Welcome ", style: Styles.textStyle26_600),
              SizedBox(height: 82),
              TextFieldLogin(),
              SizedBox(height: 18),
              Align(
                alignment: Alignment.bottomRight,
                child: Text(
                  " Forgot password? ",
                  style: Styles.textStyle13_500,
                ),
              ),
              SizedBox(height: 80),
              LoginButton(),
              SizedBox(height: 50),
              CustomOr(),
              SizedBox(height: 40),

              AuthWithGoogleAndFacebook(),

              const SizedBox(height: 30),
           AuthActionText(firstText: "Dont’t have an account?  ", actionText: "Sign Up   ", onTap: (){ GoRouter.of(context).push(RoutesNames.signUp);})
            ],
          ),
        ),
      ),
    );
  }
}



