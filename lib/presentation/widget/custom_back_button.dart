import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';
import 'package:service_app/presentation/widget/custom_card.dart';

class CustomBackButton extends StatelessWidget {
  final VoidCallback? onTap;

  const CustomBackButton({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      onTap: onTap ?? () => context.router.maybePop(),
      backgroundColor: AppColors.primary.withValues(alpha: .05),
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
      child: SizedBox(
        width: 14,
        height: 24,
        child: const Icon(Icons.arrow_back_ios, color: Colors.black),
      ),
    );
  }
}
