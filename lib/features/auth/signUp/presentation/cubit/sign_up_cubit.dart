import 'package:app_food/core/helpers/apis/api_result.dart';
import 'package:app_food/features/auth/signUp/data/model/sign_up_request_body.dart';
import 'package:app_food/features/auth/signUp/domain/usecase/sign_up_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit(this.signUpUsecase) : super(SignUpInitial());
  final SignUpUsecase signUpUsecase;

  final TextEditingController emailControlle = TextEditingController();
  final TextEditingController passwordControlle = TextEditingController();
  final TextEditingController nameControlle = TextEditingController();
  final TextEditingController phoneControlle = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool isPasswordHidden = true;
  void togglePasswordVisibility() {
    isPasswordHidden = !isPasswordHidden;
    emit(SignUpInitial());
  }

  static SignUpCubit get(BuildContext context) => BlocProvider.of<SignUpCubit>(context);
  bool isButtonActive = false;
  void syncButtonState() {
    final bool hasEmail = emailControlle.text.trim().isNotEmpty;
    final bool hasPassword = passwordControlle.text.trim().isNotEmpty;
    final shouldBeActive = hasEmail && hasPassword;
    if (isButtonActive == shouldBeActive) return;
    isButtonActive = shouldBeActive;
    emit(SignUpInitial());
  }

  void validateToSignUp() {
    if (formKey.currentState!.validate()) {
      final SignUpRequestBody body = SignUpRequestBody(
        name: nameControlle.text.trim(),
        email: emailControlle.text.trim(),
        phone: phoneControlle.text.trim(),
        password: passwordControlle.text.trim(),
      );
      signUp(body);
    }
  }

  Future<void> signUp(SignUpRequestBody body) async {
    emit(SignUpLoadingState());
    final response = await signUpUsecase.call(body);
    response.when(
      success: (lResponse) {
        return emit(SignUpSuccessState());
      },
      failure: (f) {
        emit(SignUpFailureState(errorMessage: f.apiErrorModel.message));
      },
    );
  }
}
