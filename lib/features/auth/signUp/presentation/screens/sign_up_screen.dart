import 'package:app_food/core/routing/routes_names.dart';
import 'package:app_food/features/auth/login/presentation/widgets/auth_action_text.dart';
import 'package:app_food/features/auth/login/presentation/widgets/auth_with_google_and_facebook.dart';
import 'package:app_food/features/auth/login/presentation/widgets/custom_or.dart';
import 'package:app_food/features/auth/signUp/presentation/widgets/sign_up_button.dart';
import 'package:app_food/features/auth/signUp/presentation/widgets/sign_up_header.dart';
import 'package:app_food/features/auth/signUp/presentation/widgets/text_field_sign_up.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(top: 70, left: 12, right: 12),
          child: Column(
            children: [
              SignUpHeader(),
              SizedBox(height: 50),
              TextFieldSignUp(),
              SizedBox(height: 64),
              SignUpButton(),
              SizedBox(height: 30),
              CustomOr(),
              SizedBox(height: 20),
        
              AuthWithGoogleAndFacebook(),
                SizedBox(height: 42),
              AuthActionText(
                firstText: "Already have an account? ",
                actionText: "Login",
                onTap: () {
                  GoRouter.of(context).push(RoutesNames.login);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
