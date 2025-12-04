import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:service_app/domain/model/service/service_response.dart';
import 'package:service_app/l10n/app_localizations.dart';
import 'package:service_app/presentation/screen/favorites/provider/bookmark_notifier.dart';
import 'package:service_app/presentation/screen/home/provider/home_notifier.dart';
import 'package:service_app/presentation/utils/app_route/app_route.gr.dart';
import 'package:service_app/presentation/utils/extension/currency_extension.dart';
import 'package:service_app/presentation/utils/extension/price_extension.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';
import 'package:service_app/presentation/widget/custom_card.dart';

class ServiceCompanyItem extends ConsumerWidget {
  const ServiceCompanyItem({super.key, required this.item});

  final ServiceResponse item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final lang = AppLocalizations.of(context)!;

    return CustomCard(
      padding: EdgeInsets.all(16),
      margin: EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              CustomCard(
                margin: EdgeInsets.only(top: 6, right: 6),
                borderRadius: 10,
                backgroundColor: Colors.brown,
                child: SizedBox(height: 60, width: 60),
              ),
              Positioned(
                top: 0,
                right: 0,
                child: CustomCard(
                  padding: EdgeInsets.all(4),
                  backgroundColor: Colors.green,
                  child: Icon(
                    Icons.verified_user_outlined,
                    color: Colors.white,
                    size: 14,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${item.provider?.firstName} ${item.provider?.lastName ?? ''}',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      FontAwesomeIcons.solidStar,
                      color: Colors.amber,
                      size: 16,
                    ),
                    SizedBox(width: 6),
                    Text(
                      '4.5',
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 24),
                    if (item.isVerified == 1)
                      Icon(
                        Icons.verified_user_outlined,
                        color: Colors.green,
                        size: 16,
                      ),
                    SizedBox(width: 4),
                    Text(
                      item.isVerified == 1 ? lang.verified : '',
                      style: textTheme.bodyMedium?.copyWith(
                        color: Colors.green,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4),
                Text(
                  item.description ?? '',
                  style: textTheme.bodyMedium?.copyWith(
                    color: Colors.grey[700],
                  ),
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      FontAwesomeIcons.locationDot,
                      size: 16,
                      color: Colors.grey,
                    ),
                    SizedBox(width: 4),
                    Text(
                      item.location ?? '',
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    Icon(FontAwesomeIcons.phone, size: 15, color: Colors.grey),
                    SizedBox(width: 4),
                    Text(
                      item.contactNo ?? '',
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                Consumer(
                  builder: (context, ref, child) {
                    final homeState = ref.watch(homeProvider);
                    final hasPromotion = homeState.promotion != null;
                    final discountPrice = double.tryParse(item.price ?? '0.0')
                        ?.discountPrice(
                          percent: homeState.promotion?.percentage ?? 0,
                          maxDiscount: homeState.promotion?.maxAmount ?? 0,
                        );

                    return Row(
                      children: [
                        Text(
                          '${item.currency?.getCurrencySign} ${item.price}',
                          style: textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            decoration: hasPromotion
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                        SizedBox(width: 16),
                        Text(
                          '${item.currency?.getCurrencySign} $discountPrice',
                          style: textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    );
                  },
                ),
                SizedBox(height: 12),
                SizedBox(
                  height: 40,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        flex: 3,
                        child: ElevatedButton(
                          onPressed: () {
                            context.router.push(
                              CompanyDetailsRoute(id: item.id ?? 0),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            elevation: 0,
                          ),
                          child: Ink(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: AppColors.gradientPrimary,
                              ),
                              borderRadius: BorderRadius.all(
                                Radius.circular(8),
                              ),
                            ),
                            child: Align(
                              alignment: Alignment.center,
                              child: Text(
                                lang.viewDetails,
                                style: textTheme.labelLarge?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        flex: 2,
                        child: OutlinedButton(
                          onPressed: () {
                            if (item.id == null) return;
                            context.router.push(BookingRoute(id: item.id ?? 0));
                          },
                          style: OutlinedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 10),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(lang.bookNow),
                        ),
                      ),
                      SizedBox(width: 8),
                      IconButton(
                        visualDensity: VisualDensity.compact,
                        icon: item.isBookmarked == 1
                            ? Icon(Icons.favorite_outlined, color: Colors.red)
                            : Icon(Icons.favorite_border, color: Colors.red),
                        onPressed: () {
                          ref
                              .read(bookmarkProvider.notifier)
                              .addBookmarkService(item.id ?? 0);
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
