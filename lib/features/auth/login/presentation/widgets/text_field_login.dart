import 'package:app_food/core/helpers/utils/regex.dart';
import 'package:app_food/core/widgets/custom_text_field.dart';
import 'package:app_food/features/auth/login/presentation/cubit/login_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class TextFieldLogin extends StatefulWidget {
  TextFieldLogin({super.key});

  @override
  State<TextFieldLogin> createState() => _TextFieldLoginState();
}

class _TextFieldLoginState extends State<TextFieldLogin> {
  @override
  Widget build(BuildContext context) {
    final LoginCubit cubit = LoginCubit.get(context);
    return Form(
      key: cubit.formKey,
      child: Column(
        children: [
          CustomTextField(
            hintText: "Email/Ph number",
            controller: cubit.emailControlle,
            keyboardType: TextInputType.emailAddress,
            validator: (email) {
              if (email?.trim() == null || email!.trim().isEmpty) {
                return "email is required";
              }
              if (!Regex.isValidEmail(email)) {
                return "please enter avalid email";
              }
              return null;
            },
            obscureText: false,
            prefixIcon: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
              child: SvgPicture.asset("assets/icons/email.svg"),
            ),
            onChanged: (_) => cubit.syncButtonState(),
          ),
          SizedBox(height: 24),
          BlocBuilder<LoginCubit, LoginState>(
            
            builder: (context, state) {
              return CustomTextField(
                hintText: "password",
                controller: cubit.passwordControlle,
                obscureText: cubit.isPasswordHidden,
                prefixIcon: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
                  child: SvgPicture.asset("assets/icons/password.svg"),
                ),
                validator: (password) {
                  if (password?.trim() == null || password!.trim().isEmpty) {
                    return "password is required";
                  }
                  return null;
                },
                onChanged: (_) => cubit.syncButtonState(),
                suffixIcon: IconButton(
                  onPressed: () {
                    cubit.togglePasswordVisibility();
                  },
                  icon: Icon(
                    cubit.isPasswordHidden
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
