import 'package:app_food/core/helpers/apis/api_error_handler.dart';
import 'package:app_food/core/helpers/apis/api_result.dart';
import 'package:app_food/core/helpers/apis/api_service.dart';
import 'package:app_food/core/helpers/functions/custom_logger.dart';
import 'package:app_food/features/home/data/model/category/category_response.dart';
import 'package:app_food/features/home/domain/repo/category_repo_interface.dart';

class ConcreteCategoryRepo implements CategoryRepoInterface {
  ConcreteCategoryRepo(this._apiService);
  final ApiService _apiService;
  @override
  Future<ApiResult<CategoryResponse>> getCategory() async {
    try {
      final response = await _apiService.getCategory();
       return ApiResult.success(response);
    } catch (error) {
       CustomLogger.logger?.e(error);
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}
