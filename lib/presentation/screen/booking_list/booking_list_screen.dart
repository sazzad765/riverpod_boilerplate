import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:service_app/l10n/app_localizations.dart';
import 'package:service_app/presentation/screen/booking_list/provider/booking_notifier.dart';
import 'package:service_app/presentation/screen/booking_list/widget/booking_history_item.dart';
import 'package:service_app/presentation/screen/booking_list/widget/cancel_confirmation.dart';
import 'package:service_app/presentation/screen/review/add_review_dialog.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';
import 'package:service_app/presentation/widget/custom_app_bar.dart';
import 'package:service_app/presentation/widget/custom_toast.dart';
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

  void cancelBooking(int id) async {
    showLoader();
    final result = await ref.read(bookingProvider.notifier).cancelBooking(id);
    if (mounted) Navigator.pop(context);
    if (result.status) {
      CustomToast.success(msg: result.message);
    } else {
      CustomToast.error(msg: result.message);
    }
  }

  void showLoader() {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          child: SizedBox(height: 200, width: 100, child: Loading()),
        );
      },
    );
  }

  void showCancelConfirmation(int id, AppLocalizations lang) {
    showDialog(
      context: context,
      builder: (context) {
        return CancelConfirmation(
          title: lang.cancelBooking,
          content: lang.cancelBookingConfirmation,
          onConfirm: () {
            Navigator.pop(context);
            cancelBooking(id);
          },
        );
      },
    );
  }

  void showReview(int id) {
    showDialog(
      context: context,
      builder: (context) {
        return AddReviewDialog(id: id);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(bookingProvider);
    final lang = AppLocalizations.of(context)!;

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        appBar: CustomAppBar(title: lang.booking),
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
                  title: lang.noBookingFound,
                  desc: lang.noBookingSub,
                );
              }
              return ListView.builder(
                padding: EdgeInsets.all(16),
                itemCount: state.bookings.length,
                itemBuilder: (context, index) {
                  final item = state.bookings[index];
                  return BookingHistoryItem(
                    item: item,
                    onCancel: () {
                      showCancelConfirmation(item.id ?? 0, lang);
                    },
                    onAddReview: () => showReview(item.id ?? 0),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
