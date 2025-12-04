import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:service_app/l10n/app_localizations.dart';
import 'package:service_app/presentation/screen/auth/provider/auth_notifier.dart';
import 'package:service_app/presentation/screen/booking_list/booking_list_screen.dart';
import 'package:service_app/presentation/screen/home/home_screen.dart';
import 'package:service_app/presentation/screen/profile/profile_screen.dart';
import 'package:service_app/presentation/screen/sub_service/sub_service_screen.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';

@RoutePage()
class MainScreen extends ConsumerStatefulWidget {
  const MainScreen({super.key, this.index});

  final int? index;

  @override
  ConsumerState<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends ConsumerState<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    SubServiceScreen(),
    BookingListScreen(),
    ProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();
    ref.read(authProvider.notifier).checkLogin();
    if (widget.index != null) {
      _currentIndex = widget.index!;
    }
  }

  @override
  void didUpdateWidget(covariant MainScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.index != null && widget.index != oldWidget.index) {
      setState(() {
        _currentIndex = widget.index!;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final lang = AppLocalizations.of(context)!;
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            child: NavigationBar(
              selectedIndex: _currentIndex,
              onDestinationSelected: (index) {
                setState(() => _currentIndex = index);
              },
              backgroundColor: Colors.white,
              indicatorColor: AppColors.primary.withValues(alpha: 0.1),
              labelPadding: EdgeInsets.zero,
              height: 70,
              destinations: [
                NavigationDestination(icon: Icon(Icons.home), label: lang.home),
                NavigationDestination(
                  icon: Icon(Icons.miscellaneous_services),
                  label: lang.service,
                ),
                NavigationDestination(
                  icon: Icon(Icons.calendar_today_outlined),
                  label: lang.booking,
                ),
                NavigationDestination(
                  icon: Icon(Icons.person_2),
                  label: lang.profile,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
