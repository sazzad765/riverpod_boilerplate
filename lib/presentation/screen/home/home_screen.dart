import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:service_app/gen/assets.gen.dart';
import 'package:service_app/l10n/app_localizations.dart';
import 'package:service_app/presentation/screen/home/provider/home_notifier.dart';
import 'package:service_app/presentation/screen/home/widget/offer_card.dart';
import 'package:service_app/presentation/screen/home/widget/service_category_card.dart';
import 'package:service_app/presentation/screen/profile/provider/profile_notifier.dart';
import 'package:service_app/presentation/utils/app_route/app_route.gr.dart';
import 'package:service_app/presentation/utils/extension/color_extension.dart';
import 'package:service_app/presentation/utils/extension/context_extension.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';
import 'package:service_app/presentation/widget/count_card.dart';
import 'package:service_app/presentation/widget/custom_card.dart';
import 'package:service_app/presentation/widget/loading.dart';

@RoutePage()
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  Future? _future;

  @override
  void initState() {
    _future = Future.wait([
      ref.read(homeProvider.notifier).getCategory(),
      ref.read(homeProvider.notifier).getPromotion(),
      ref.read(homeProvider.notifier).getStatistics(),
      if (ref.read(profileProvider).profile == null)
        ref.read(profileProvider.notifier).getProfile(),
    ]);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final profileState = ref.watch(profileProvider);
    final homeState = ref.watch(homeProvider);
    final lang = AppLocalizations.of(context)!;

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
            child: FutureBuilder(
              future: _future,
              builder: (context, asyncSnapshot) {
                if (asyncSnapshot.connectionState == ConnectionState.waiting) {
                  return const Loading();
                }
                return SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      CustomCard(
                        padding: const EdgeInsets.all(24),
                        borderRadius: 100,
                        gradient: LinearGradient(
                          colors: AppColors.gradientPrimary,
                        ),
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
                            '${lang.welcome} ${profileState.profile?.firstName ?? ''}',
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
                      Row(
                        children: [
                          CountCard(
                            count:
                                homeState.statistics?.totalBookings
                                    ?.toString() ??
                                '',
                            iconData: Icons.calendar_today_outlined,
                            text: lang.totalBooking,
                            gradient: LinearGradient(
                              colors: AppColors.gradientPrimary,
                            ),
                          ),
                          SizedBox(width: 16),
                          CountCard(
                            count:
                                homeState.statistics?.confirmedBookings
                                    ?.toString() ??
                                '',
                            iconData: Icons.check_circle_outline,
                            text: lang.confirmBooking,
                            gradient: LinearGradient(
                              colors: AppColors.gradientSecondary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      if (homeState.promotion != null) ...[
                        OfferCard(
                          promotion: homeState.promotion!,
                          onClaimOffer: () {
                            debugPrint("Claim Offer tapped!");
                          },
                        ),
                        const SizedBox(height: 24),
                      ],
                      CustomCard(
                        padding: EdgeInsets.symmetric(
                          vertical: 24,
                          horizontal: 16,
                        ),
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
                                  lang.serviceCategory,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 20,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 4),
                            Text(
                              lang.serviceCategorySubTitle,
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
                              itemCount: homeState.categoryList.length,
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 16,
                              itemBuilder: (context, index) {
                                final category = homeState.categoryList[index];
                                final baseColor =
                                    category.color?.hexToColor ??
                                    AppColors.primary;

                                final darkerColor = Color.lerp(
                                  baseColor,
                                  Colors.black,
                                  0.2,
                                )!;

                                final categoryGradient = LinearGradient(
                                  colors: [baseColor, darkerColor],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                );
                                return ServiceCategoryCard(
                                  categoryIconData: category.icon ?? '',
                                  serviceCount: '0',
                                  serviceName: category.name ?? '',
                                  onTapViewSubService: () {},
                                  gradient: categoryGradient,
                                  onTap: () {
                                    context.router.push(
                                      SubServiceRoute(id: category.id),
                                    );
                                  },
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
