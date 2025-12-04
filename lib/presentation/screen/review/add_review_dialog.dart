import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:service_app/domain/model/base_response.dart';
import 'package:service_app/l10n/app_localizations.dart';
import 'package:service_app/presentation/screen/booking_list/provider/booking_notifier.dart';
import 'package:service_app/presentation/widget/custom_dialog.dart';
import 'package:service_app/presentation/widget/custom_toast.dart';

class AddReviewDialog extends ConsumerStatefulWidget {
  const AddReviewDialog({super.key, required this.id});

  final int id;

  @override
  ConsumerState<AddReviewDialog> createState() => _AddReviewDialogState();
}

class _AddReviewDialogState extends ConsumerState<AddReviewDialog> {
  final _commentController = TextEditingController();
  double _rating = 0;
  Future<BaseResponse>? _future;

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void addRating() async {
    setState(() {
      _future = ref
          .read(bookingProvider.notifier)
          .rating(
            id: widget.id,
            rating: _rating,
            comment: _commentController.text,
          );
    });
    final result = await _future;
    if (result?.status == true) {
      CustomToast.success(msg: result?.message ?? 'Review added successfully');
      if (mounted) Navigator.pop(context);
    } else {
      CustomToast.error(msg: result?.error ?? 'An unknown error occurred');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final lang = AppLocalizations.of(context)!;

    return Directionality(
      textDirection: TextDirection.ltr,
      child: CustomDialog(
        title: lang.addReview,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(lang.whatIsYouRate, style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            RatingBar.builder(
              initialRating: _rating,
              minRating: 1,
              direction: Axis.horizontal,
              allowHalfRating: true,
              itemCount: 5,
              itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
              itemBuilder: (context, _) =>
                  const Icon(Icons.star, color: Colors.amber),
              onRatingUpdate: (rating) {
                setState(() {
                  _rating = rating;
                });
              },
            ),
            const SizedBox(height: 16),
            Text(lang.reviewComment, style: theme.textTheme.titleSmall),
            const SizedBox(height: 8),
            TextField(controller: _commentController, maxLines: 4),

            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: FutureBuilder(
                future: _future,
                builder: (context, snapshot) {
                  return ElevatedButton(
                    onPressed: addRating,
                    child: snapshot.connectionState == ConnectionState.waiting
                        ? CircularProgressIndicator(color: Colors.white)
                        : Text(lang.submit),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
