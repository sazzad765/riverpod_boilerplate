import 'dart:io';

import 'package:dio/dio.dart';
import 'package:service_app/domain/model/base_response.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'api_client.g.dart';

@RestApi()
abstract class RestClient {
  factory RestClient(Dio dio, {String baseUrl}) = _RestClient;

  // @POST("login")
  // Future<BaseResponse<Login>> login(@Body() Map<String, dynamic> map);
  //
  // @POST("register/step/1")
  // Future<BaseResponse<dynamic>> registration(@Body() RegistrationRequest req);
  //
  // @POST("register/step/2")
  // Future<BaseResponse<dynamic>> registrationOtp(
  //     @Body() Map<String, dynamic> map);
  //
  // @POST("register/step/3")
  // Future<BaseResponse<Login>> registrationName(
  //     @Body() Map<String, dynamic> map);
  //
  // @GET("panel/profile-setting")
  // Future<BaseResponse<ProfileResponse>> getProfile();
  //
  // @PUT("panel/profile-setting")
  // Future<BaseResponse<dynamic>> updateProfile(@Body() Map<String, dynamic> map);
  //
  // @GET("categories")
  // Future<BaseResponse<CategoriesResponse>> getCategories();
  //
  // @GET("courses")
  // Future<BaseResponse<List<CourseResponse>>> getCourses(
  //     @Queries() Map<String, dynamic> map);
  //
  // @GET("search")
  // Future<BaseResponse<dynamic>> searchCourses(
  //     @Queries() Map<String, dynamic> map);
  //
  // @GET("featured-courses")
  // Future<BaseResponse<List<CourseResponse>>> getFeaturedCourses();
  //
  // @GET("categories/{id}/webinars")
  // Future<BaseResponse<CoursesResponse>> getCoursesByCategory(@Path() int id);
  //
  // @GET("courses/{id}")
  // Future<BaseResponse<CourseDetailsResponse>> getCourseDetails(@Path() int id);
  //
  // @GET("courses/{id}/content")
  // Future<BaseResponse<CourseResponse>> getCourseContent(@Path() int id);
  //
  // @POST("panel/webinars/{id}/free")
  // Future<BaseResponse<dynamic>> enrollFreeCourse(@Path() int id);
  //
  // @GET("panel/webinars/purchases")
  // Future<BaseResponse<PurchasesResponse>> getPurchasesCourse();
  //
  // @GET("panel/quizzes/{id}/start")
  // Future<BaseResponse<QuizQuestionsResponse>> startQuiz(@Path() int id);
  //
  // @GET("panel/quizzes/{id}/start")
  // Future<BaseResponse<WrittenQuestionsResponse>> startWritten(@Path() int id);
  //
  // @POST("panel/quizzes/{id}/store-result")
  // Future<BaseResponse<dynamic>> submitQuiz(
  //   @Path('id') int id,
  //   @Body() Map<String, dynamic> map,
  // );
  //
  // @GET("panel/quizzes/results/my-results")
  // Future<BaseResponse<MyResultResponse>> myResults();
  //
  // @GET("panel/notifications")
  // Future<BaseResponse<dynamic>> getNotification();
  //
  // @POST("panel/notifications/{id}/seen")
  // Future<BaseResponse<dynamic>> readNotification(@Path('id') int id);
  //
  // @POST("panel/reviews")
  // Future<BaseResponse<List<ReviewResponse>>> submitReview(
  //   @Body() ReviewRequest req,
  // );
  //
  // @GET("panel/quizzes/{id}/course-leaderboard")
  // Future<BaseResponse<dynamic>> getCourseLeaderBoard(@Path('id') int id);
  //
  // @GET("panel/quizzes/{id}/leaderboard")
  // Future<BaseResponse<dynamic>> getQuizLeaderBoard(@Path('id') int id);
  //
  // @GET("panel/quizzes/not_participated")
  // Future<BaseResponse<dynamic>> getExamList();
  //
  // @POST('panel/profile-setting/images')
  // Future<BaseResponse<dynamic>> updateImage({
  //   @Part(name: 'profile_image') File? profileImage,
  //   @Part(name: 'identity_scan') File? identityScan,
  //   @Part(name: 'certificate') File? certificate,
  // });
  //
  // @POST("panel/cart/store")
  // Future<BaseResponse<dynamic>> addCart(@Body() Map<String, dynamic> req);
  //
  // @GET("panel/cart/clear-cart")
  // Future<BaseResponse<dynamic>> clearCart();
  //
  // @GET("panel/cart/list")
  // Future<BaseResponse<dynamic>> getCart();
  //
  // @POST("panel/cart/checkout")
  // Future<BaseResponse<CheckoutResponse>> checkout(
  //     @Body() Map<String, dynamic> req);
  //
  // @POST("panel/payments/request")
  // Future<dynamic> paymentRequest(@Body() Map<String, dynamic> req);
  //
  // @GET("panel/financial/summary")
  // Future<BaseResponse<dynamic>> getFinancialSummary();
  //
  // // @GET("panel/financial/summary")
  // // Future<BaseResponse<dynamic>> getFinancialSummary();
}
