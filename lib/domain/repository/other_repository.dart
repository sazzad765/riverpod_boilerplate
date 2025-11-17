import 'dart:io';

import 'package:service_app/domain/model/auth/user_response.dart';
import 'package:service_app/domain/model/base_response.dart';
import 'package:service_app/domain/model/bookmark/bookmark_response.dart';
import 'package:service_app/domain/model/category/sub_category.dart';
import 'package:service_app/domain/model/service/service_response.dart';

abstract class OtherRepository {
  Future<BaseResponse<String>> getAboutUs();

  Future<BaseResponse<String>> getContactUs();

  Future<BaseResponse<String>> getPrivacy();

  Future<BaseResponse<dynamic>> addBookmark({
    required String type,
    required int id,
  });

  Future<BaseResponse<dynamic>> deleteBookmark(int id);

  Future<BaseResponse<List<BookmarkResponse<ServiceResponse>>>>
  getServiceBookmarks();

  Future<BaseResponse<List<BookmarkResponse<SubCategory>>>>
  getSubCategoryBookmarks();
}
