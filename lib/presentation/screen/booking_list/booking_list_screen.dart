import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:service_app/presentation/screen/booking_list/provider/booking_notifier.dart';
import 'package:service_app/presentation/screen/booking_list/widget/booking_history_item.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';
import 'package:service_app/presentation/widget/custom_app_bar.dart';
import 'package:service_app/presentation/widget/empty_state.dart';
import 'package:service_app/presentation/widget/loading.dart';

class BookingListScreen extends ConsumerStatefulWidget {
  const BookingListScreen({super.key});

  @override
  ConsumerState<BookingListScreen> createState() => _BookingListScreenState();
}

class _BookingListScreenState extends ConsumerState<BookingListScreen> {
  Future? _future;

  @override
  void initState() {
    _future = ref.read(bookingProvider.notifier).getBookingList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(bookingProvider);

    return Scaffold(
      appBar: CustomAppBar(title: 'Booking'),
      body: Container(
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: AppColors.appGradient,
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: FutureBuilder(
          future: _future,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Loading();
            }

            if (state.bookings.isEmpty) {
              return EmptyState(
                title: 'No Booking Found',
                desc: "You haven't made any bookings yet",
              );
            }
            return ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: state.bookings.length,
              itemBuilder: (context, index) {
                final item = state.bookings[index];
                return BookingHistoryItem(item: item);
              },
            );
          },
        ),
      ),
    );
  }
}

// EmptyState(
//            title: 'No Booking Found',
//            desc: "You haven't made any bookings yet",
//          ),
