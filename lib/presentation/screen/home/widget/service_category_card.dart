import 'package:flutter/material.dart';
import 'package:service_app/presentation/utils/extension/context_extension.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';
import 'package:service_app/presentation/widget/custom_card.dart';

class ServiceCategoryCard extends StatelessWidget {
  final String categoryIconData;
  final String serviceCount;
  final String serviceName;
  final VoidCallback onTapViewSubService;
  final Gradient? gradient;
  final void Function()? onTap;

  const ServiceCategoryCard({
    super.key,
    required this.categoryIconData,
    required this.serviceCount,
    required this.serviceName,
    required this.onTapViewSubService,
    this.gradient,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    return CustomCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      gradient:
          gradient ??
          LinearGradient(
            colors: AppColors.gradientPrimary,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.network(
                categoryIconData,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.ac_unit, color: Colors.white);
                },
                width: 35,
                height: 35,
              ),

              CustomCard(
                borderRadius: 10,
                padding: const EdgeInsets.symmetric(
                  vertical: 2,
                  horizontal: 10,
                ),
                backgroundColor: Colors.white.withValues(alpha: .1),
                child: Text(
                  serviceCount,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          // const SizedBox(height: 8),
          SizedBox(
            height: 45,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                serviceName,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  height: 1.2,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          InkWell(
            onTap: onTapViewSubService,
            child: Row(
              mainAxisSize: MainAxisSize.min, // To keep the row compact
              children: [
                Text(
                  'View Sub-service',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(
                  Icons.chevron_right,
                  color: Colors.white70,
                  size: 18,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
