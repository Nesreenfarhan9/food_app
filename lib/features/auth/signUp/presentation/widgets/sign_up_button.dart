import 'package:app_food/core/helpers/functions/custom_dialogs.dart';
import 'package:app_food/core/routing/routes_names.dart';
import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:app_food/core/widgets/custom_button.dart';
import 'package:app_food/features/auth/signUp/presentation/cubit/sign_up_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SignUpButton extends StatelessWidget {
  const SignUpButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SignUpCubit, SignUpState>(
      listener: (context, state) {
        if (state is SignUpLoadingState) CustomDialogs.showLoading(context);
        if (state is SignUpFailureState) {
          GoRouter.of(context).pop();
          CustomDialogs.showError(context, state.errorMessage);
        }
        if (state is SignUpSuccessState) {
          GoRouter.of(context).pop();
          CustomDialogs.showSuccess(context, "Sign Up Successfully");

          GoRouter.of(context).push(RoutesNames.home);
        }
      },
      builder: (context, state) {
        final SignUpCubit cubit = SignUpCubit.get(context);
        return CustomButton(
          isActive: cubit.isButtonActive,
          text: "Sign up",
          onPressed: () {
            cubit.validateToSignUp();
          },
          textStyle: Styles.textStyle18_500,
        );
      },
    );
  }
}
