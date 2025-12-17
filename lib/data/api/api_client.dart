import 'package:dio/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
import 'package:service_app/domain/model/auth/login_response.dart';
import 'package:service_app/domain/model/auth/user_response.dart';
import 'package:service_app/domain/model/base_response.dart';

part 'api_client.g.dart';

@RestApi()
abstract class ApiClient {
  factory ApiClient(Dio dio, {String baseUrl}) = _ApiClient;

  @POST("login")
  Future<BaseResponse<dynamic>> login(@Body() Map<String, dynamic> map);

  @POST("verify-2fa")
  Future<BaseResponse<LoginResponse>> otpVerify(
    @Body() Map<String, dynamic> map,
  );

  @POST("signup")
  Future<BaseResponse<LoginResponse>> signup(@Body() Map<String, dynamic> map);

  @POST("auth/google/signin")
  Future<BaseResponse<dynamic>> googleSignIn(@Body() Map<String, dynamic> map);

  @GET("profile")
  Future<BaseResponse<UserResponse>> getProfile();

  @GET("about-us")
  Future<BaseResponse<String>> getAboutUs();

  @GET("contact-us")
  Future<BaseResponse<String>> getContactUs();

  @GET("privacy")
  Future<BaseResponse<String>> getPrivacy();
}
