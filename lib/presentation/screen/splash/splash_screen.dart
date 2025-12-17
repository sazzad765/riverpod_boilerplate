import 'package:auto_route/auto_route.dart';
import 'package:service_app/presentation/screen/auth/provider/auth_notifier.dart';
import 'package:service_app/presentation/utils/app_route/app_route.gr.dart';
import 'package:service_app/presentation/utils/extension/context_extension.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

@RoutePage()
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;

  void navigateToMain() async {
    await Future.delayed(Duration(seconds: 2));
    // await ref.read(mainProvider.notifier).getProfile();
    ref.read(authProvider.notifier).checkLogin();

    if (mounted) {
      final isLoggedIn = ref.read(authProvider).isLoggedIn;
      if (isLoggedIn) {
        context.router.pushAndPopUntil(
          MainRoute(),
          predicate: (route) => false,
        );
      } else {
        context.router.pushAndPopUntil(
          LoginRoute(),
          predicate: (route) => false,
        );
      }
    }
  }

  @override
  void initState() {
    super.initState();

    SystemChannels.textInput.invokeMethod('TextInput.hide');

    navigateToMain();

    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.5,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _opacityAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white, elevation: 0),
      body: Stack(
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 90),
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _scaleAnimation.value,
                    child: Opacity(
                      opacity: _opacityAnimation.value,
                      child: child,
                    ),
                  );
                },
                child: Container(
                  height: 180,
                  width: 180,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Icon(
                    Icons.rocket_launch,
                    size: 100,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
          ),
          const Positioned(
            bottom: 16,
            right: 0,
            left: 0,
            child: Center(child: CircularProgressIndicator()),
          ),
        ],
      ),
    );
  }
}
