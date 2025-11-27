import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:service_app/domain/model/base_response.dart';
import 'package:service_app/domain/model/booking/booking_req.dart';
import 'package:service_app/domain/repository/service_repository.dart';
import 'package:service_app/injection_container.dart';
import 'package:service_app/presentation/screen/booking_list/provider/booking_state.dart';

part 'booking_notifier.g.dart';

@riverpod
class BookingNotifier extends _$BookingNotifier {
  @override
  BookingState build() {
    return BookingState();
  }

  Future<BaseResponse> getBookingList() async {
    final repository = getIt.get<ServiceRepository>();
    final result = await repository.getBookingList();

    state = state.copyWith(bookings: result.data?.data ?? []);

    return result;
  }

  Future<BaseResponse> submitBooking(BookingReq req) async {
    state = state.copyWith(isActionLoading: true);
    final repository = getIt.get<ServiceRepository>();
    final result = await repository.submitBooking(req);

    if (result.status) state = state.addItem(result.data);

    state = state.copyWith(isActionLoading: false);

    return result;
  }

  Future<BaseResponse> cancelBooking(int id) async {
    final repository = getIt.get<ServiceRepository>();
    final result = await repository.cancelBooking(bookingId: id);
    if (result.status && result.data != null) {
      state = state.updateItem(id, result.data!);
    }
    return result;
  }

  Future<BaseResponse> rating({
    required int id,
    required double rating,
    required String comment,
  }) async {
    final repository = getIt.get<ServiceRepository>();
    final result = await repository.rating(
      id: id,
      rating: rating,
      comment: comment,
    );

    if (result.status && result.data != null) {
      await getBookingList();
    }
    return result;
  }
}
