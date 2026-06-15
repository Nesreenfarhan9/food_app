import 'package:app_food/core/helpers/apis/api_error_handler.dart';
import 'package:app_food/core/helpers/apis/api_result.dart';
import 'package:app_food/core/helpers/apis/api_service.dart';
import 'package:app_food/core/helpers/functions/custom_logger.dart';
import 'package:app_food/features/auth/signUp/data/model/sign_up_request_body.dart';
import 'package:app_food/features/auth/signUp/data/model/sign_up_response.dart';
import 'package:app_food/features/auth/signUp/domain/sign_up_repo_interface.dart';

class ConcreteSignUpRepo implements SignUpRepoInterface {
  ConcreteSignUpRepo(this._apiService);
  final ApiService _apiService;

  @override
  Future<ApiResult<SignUpResponse>> signUp(SignUpRequestBody body) async {
    try {
      final response = await _apiService.signUp(body);
      return ApiResult.success(response);
    } catch (error) {
      CustomLogger.logger?.e(error);
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}
