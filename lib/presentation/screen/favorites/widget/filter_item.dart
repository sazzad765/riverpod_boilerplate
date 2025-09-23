import 'package:flutter/material.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';
import 'package:service_app/presentation/widget/custom_card.dart';

class FilterItem extends StatelessWidget {
  const FilterItem({
    super.key,
    required this.icon,
    required this.title,
    required this.count,
    required this.isSelected,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final int count;
  final bool isSelected;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return CustomCard(
      onTap: onTap,
      borderRadius: 8,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 3),
      gradient: isSelected
          ? LinearGradient(colors: AppColors.gradientPrimary)
          : null,
      child: SizedBox(
        height: 30,
        child: Row(
          children: [
            Icon(icon, color: isSelected ? Colors.white : null, size: 18),
            SizedBox(width: 8),
            Text(
              title,
              style: textTheme.titleSmall?.copyWith(
                color: isSelected ? Colors.white : null,
              ),
            ),
            if (count > 0) ...[
              SizedBox(width: 16),
              CustomCard(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                backgroundColor: isSelected
                    ? Colors.white.withValues(alpha: .1)
                    : null,
                child: Text(
                  '$count',
                  style: textTheme.titleSmall?.copyWith(
                    color: isSelected ? Colors.white : null,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
