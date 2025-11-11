import 'package:service_app/domain/model/base_response.dart';
import 'package:service_app/domain/model/booking/booking.dart';
import 'package:service_app/domain/model/booking/booking_req.dart';
import 'package:service_app/domain/model/category/service_category.dart';
import 'package:service_app/domain/model/category/sub_category.dart';
import 'package:service_app/domain/model/other/promotion.dart';
import 'package:service_app/domain/model/other/statistics.dart';
import 'package:service_app/domain/model/pagination_response.dart';
import 'package:service_app/domain/model/service/service_response.dart';

abstract class ServiceRepository {
  Future<BaseResponse<PaginationResponse<List<ServiceCategory>>>> getCategory();

  Future<BaseResponse<PaginationResponse<List<SubCategory>>>> getSubCategory({
    int? categoryId,
    int? page,
  });

  Future<BaseResponse<PaginationResponse<List<ServiceResponse>>>> getService({
    int? subCatId,
    int? page,
  });

  Future<BaseResponse<PaginationResponse<List<Booking>>>> getBookingList();

  Future<BaseResponse<Booking>> submitBooking(BookingReq req);

  Future<BaseResponse<Booking>> cancelBooking({required int bookingId});

  Future<BaseResponse<Promotion>> promotion();

  Future<BaseResponse<Statistics>> statistics();

  Future<BaseResponse<dynamic>> rating({
    required int id,
    required double rating,
    required String comment,
  });
}
