import 'package:dio/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
import 'package:service_app/domain/model/auth/login_response.dart';
import 'package:service_app/domain/model/auth/user_response.dart';
import 'package:service_app/domain/model/base_response.dart';
import 'package:service_app/domain/model/booking/booking.dart';
import 'package:service_app/domain/model/booking/booking_req.dart';
import 'package:service_app/domain/model/bookmark/bookmark_response.dart';
import 'package:service_app/domain/model/category/service_category.dart';
import 'package:service_app/domain/model/category/sub_category.dart';
import 'package:service_app/domain/model/other/promotion.dart';
import 'package:service_app/domain/model/other/statistics.dart';
import 'package:service_app/domain/model/pagination_response.dart';
import 'package:service_app/domain/model/service/service_response.dart';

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

  @GET("categories")
  Future<BaseResponse<PaginationResponse<List<ServiceCategory>>>> getCategory();

  @GET("sub-categories")
  Future<BaseResponse<PaginationResponse<List<SubCategory>>>> getSubCategory(
    @Queries() Map<String, dynamic> map,
  );

  @GET("services")
  Future<BaseResponse<PaginationResponse<List<ServiceResponse>>>> getService(
    @Queries() Map<String, dynamic> map,
  );

  @GET("bookings")
  Future<BaseResponse<PaginationResponse<List<Booking>>>> getBookingList();

  @POST("bookings")
  Future<BaseResponse<Booking>> submitBooking(@Body() BookingReq req);

  @GET("bookings/{id}/cancel")
  Future<BaseResponse<Booking>> cancelBooking(@Path() int id);

  @GET("bookings/statistics")
  Future<BaseResponse<Statistics>> statistics();

  @GET("promotions")
  Future<BaseResponse<Promotion>> promotions();

  @POST("bookings/{id}/rate")
  Future<BaseResponse<dynamic>> rate(
    @Path() int id,
    @Body() Map<String, dynamic> map,
  );

  @GET("about-us")
  Future<BaseResponse<String>> getAboutUs();

  @GET("contact-us")
  Future<BaseResponse<String>> getContactUs();

  @GET("privacy")
  Future<BaseResponse<String>> getPrivacy();

  @GET("bookmarks")
  Future<BaseResponse<List<BookmarkResponse<ServiceResponse>>>>
  getServiceBookmarks(@Queries() Map<String, dynamic> map);

  @GET("bookmarks")
  Future<BaseResponse<List<BookmarkResponse<SubCategory>>>>
  getSubCategoryBookmarks(@Queries() Map<String, dynamic> map);

  @POST("bookmarks")
  Future<BaseResponse<dynamic>> addBookmark(@Body() Map<String, dynamic> map);

  @DELETE("bookmarks/{id}")
  Future<BaseResponse<dynamic>> deleteBookmark(@Path() int id);
}
