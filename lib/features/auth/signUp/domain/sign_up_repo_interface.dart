import 'package:app_food/core/helpers/apis/api_result.dart';
import 'package:app_food/features/auth/signUp/data/model/sign_up_request_body.dart';
import 'package:app_food/features/auth/signUp/data/model/sign_up_response.dart';

 abstract class SignUpRepoInterface {
  Future<ApiResult< SignUpResponse>>signUp(SignUpRequestBody body);
}
