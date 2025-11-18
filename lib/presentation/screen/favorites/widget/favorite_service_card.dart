import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:service_app/domain/model/category/sub_category.dart';
import 'package:service_app/domain/model/service/service_response.dart';
import 'package:service_app/presentation/utils/app_route/app_route.gr.dart';
import 'package:service_app/presentation/utils/extension/date_extension.dart';
import 'package:service_app/presentation/widget/custom_card.dart';

class FavoriteServiceCard extends StatelessWidget {
  const FavoriteServiceCard({super.key, this.item, this.onRemove});

  final SubCategory? item;
  final void Function()? onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    return CustomCard(
      onTap: () {
        context.router.push(
          ServiceCompaniesRoute(id: item?.id ?? 0, title: item?.name ?? ''),
        );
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
                Text(
                  item?.name ?? '',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  item?.category?.name ?? '',
                  style: textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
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
  }
}
