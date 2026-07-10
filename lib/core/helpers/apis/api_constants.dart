class ApiConstants {
  static const String baseUrl = "https://crave-back.onrender.com/api/";
  static const String signUp = "register";
  static const String login = "login";
  static const String category = "categories";
  static const String products = "products/{category}";
  static const String homeProducts = "products_3/{category}";
 static const String tables = "tables";
  static const String tableReserve = "table_reserve";
  static const String tableReserveLatest = "table_reserve/latest";

}

class ApiErrors {
  static const String badRequestError = "badRequestError";
  static const String noContent = "noContent";
  static const String forbiddenError = "forbiddenError";
  static const String unauthorizedError = "unauthorizedError";
  static const String notFoundError = "notFoundError";
  static const String conflictError = "conflictError";
  static const String internalServerError = "internalServerError";
  static const String unknownError = "unknownError";
  static const String cacheError = "cacheError";
  static const String loadingMessage = "loading_message";
  static const String retryAgainMessage = "retry_again_message";
  static const String ok = "Ok";
}
