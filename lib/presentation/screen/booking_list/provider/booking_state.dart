import 'package:service_app/domain/model/booking/booking.dart';

class BookingState {
  final List<Booking> bookings;
  final bool isActionLoading;

  const BookingState({this.bookings = const [], this.isActionLoading = false});

  BookingState copyWith({List<Booking>? bookings, bool? isActionLoading}) {
    return BookingState(
      bookings: bookings ?? this.bookings,
      isActionLoading: isActionLoading ?? this.isActionLoading,
    );
  }

  BookingState addItem(Booking? item) {
    if (item == null) return BookingState(bookings: bookings);
    return BookingState(bookings: [...bookings, item]);
  }

  BookingState updateItem(int id, Booking item) {
    final updatedBookings = bookings.map((booking) {
      return booking.id == id ? item : booking;
    }).toList();
    return BookingState(bookings: updatedBookings);
  }
}
