import 'package:flutter/material.dart';
import 'package:service_app/domain/model/booking/booking.dart';
import 'package:service_app/presentation/utils/extension/date_extension.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';
import 'package:service_app/presentation/widget/custom_card.dart';

class BookingHistoryItem extends StatelessWidget {
  const BookingHistoryItem({super.key, required this.item});

  final Booking item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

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
                  color: Colors.green.shade100,
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.check_circle_outline,
                      color: Colors.green.shade700,
                      size: 16,
                    ),
                    const SizedBox(width: 4.0),
                    Text(
                      '${item.status}',
                      style: textTheme.bodySmall?.copyWith(
                        color: Colors.green.shade700,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8.0),
          Text('${item.service?.title} (3 Rooms)', style: textTheme.bodyMedium),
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
              Text( '${item.provider?.email}', style: textTheme.titleSmall),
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
          InkWell(
            onTap: () {},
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
                    'Cancel Booking',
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
