import 'package:app_food/core/helpers/apis/api_constants.dart';
import 'package:app_food/features/auth/login/data/model/login_request_body.dart';
import 'package:app_food/features/auth/login/data/model/login_response.dart';
import 'package:app_food/features/auth/signUp/data/model/sign_up_request_body.dart';
import 'package:app_food/features/auth/signUp/data/model/sign_up_response.dart';
import 'package:app_food/features/home/data/model/category/category_response.dart';
import 'package:app_food/features/home/data/model/popular/product_response.dart';
import 'package:app_food/features/reservation/data/model/table_reserve_latest_response.dart';
import 'package:app_food/features/reservation/data/model/table_reserve_request_body.dart';
import 'package:app_food/features/reservation/data/model/tables_response_model.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'api_service.g.dart';

@RestApi(baseUrl: ApiConstants.baseUrl)
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl, ParseErrorLogger? errorLogger}) =
      _ApiService;

  // Login
  @POST(ApiConstants.login)
  Future<LoginResponse> login(@Body() LoginRequestBody body);

  // SignUp
  @POST(ApiConstants.signUp)
  Future<SignUpResponse> signUp(@Body() SignUpRequestBody body);

  // Category
  @GET(ApiConstants.category)
  Future<CategoryResponse> getCategory();

  // All Products
  @GET(ApiConstants.products)
  Future<ProductResponse> getProducts(@Path("category") String category);

  // Home Products
  @GET(ApiConstants.homeProducts)
  Future<ProductResponse> getHomeProducts(@Path("category") String category);

  // Get Tables
  @GET(ApiConstants.tables)
  Future<TablesResponseModel> getTables();

  // Table Reserve
  @POST(ApiConstants.tableReserve)
  Future<void> tableReserve(@Body() TableReserveRequestBody body);

  @GET(ApiConstants.tableReserveLatest)
  Future<TableReserveLatestResponse> getTableReserveLatest();
}
