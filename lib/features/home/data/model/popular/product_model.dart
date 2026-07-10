class ProductModel {
  final int id;
  final String name;
  final String description;
  final String image;
  final String category;
  final int price;
  final int totalCalories;
  final int protein;
  final int carb;
  final int fat;
  final int weight;

  ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.category,
    required this.price,
    required this.totalCalories,
    required this.protein,
    required this.carb,
    required this.fat,
    required this.weight,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json["id"],
      name: json["Name"],
      description: json["Description"],
      image: json["Image"],
      category: json["category"],
      price: json["Price"],
      totalCalories: json["Total Calories"],
      protein: json["Protien"],
      carb: json["Carb"],
      fat: json["Fat"],
      weight: json["Weight"],
    );
  }

  String get imageUrl {
    return image.replaceAll(
      "http://127.0.0.1:8000",
      "http://192.168.1.5:8000", // حطي IP جهازك هنا
    );
  }
}
