import 'package:app_food/core/helpers/apis/api_error_handler.dart';
import 'package:app_food/core/helpers/apis/api_result.dart';
import 'package:app_food/core/helpers/apis/api_service.dart';
import 'package:app_food/core/helpers/functions/custom_logger.dart';
import 'package:app_food/core/helpers/utils/product_category.dart';
import 'package:app_food/features/home/data/model/popular/product_response.dart';
import 'package:app_food/features/home/domain/repo/product_category_repo_interface.dart';

class ConcreteProductCategoryRepo implements ProductCategoryRepoInterface {
  ConcreteProductCategoryRepo(this._apiService);
  final ApiService _apiService;
  @override
  Future<ApiResult<ProductResponse>> getProduct(String category) async {
    try {
   
      final response = await _apiService.getProducts(
        ProductCategory.toApi(category),
      );

      return ApiResult.success(response);
    } catch (e) {
      CustomLogger.logger?.e(e);
      return ApiResult.failure(ErrorHandler.handle(e));
      
    }
  }

  @override

  Future<ApiResult<ProductResponse>> getHomeProducts(String category) async {
    try {
      final apiCategory = ProductCategory.toApi(category);
    

      final response = await _apiService.getHomeProducts(apiCategory);

      return ApiResult.success(response);
    } catch (e) {
      CustomLogger.logger?.e(e);
      return ApiResult.failure(ErrorHandler.handle(e));
    }
  }
}
