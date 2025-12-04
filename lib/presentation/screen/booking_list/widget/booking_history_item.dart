import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:service_app/domain/model/booking/booking.dart';
import 'package:service_app/l10n/app_localizations.dart';
import 'package:service_app/presentation/utils/extension/date_extension.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';
import 'package:service_app/presentation/widget/custom_card.dart';

class BookingHistoryItem extends StatelessWidget {
  const BookingHistoryItem({
    super.key,
    required this.item,
    this.onCancel,
    this.onAddReview,
  });

  final Booking item;
  final void Function()? onCancel;
  final void Function()? onAddReview;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final lang = AppLocalizations.of(context)!;

    return CustomCard(
      padding: const EdgeInsets.all(16.0),
      margin: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${item.provider?.firstName} ${item.provider?.lastName}',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8.0,
                  vertical: 4.0,
                ),
                decoration: BoxDecoration(
                  color: switch (item.status?.toLowerCase()) {
                    'approved' => Colors.green.shade100,
                    'completed' => Colors.green.shade100,
                    'rejected' => Colors.red.shade100,
                    'cancelled' => Colors.red.shade100,
                    _ => Colors.orange.shade100,
                  },
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: Row(
                  children: [
                    Icon(
                      switch (item.status?.toLowerCase()) {
                        'approved' => Icons.check_circle_outline,
                        'completed' => Icons.check_circle_outline,
                        'rejected' => Icons.cancel_outlined,
                        'cancelled' => Icons.cancel_outlined,
                        _ => Icons.access_time,
                      },
                      color: switch (item.status?.toLowerCase()) {
                        'approved' => Colors.green.shade700,
                        'completed' => Colors.green.shade700,
                        'rejected' => Colors.red.shade700,
                        'cancelled' => Colors.red.shade700,
                        _ => Colors.orange.shade700,
                      },
                      size: 16,
                    ),
                    const SizedBox(width: 4.0),
                    Text(
                      '${item.status?.toUpperCase()}',
                      style: textTheme.bodySmall?.copyWith(
                        color: switch (item.status?.toLowerCase()) {
                          'approved' => Colors.green.shade700,
                          'completed' => Colors.green.shade700,
                          'rejected' => Colors.red.shade700,
                          'cancelled' => Colors.red.shade700,
                          _ => Colors.orange.shade700,
                        },
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8.0),
          Text('${item.service?.title}', style: textTheme.bodyMedium),
          const SizedBox(height: 12.0),
          Row(
            children: [
              Expanded(
                child: CustomCard(
                  backgroundColor: Colors.blue.shade50,
                  elevation: 0,
                  borderRadius: 8,
                  padding: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 16,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.calendar_today_outlined,
                        size: 16,
                        color: Colors.blue.shade700,
                      ),
                      const SizedBox(width: 6.0),
                      Text(
                        '${item.bookingDate?.format()}',
                        style: textTheme.bodyMedium?.copyWith(
                          color: Colors.blue.shade900,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12.0),
              CustomCard(
                backgroundColor: AppColors.deepPurple.withValues(alpha: .03),
                elevation: 0,
                borderRadius: 8,
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                  width: 100,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.access_time_outlined,
                        size: 16,
                        color: AppColors.deepPurple,
                      ),
                      const SizedBox(width: 6.0),
                      Text(
                        '${item.scheduleTime}',
                        style: textTheme.bodyMedium?.copyWith(
                          color: AppColors.deepPurple,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12.0),
          Row(
            children: [
              Icon(Icons.phone_outlined, size: 16, color: Colors.green),
              const SizedBox(width: 8.0),
              Text('${item.provider?.email}', style: textTheme.titleSmall),
            ],
          ),
          const SizedBox(height: 12.0),
          Row(
            children: [
              Icon(Icons.note_alt_outlined, size: 16, color: Colors.orange),
              const SizedBox(width: 8.0),
              Expanded(
                child: CustomCard(
                  backgroundColor: Colors.orange.shade50,
                  elevation: 0,
                  borderRadius: 8,
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    '${item.notes}',
                    style: textTheme.bodySmall?.copyWith(
                      color: Colors.orange.shade900,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12.0),
          Divider(color: Colors.grey.shade300),
          const SizedBox(height: 8.0),
          if (item.status?.toLowerCase() == 'pending') ...[
            InkWell(
              onTap: onCancel,
              borderRadius: BorderRadius.circular(4.0),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.cancel_outlined,
                      color: Colors.red.shade700,
                      size: 18,
                    ),
                    const SizedBox(width: 8.0),
                    Text(
                      lang.cancelBooking,
                      style: textTheme.bodyMedium?.copyWith(
                        color: Colors.red.shade700,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8.0),
            Divider(color: Colors.grey.shade300),
          ],

          if (item.status?.toLowerCase() == 'completed') ...[
            if (item.rating != null) ...[
              Row(
                children: [
                  Text(
                    '${lang.rating} ',
                    style: textTheme.bodyMedium?.copyWith(
                      color: Colors.green.shade700,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  RatingBar(
                    initialRating:
                        double.tryParse(item.rating?.rating ?? '') ?? 0.0,
                    itemSize: 14,
                    allowHalfRating: true,
                    itemPadding: EdgeInsetsGeometry.all(1),
                    ratingWidget: RatingWidget(
                      full: Icon(
                        FontAwesomeIcons.solidStar,
                        color: Colors.amber,
                      ),
                      half: Icon(
                        FontAwesomeIcons.solidStarHalfStroke,
                        color: Colors.amber,
                      ),
                      empty: Icon(FontAwesomeIcons.star, color: Colors.amber),
                    ),
                    onRatingUpdate: (value) {},
                  ),
                ],
              ),
              Text(
                '${item.rating?.comment}',
                style: textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],

            if (item.rating == null)
              InkWell(
                onTap: onAddReview,
                borderRadius: BorderRadius.circular(4.0),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.rate_review,
                        color: Colors.green.shade700,
                        size: 18,
                      ),
                      const SizedBox(width: 8.0),
                      Text(
                        lang.writeReview,
                        style: textTheme.bodyMedium?.copyWith(
                          color: Colors.green.shade700,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 8.0),
            Divider(color: Colors.grey.shade300),
          ],
          const SizedBox(height: 8.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Booking ID: #${item.id}',
                style: textTheme.bodySmall?.copyWith(
                  color: Colors.grey.shade600,
                ),
              ),
              Text(
                'Created: ${item.createdAt?.format()}',
                style: textTheme.bodySmall?.copyWith(
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
