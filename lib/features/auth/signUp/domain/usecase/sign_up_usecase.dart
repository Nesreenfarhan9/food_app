import 'package:app_food/core/helpers/apis/api_result.dart';
import 'package:app_food/features/auth/signUp/data/model/sign_up_request_body.dart';
import 'package:app_food/features/auth/signUp/data/model/sign_up_response.dart';
import 'package:app_food/features/auth/signUp/domain/sign_up_repo_interface.dart';

class SignUpUsecase {
  SignUpUsecase(this.signUpRepoInterface);
  final SignUpRepoInterface signUpRepoInterface;
  Future<ApiResult<SignUpResponse>> call(SignUpRequestBody body) async {
    final response = await signUpRepoInterface.signUp(body);
    return response;
  }
}
