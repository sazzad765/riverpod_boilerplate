import 'package:injectable/injectable.dart';
import 'package:service_app/data/api/api_client.dart';
import 'package:service_app/data/utils/api_exception_mapper.dart';
import 'package:service_app/domain/model/base_response.dart';
import 'package:service_app/domain/model/booking/booking.dart';
import 'package:service_app/domain/model/booking/booking_req.dart';
import 'package:service_app/domain/model/category/service_category.dart';
import 'package:service_app/domain/model/category/sub_category.dart';
import 'package:service_app/domain/model/other/promotion.dart';
import 'package:service_app/domain/model/other/statistics.dart';
import 'package:service_app/domain/model/pagination_response.dart';
import 'package:service_app/domain/model/service/service_response.dart';
import 'package:service_app/domain/repository/service_repository.dart';

@LazySingleton(as: ServiceRepository)
class ServiceRepoImpl extends ServiceRepository {
  final ApiClient _client;

  ServiceRepoImpl({required ApiClient client}) : _client = client;

  @override
  Future<BaseResponse<PaginationResponse<List<ServiceCategory>>>>
  getCategory() =>
      _client.getCategory().onError(ApiExceptionMapper.toBaseResponse);

  @override
  Future<BaseResponse<PaginationResponse<List<ServiceResponse>>>> getService({
    int? subCatId,
    int? page,
  }) => _client
      .getService({
        'sub_category_id': subCatId,
        if (page != null) 'page': page,
        if (page == null) 'per_page': -1,
      })
      .onError(ApiExceptionMapper.toBaseResponse);

  @override
  Future<BaseResponse<PaginationResponse<List<SubCategory>>>> getSubCategory({
    int? categoryId,
    int? page,
  }) => _client
      .getSubCategory({
        'category_id': categoryId,
        if (page != null) 'page': page,
        if (page == null) 'per_page': -1,
      })
      .onError(ApiExceptionMapper.toBaseResponse);

  @override
  Future<BaseResponse<Booking>> cancelBooking({required int bookingId}) =>
      _client
          .cancelBooking(bookingId)
          .onError(ApiExceptionMapper.toBaseResponse);

  @override
  Future<BaseResponse<PaginationResponse<List<Booking>>>> getBookingList() =>
      _client.getBookingList().onError(ApiExceptionMapper.toBaseResponse);

  @override
  Future<BaseResponse<Booking>> submitBooking(BookingReq req) =>
      _client.submitBooking(req).onError(ApiExceptionMapper.toBaseResponse);

  @override
  Future<BaseResponse<Promotion>> promotion() =>
      _client.promotions().onError(ApiExceptionMapper.toBaseResponse);

  @override
  Future<BaseResponse> rating({
    required int id,
    required double rating,
    required String comment,
  }) => _client
      .rate(id, {'rating': rating, 'comment': comment})
      .onError(ApiExceptionMapper.toBaseResponse);

  @override
  Future<BaseResponse<Statistics>> statistics() =>
      _client.statistics().onError(ApiExceptionMapper.toBaseResponse);
}
