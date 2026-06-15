import 'package:app_food/core/helpers/apis/api_constants.dart';
import 'package:app_food/features/auth/login/data/model/login_request_body.dart';
import 'package:app_food/features/auth/login/data/model/login_response.dart';
import 'package:app_food/features/auth/signUp/data/model/sign_up_request_body.dart';
import 'package:app_food/features/auth/signUp/data/model/sign_up_response.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
part 'api_service.g.dart';

@RestApi(baseUrl: ApiConstants.baseUrl)
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl, ParseErrorLogger? errorLogger}) =
      _ApiService;
      //login
  @POST(ApiConstants.login)
  Future<LoginResponse> login(@Body() LoginRequestBody body);
     //SignUp
  @POST(ApiConstants.signUp)
  Future<SignUpResponse>signUp(@Body() SignUpRequestBody body);
}
