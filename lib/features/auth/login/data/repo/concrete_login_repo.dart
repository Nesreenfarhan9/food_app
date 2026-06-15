import 'package:app_food/core/helpers/apis/api_error_handler.dart';
import 'package:app_food/core/helpers/apis/api_result.dart';
import 'package:app_food/core/helpers/apis/api_service.dart';
import 'package:app_food/core/helpers/functions/custom_logger.dart';
import 'package:app_food/features/auth/login/data/model/login_request_body.dart';
import 'package:app_food/features/auth/login/data/model/login_response.dart';
import 'package:app_food/features/auth/login/domain/repo/login_repo_interface.dart';

class ConcreteLoginRepo implements LoginRepoInterface {
  ConcreteLoginRepo(this._apiService);
  final ApiService _apiService;
  @override
  Future<ApiResult<LoginResponse>> login(LoginRequestBody body) async {
    try {
      final response = await _apiService.login(body);
      return ApiResult.success(response);
    } catch (error) {
      CustomLogger.logger?.e(error);
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}
