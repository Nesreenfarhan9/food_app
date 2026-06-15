import 'package:app_food/core/helpers/utils/regex.dart';
import 'package:app_food/core/widgets/custom_text_field.dart';
import 'package:app_food/features/auth/signUp/presentation/cubit/sign_up_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class TextFieldSignUp extends StatefulWidget {
  const TextFieldSignUp({super.key});

  @override
  State<TextFieldSignUp> createState() => _TextFieldSignUpState();
}

class _TextFieldSignUpState extends State<TextFieldSignUp> {
  @override
  Widget build(BuildContext context) {
    final SignUpCubit cubit = SignUpCubit.get(context);
    return Form(
      key: cubit.formKey,
      child: Column(
        children: [
          CustomTextField(
            hintText: "Full Name",
            controller: cubit.nameControlle,
            validator: (name) {
              if (name?.trim() == null || name!.trim().isEmpty) {
                return "name is required";
              }
              if (!Regex.isValidName(name)) {
                return "Enter a valid name";
              }
              return null;
            },
            obscureText: false,
            onChanged: (_) => cubit.syncButtonState(),
            prefixIcon: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
              child: SvgPicture.asset("assets/icons/edit-name.svg"),
            ),
          ),
          SizedBox(height: 24),
          CustomTextField(
            hintText: "Email",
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
            onChanged: (_) => cubit.syncButtonState(),
            obscureText: false,
            prefixIcon: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
              child: Icon(Icons.email_outlined),
            ),
          ),
          SizedBox(height: 24),
          CustomTextField(
            hintText: "Ph number",
            controller: cubit.phoneControlle,

            keyboardType: TextInputType.numberWithOptions(),
            validator: (phone) {
              if (phone == null || phone.trim().isEmpty) {
                return "phone number is required";
              }
              if (!Regex.isValidPhone(phone)) {
                return "Enter a valid phone number";
              }

              return null;
            },
            obscureText: false,
            onChanged: (_) => cubit.syncButtonState(),
            prefixIcon: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
              child: SvgPicture.asset(
                "assets/icons/phone.svg",
                width: 24,
                height: 24,
              ),
            ),
          ),
          SizedBox(height: 24),

          BlocBuilder<SignUpCubit, SignUpState>(
            builder: (context, state) {
              return CustomTextField(
                hintText: "password",
                controller: cubit.passwordControlle,
                obscureText: cubit.isPasswordHidden,
                keyboardType: TextInputType.visiblePassword,
                prefixIcon: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 15,
                  ),
                  child: Icon(Icons.lock),
                ),
                validator: (password) {
                  if (password?.trim() == null || password!.trim().isEmpty) {
                    return "password is required";
                  }
                  if (!Regex.isValidPassword(password)) {
                    return "Password must contain upper, lower, number and special character";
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
