import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:service_app/presentation/screen/auth/provider/auth_provider.dart';
import 'package:service_app/presentation/screen/home/widget/category_grid.dart';
import 'package:service_app/presentation/screen/home/widget/featured_card.dart';
import 'package:service_app/presentation/screen/home/widget/home_app_bar.dart';
import 'package:service_app/presentation/screen/home/widget/search_bar.dart';
import 'package:service_app/presentation/utils/extension/context_extension.dart';
import 'package:provider/provider.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';
import 'package:service_app/presentation/widget/custom_card.dart';

@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Future? _future;

  @override
  void initState() {
    context.read<AuthProvider>().checkLogin();

    _future = Future.wait([]);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              CustomCard(
                padding: EdgeInsets.all(16),
                borderRadius: 100,
                gradient: LinearGradient(colors: AppColors.gradientPrimary),

                child: Icon(
                  Icons.person_2_outlined,
                  size: 50,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 16),

              Text(
                'Welcome Sazzad',
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 24),

              const FeaturedCard(
                title: "Special Discount",
                subtitle: "Up to 40% off",
              ),
              const SizedBox(height: 24),
              Text("Categories", style: theme.textTheme.titleLarge),
              const SizedBox(height: 12),
              const CategoryGrid(),
            ],
          ),
        ),
      ),
    );
  }
}
