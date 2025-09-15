import 'package:flutter/material.dart';
import 'package:service_app/presentation/utils/extension/context_extension.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';
import 'package:service_app/presentation/widget/custom_card.dart';

class CountCard extends StatelessWidget {
  final String count;
  final IconData iconData;
  final String text;
  final Gradient? gradient;

  const CountCard({
    super.key,
    required this.count,
    required this.iconData,
    required this.text,
    this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    return Expanded(
      child: CustomCard(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 24),
        gradient:
            gradient ??
            LinearGradient(
              colors: AppColors.gradientPrimary,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              count,
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(iconData, color: Colors.white, size: 14),
                const SizedBox(width: 4),
                Text(
                  text,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
