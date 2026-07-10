class CategoryModel {
  final String category;

  CategoryModel({
    required this.category,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      category: json["category"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "category": category,
    };
  }
}