import 'package:flutter/cupertino.dart';
import 'package:injectable/injectable.dart';
import 'package:service_app/data/api/api_client.dart';
import 'package:service_app/data/utils/api_exception_mapper.dart';
import 'package:service_app/domain/model/base_response.dart';
import 'package:service_app/domain/model/bookmark/bookmark_response.dart';
import 'package:service_app/domain/model/category/sub_category.dart';
import 'package:service_app/domain/model/service/service_response.dart';
import 'package:service_app/domain/repository/other_repository.dart';

@LazySingleton(as: OtherRepository)
class OtherRepoImpl extends OtherRepository {
  final ApiClient _client;

  OtherRepoImpl({required ApiClient client}) : _client = client;

  @override
  Future<BaseResponse> addBookmark({required String type, required int id}) =>
      _client
          .addBookmark({'type': type, 'id': id})
          .onError(ApiExceptionMapper.toBaseResponse);

  @override
  Future<BaseResponse<String>> getAboutUs() =>
      _client.getAboutUs().onError(ApiExceptionMapper.toBaseResponse);

  @override
  Future<BaseResponse<String>> getContactUs() =>
      _client.getContactUs().onError(ApiExceptionMapper.toBaseResponse);

  @override
  Future<BaseResponse<String>> getPrivacy() =>
      _client.getPrivacy().onError(ApiExceptionMapper.toBaseResponse);

  @override
  Future<BaseResponse<dynamic>> deleteBookmark(int id) =>
      _client.deleteBookmark(id).onError(ApiExceptionMapper.toBaseResponse);

  @override
  Future<BaseResponse<List<BookmarkResponse<ServiceResponse>>>>
  getServiceBookmarks() => _client
      .getServiceBookmarks({"type": "service", 'per_page': -1})
      .onError(ApiExceptionMapper.toBaseResponse);

  @override
  Future<BaseResponse<List<BookmarkResponse<SubCategory>>>>
  getSubCategoryBookmarks() => _client
      .getSubCategoryBookmarks({"type": "subcategory", 'per_page': -1})
      .onError(ApiExceptionMapper.toBaseResponse);
}
