import 'package:app_food/core/helpers/functions/custom_dialogs.dart';
import 'package:app_food/core/routing/routes_names.dart';
import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:app_food/core/widgets/custom_button.dart';
import 'package:app_food/features/auth/login/presentation/cubit/login_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class LoginButton extends StatelessWidget {
  const LoginButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginLoadingState) CustomDialogs.showLoading(context);
        if (state is LoginFailureState) {
          GoRouter.of(context).pop();
          CustomDialogs.showError(context, state.errorMessage);
        }
        if (state is LoginSuccessState) {
          GoRouter.of(context).pop();
          CustomDialogs.showSuccess(context, "Login Successfully");

          GoRouter.of(context).push(RoutesNames.home);
        }
      },
      builder: (context, state) {
        final LoginCubit cubit = LoginCubit.get(context);
        return CustomButton(
          isActive: cubit.isButtonActive,
          text: "LOGIN",
          onPressed: () => cubit.validateToLogin(),
          textStyle: Styles.textStyle18_500,
        );
      },
    );
  }
}
