import 'package:app_food/core/helpers/apis/api_result.dart';
import 'package:app_food/features/home/data/model/popular/product_response.dart';

abstract class ProductCategoryRepoInterface {
  Future<ApiResult<ProductResponse>> getProduct(String category);
  Future<ApiResult<ProductResponse>> getHomeProducts(String category);
}
