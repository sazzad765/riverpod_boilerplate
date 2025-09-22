import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:service_app/gen/assets.gen.dart';
import 'package:service_app/presentation/screen/home/widget/offer_card.dart';
import 'package:service_app/presentation/screen/home/widget/service_category_card.dart';
import 'package:service_app/presentation/utils/app_route/app_route.dart';
import 'package:service_app/presentation/utils/extension/context_extension.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';
import 'package:service_app/presentation/widget/custom_card.dart';
import 'package:service_app/presentation/widget/count_card.dart';

@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    // context.read<AuthProvider>().checkLogin();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    final List<Map<String, dynamic>> staticCategories = [
      {
        'icon': Icons.cleaning_services_outlined,
        'count': '5',
        'name': 'Cleaning',
        'onTap': () {
          debugPrint('Cleaning tapped');
        },
      },
      {
        'icon': Icons.plumbing_outlined,
        'count': '3',
        'name': 'Plumbing',
        'onTap': () {
          debugPrint('Plumbing tapped');
        },
      },
      {
        'icon': Icons.electrical_services_outlined,
        'count': '4',
        'name': 'Electrical',
        'onTap': () {
          debugPrint('Electrical tapped');
        },
      },
      {
        'icon': Icons.carpenter_outlined,
        'count': '2',
        'name': 'Carpentry',
        'onTap': () {
          debugPrint('Carpentry tapped');
        },
      },
      {
        'icon': Icons.format_paint_outlined,
        'count': '3',
        'name': 'Painting',
        'onTap': () {
          debugPrint('Painting tapped');
        },
      },
    ];

    return Scaffold(
      body: Container(
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: AppColors.appGradient,
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  CustomCard(
                    padding: const EdgeInsets.all(24),
                    borderRadius: 100,
                    gradient: LinearGradient(colors: AppColors.gradientPrimary),
                    child: const Icon(
                      Icons.person_2_outlined,
                      size: 50,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Welcome Sazzad',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(width: 5),
                      Assets.animations.handWave.lottie(height: 35),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Row(
                    children: [
                      CountCard(
                        count: "125",
                        iconData: Icons.calendar_today_outlined,
                        text: "Total Booking",
                        gradient: LinearGradient(
                          colors: AppColors.gradientPrimary,
                        ),
                      ),
                      SizedBox(width: 16),
                      CountCard(
                        count: "98",
                        iconData: Icons.check_circle_outline,
                        text: "Confirm Bookings",
                        gradient: LinearGradient(
                          colors: AppColors.gradientSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  OfferCard(
                    discount: "30%",
                    discountText: "discount on all services",
                    exclusiveOfferText:
                        "Exclusive discount for our valued customers",
                    validDate: "December 31, 2024",
                    onClaimOffer: () {
                      debugPrint("Claim Offer tapped!");
                    },
                  ),
                  const SizedBox(height: 24),
                  CustomCard(
                    padding: EdgeInsets.symmetric(vertical: 24, horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.grid_on_outlined,
                              color: AppColors.primary,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Service Categories',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Choose the appropriate category to view available services',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: Colors.black54,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 16),

                        MasonryGridView.count(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisCount: 2,
                          itemCount: 8,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          itemBuilder: (context, index) {
                            final category =
                                staticCategories[index %
                                    staticCategories.length];
                            return ServiceCategoryCard(
                              categoryIconData: category['icon'] as IconData,
                              serviceCount: category['count'] as String,
                              serviceName: category['name'] as String,
                              onTapViewSubService:
                                  category['onTap'] as VoidCallback,
                              gradient:
                                  AppColors.gradients[index %
                                      AppColors.gradients.length],
                              onTap: () {
                                context.router.pushPath(AppRouter.subServices);
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
