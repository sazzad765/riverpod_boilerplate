import 'package:flutter/material.dart';
import 'package:service_app/presentation/widget/custom_app_bar.dart';
import 'package:service_app/presentation/widget/empty_state.dart';

class BookingListScreen extends StatefulWidget {
  const BookingListScreen({super.key});

  @override
  State<BookingListScreen> createState() => _BookingListScreenState();
}

class _BookingListScreenState extends State<BookingListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Booking'),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          EmptyState(
            title: 'No Booking Found',
            desc: "You haven't made any bookings yet",
          ),
        ],
      ),
    );
  }
}
