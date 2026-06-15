import 'package:app_food/core/helpers/apis/api_result.dart';
import 'package:app_food/features/auth/login/data/model/login_request_body.dart';
import 'package:app_food/features/auth/login/domain/usecase/login_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._loginUsecase) : super(LoginInitial());
  final LoginUsecase _loginUsecase;
  
  static LoginCubit get(BuildContext context) =>BlocProvider.of<LoginCubit>(context);
  final TextEditingController emailControlle = TextEditingController();
  final TextEditingController passwordControlle = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool isPasswordHidden = true;
  void validateToLogin() {
    if (formKey.currentState!.validate()) {
      final LoginRequestBody body = LoginRequestBody(
        email: emailControlle.text.trim(),
        password: passwordControlle.text.trim(),
      );
      login(body);
    }
  }

  bool isButtonActive = false;
  void syncButtonState() {
    final bool hasEmail = emailControlle.text.trim().isNotEmpty;
    final bool hasPassword = passwordControlle.text.trim().isNotEmpty;
    final shouldBeActive = hasEmail && hasPassword;
    if (isButtonActive == shouldBeActive) return;
    isButtonActive = shouldBeActive;
    emit(LoginInitial());
  }

  void togglePasswordVisibility() {
    isPasswordHidden = !isPasswordHidden;
    emit(LoginInitial());
  }

  Future<void> login(LoginRequestBody body) async {
    emit(LoginLoadingState());
    final response = await _loginUsecase.call(body);
    response.when(
      success: (lResponse) {
        emit(LoginSuccessState());
      },
      failure: (f) {
        emit(LoginFailureState(f.apiErrorModel.message));
      },
    );
  }
}
