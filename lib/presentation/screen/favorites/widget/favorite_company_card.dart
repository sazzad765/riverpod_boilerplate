import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:service_app/domain/model/service/service_response.dart';
import 'package:service_app/presentation/screen/service_companys/provider/service_notifier.dart';
import 'package:service_app/presentation/utils/app_route/app_route.gr.dart';
import 'package:service_app/presentation/utils/extension/date_extension.dart';
import 'package:service_app/presentation/widget/custom_card.dart';

class FavoriteCompanyCard extends StatelessWidget {
  const FavoriteCompanyCard({super.key, this.item, this.onRemove});

  final ServiceResponse? item;
  final void Function()? onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    return Consumer(
      builder: (context, ref, child) {
        return CustomCard(
          onTap: () {
            if (item != null) {
              ref.read(serviceProvider.notifier).addService(item!);
              context.router.push(CompanyDetailsRoute(id: item?.id ?? 0));
            }
          },
          margin: EdgeInsets.fromLTRB(16, 0, 16, 16),
          padding: EdgeInsets.all(12),
          child: Row(
            children: [
              CustomCard(
                backgroundColor: Colors.blueGrey,
                child: SizedBox(height: 60, width: 60),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          item?.title ?? '',
                          style: textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (item?.isVerified == 1)
                          Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: Icon(
                              Icons.verified_user_outlined,
                              color: Colors.green,
                              size: 14,
                            ),
                          ),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(
                          FontAwesomeIcons.solidStar,
                          color: Colors.amber,
                          size: 14,
                        ),
                        SizedBox(width: 8),
                        Text(
                          '',
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(
                          FontAwesomeIcons.locationDot,
                          size: 14,
                          color: Colors.grey,
                        ),
                        SizedBox(width: 8),
                        Text(
                          item?.location ?? '',
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Added on ${item?.updatedAt?.format()}',
                      style: textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 16),
              IconButton(
                onPressed: onRemove,
                icon: Icon(Icons.delete_outline, color: Colors.red),
              ),
            ],
          ),
        );
      },
    );
  }
}
