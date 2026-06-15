import 'package:app_food/core/helpers/apis/api_result.dart';
import 'package:app_food/features/auth/login/data/model/login_request_body.dart';
import 'package:app_food/features/auth/login/data/model/login_response.dart';

  abstract class LoginRepoInterface {
  Future<ApiResult<LoginResponse>> login(LoginRequestBody body);
}
