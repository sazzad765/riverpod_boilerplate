import 'package:flutter/material.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';

class CategoryGrid extends StatelessWidget {
  const CategoryGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {"icon": Icons.cleaning_services, "label": "Cleaning"},
      {"icon": Icons.plumbing, "label": "Plumbing"},
      {"icon": Icons.electrical_services, "label": "Electric"},
      {"icon": Icons.car_repair, "label": "Car Repair"},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: categories.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.2,
      ),
      itemBuilder: (context, index) {
        final item = categories[index];
        return Container(
          decoration: BoxDecoration(
            color: AppColors.outline,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(item["icon"] as IconData,
                  size: 40, color: AppColors.primary),
              const SizedBox(height: 8),
              Text(item["label"] as String,
                  style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
        );
      },
    );
  }
}
