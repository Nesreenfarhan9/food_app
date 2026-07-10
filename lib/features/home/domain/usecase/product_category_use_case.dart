import 'package:app_food/core/helpers/apis/api_result.dart';
import 'package:app_food/features/home/data/model/popular/product_response.dart';
import 'package:app_food/features/home/domain/repo/product_category_repo_interface.dart';

class ProductCategoryUseCase {
  ProductCategoryUseCase(this._productCategoryRepoInterface);
  final ProductCategoryRepoInterface _productCategoryRepoInterface;
  Future<ApiResult<ProductResponse>> getProduce(String category) async {
    final response = await _productCategoryRepoInterface.getProduct(category);
    return response;
  }
   Future<ApiResult<ProductResponse>> getHomeProducts(String category) async {
    final response = await _productCategoryRepoInterface.getHomeProducts(category);
    return response;
  }
}
