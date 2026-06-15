import 'package:app_food/core/helpers/apis/api_result.dart';
import 'package:app_food/features/auth/login/data/model/login_request_body.dart';
import 'package:app_food/features/auth/login/data/model/login_response.dart';
import 'package:app_food/features/auth/login/domain/repo/login_repo_interface.dart';

class LoginUsecase {
  LoginUsecase(this._loginRepoInterface);
  final LoginRepoInterface _loginRepoInterface;
  Future <ApiResult<LoginResponse>>call(LoginRequestBody body)async{
    final response=await _loginRepoInterface.login(body);
    return response;
  }
}
