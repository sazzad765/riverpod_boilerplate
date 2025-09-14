// import 'dart:io';
//
// import 'package:flutter/cupertino.dart';
// import 'package:service_app/domain/model/base_response.dart';
// import 'package:service_app/domain/model/notification/notification_response.dart';
// import 'package:service_app/domain/model/user/profile_response.dart';
//
// abstract class UserRepository {
//   Future<BaseResponse<ProfileResponse>> getProfile();
//
//   Future<BaseResponse<dynamic>> updateProfile({
//     required String email,
//     required String name,
//     required String phone,
//     String? address,
//   });
//
//   Future<BaseResponse<List<NotificationResponse>>> getNotification();
//
//   Future<BaseResponse<dynamic>> readNotification(int id);
//
//   Future<BaseResponse<dynamic>> updateImage({
//     File? profileImage,
//     File? identityScan,
//     File? certificate,
//   });
// }
