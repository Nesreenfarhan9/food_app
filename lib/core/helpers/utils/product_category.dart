class ProductCategory {
  static String toApi(String category) {
    switch (category) {
      case "Break Fast":
        return "break fast";

      case "Lunch":
        return "Lunch";

      case "Dinner":
        return "dinner";

      case "Healthy":
        return "Healthy";

      default:
        return category;
    }
  }
}