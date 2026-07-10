import 'category_model.dart';

class CategoryResponse {
  final int code;
  final String message;
  final List<CategoryModel> data;

  CategoryResponse({
    required this.code,
    required this.message,
    required this.data,
  });

  factory CategoryResponse.fromJson(Map<String, dynamic> json) {
    return CategoryResponse(
      code: json["code"],
      message: json["message"],
      data: (json["data"] as List)
          .map((e) => CategoryModel.fromJson(e))
          .toList(),
    );
  }
}