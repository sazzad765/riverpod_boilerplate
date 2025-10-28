import 'package:service_app/domain/model/booking/booking.dart';

class BookingState {
  final List<Booking> bookings;

  const BookingState({this.bookings = const []});

  BookingState copyWith({List<Booking>? bookings}) {
    return BookingState(bookings: bookings ?? this.bookings);
  }

  BookingState addItem(Booking? item) {
    if (item == null) return BookingState(bookings: bookings);
    return BookingState(bookings: [...bookings, item]);
  }

  BookingState removeItem(int id) {
    return BookingState(
      bookings: bookings.where((item) => item.id != id).toList(),
    );
  }
}
