import 'product_model.dart';

class ProductResponse {
  final String code;
  final String message;
  final List<ProductModel> data;

  ProductResponse({
    required this.code,
    required this.message,
    required this.data,
  });

  factory ProductResponse.fromJson(Map<String, dynamic> json) {
    return ProductResponse(
      code: json["code"].toString(),
      message: json["message"],
      data: (json["data"] as List)
          .map((e) => ProductModel.fromJson(e))
          .toList(),
    );
  }
  
}