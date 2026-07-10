import 'package:app_food/core/helpers/apis/api_result.dart';
import 'package:app_food/features/home/data/model/category/category_response.dart';

 abstract class CategoryRepoInterface {
  Future<ApiResult<CategoryResponse>>getCategory();
}