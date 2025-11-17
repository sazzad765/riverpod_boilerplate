import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:service_app/presentation/enum/content_page_type.dart';
import 'package:service_app/presentation/screen/auth/provider/auth_notifier.dart';
import 'package:service_app/presentation/screen/notification_setting/notification_setting_screen.dart';
import 'package:service_app/presentation/screen/profile/widget/menu_card.dart';
import 'package:service_app/presentation/screen/profile/widget/profile_card.dart';
import 'package:service_app/presentation/utils/app_route/app_route.dart';
import 'package:service_app/presentation/utils/app_route/app_route.gr.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';
import 'package:service_app/presentation/widget/custom_app_bar.dart';

@RoutePage()
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  void showNotificationSettings() {
    showDialog(
      builder: (context) => NotificationSettingScreen(),
      context: context,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gradients = AppColors.gradients;
    int gradientIndex = 0;

    return Scaffold(
      appBar: CustomAppBar(title: 'Profile'),
      body: Consumer(
        builder: (context, ref, child) {
          final authState = ref.watch(authProvider);
          final authNotifier = ref.read(authProvider.notifier);

          return Container(
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: AppColors.appGradient,
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ProfileCard(),

                  MenuCard(
                    icon: Icons.favorite_border_rounded,
                    title: 'Favorites',
                    gradient: gradients[gradientIndex++ % gradients.length],
                    onTap: () {
                      context.router.pushPath(AppRouter.favorite);
                    },
                    subtitle: 'View Favorites',
                  ),
                  // MenuCard(
                  //   icon: Icons.notifications_none_rounded,
                  //   title: 'Notification',
                  //   gradient: gradients[gradientIndex++ % gradients.length],
                  //   onTap: showNotificationSettings,
                  //   subtitle: 'Manage your notifications',
                  // ),
                  MenuCard(
                    icon: Icons.language_rounded,
                    title: 'Language',
                    gradient: gradients[gradientIndex++ % gradients.length],
                    onTap: () {},
                    subtitle: 'Change application language',
                  ),
                  MenuCard(
                    icon: Icons.info_outline_rounded,
                    title: 'About Us',
                    gradient: gradients[gradientIndex++ % gradients.length],
                    onTap: () {
                      context.router.push(
                        ContentRoute(type: ContentPageType.aboutUs),
                      );
                    },
                    subtitle: 'Learn more about the app',
                  ),
                  MenuCard(
                    icon: Icons.email_outlined,
                    title: 'Contact Us',
                    gradient: gradients[gradientIndex++ % gradients.length],
                    onTap: () {
                      context.router.push(
                        ContentRoute(type: ContentPageType.contactUs),
                      );
                    },
                    subtitle: 'Get in touch with support',
                  ),
                  MenuCard(
                    icon: Icons.policy_outlined,
                    title: 'App Policy',
                    gradient: gradients[gradientIndex++ % gradients.length],
                    onTap: () {
                      context.router.push(
                        ContentRoute(type: ContentPageType.privacy),
                      );
                    },
                    subtitle: 'Read our terms and conditions',
                  ),

                  if (authState.isLoggedIn)
                    Container(
                      margin: EdgeInsets.fromLTRB(16, 0, 16, 32),
                      height: 40,
                      child: ElevatedButton(
                        onPressed: () {
                          authNotifier.logout();
                          context.router.pushAndPopUntil(
                            LoginRoute(),
                            predicate: (route) => false,
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          elevation: 0,
                        ),
                        child: Ink(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: AppColors.gradientPrimary,
                            ),
                            borderRadius: BorderRadius.all(Radius.circular(8)),
                          ),
                          child: Container(
                            alignment: Alignment.center,
                            child: Text(
                              'Logout',
                              style: theme.textTheme.labelLarge?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
