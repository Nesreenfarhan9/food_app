import 'package:app_food/core/helpers/apis/api_result.dart';
import 'package:app_food/features/home/data/model/category/category_response.dart';
import 'package:app_food/features/home/domain/repo/category_repo_interface.dart';

class CategoryUseCase {
  CategoryUseCase(this.categoryRepoInterface);
  final CategoryRepoInterface categoryRepoInterface;
  Future<ApiResult<CategoryResponse>> call() async {
    final response = await categoryRepoInterface.getCategory();
    return response;
  }
}
