import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:service_app/l10n/app_localizations.dart';
import 'package:service_app/presentation/screen/home/provider/home_notifier.dart';
import 'package:service_app/presentation/screen/profile/provider/profile_notifier.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';
import 'package:service_app/presentation/widget/custom_card.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final lang = AppLocalizations.of(context)!;

    return CustomCard(
      elevation: 0,
      padding: EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      margin: const EdgeInsets.all(16),
      child: Consumer(
        builder: (context, ref, child) {
          final homeState = ref.watch(homeProvider);
          final profileState = ref.watch(profileProvider);
          return Column(
            children: [
              CustomCard(
                padding: const EdgeInsets.all(24),
                borderRadius: 100,
                gradient: LinearGradient(colors: AppColors.gradientPrimary),
                child: const Icon(
                  Icons.person_2_outlined,
                  size: 35,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                '${profileState.profile?.firstName} ${profileState.profile?.lastName ?? ''}',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      Text(
                        homeState.statistics?.totalBookings?.toString() ?? '0',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: Colors.blueAccent,
                        ),
                      ),
                      Text(lang.booking, style: theme.textTheme.labelMedium),
                    ],
                  ),
                  const SizedBox(width: 24),
                  Column(
                    children: [
                      Text(
                        '0',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: AppColors.deepPurple,
                        ),
                      ),
                      Text(lang.favorites, style: theme.textTheme.labelMedium),
                    ],
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
