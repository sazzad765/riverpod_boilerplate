import 'package:flutter/material.dart';
import 'package:service_app/domain/model/service/service_response.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';
import 'package:service_app/presentation/widget/custom_card.dart';

class CompanyCard extends StatelessWidget {
  const CompanyCard({super.key, required this.serviceCompany});

  final ServiceCompany serviceCompany;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    return CustomCard(
      gradient: LinearGradient(colors: AppColors.gradientPrimary),
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(16),
      child: Row(
        children: [
          CustomCard(
            backgroundColor: Colors.blueGrey,
            child: SizedBox(height: 60, width: 60),
          ),
          SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${serviceCompany.firstName} ${serviceCompany.lastName}',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontSize: 18,
                ),
              ),
              Text(
                '${serviceCompany.email}',
                style: textTheme.bodyMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
