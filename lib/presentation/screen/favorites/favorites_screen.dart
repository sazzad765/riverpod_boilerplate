import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:service_app/presentation/screen/favorites/widget/favorite_company_card.dart';
import 'package:service_app/presentation/screen/favorites/widget/favorite_service_card.dart';
import 'package:service_app/presentation/screen/favorites/widget/filter_item.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';
import 'package:service_app/presentation/widget/custom_app_bar.dart';

@RoutePage()
class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  bool _isService = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Favorites'),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: AppColors.appGradient,
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    FilterItem(
                      onTap: () {
                        setState(() {
                          _isService = true;
                        });
                      },
                      icon: Icons.favorite_border_outlined,
                      title: 'Favorite Service',
                      count: 2,
                      isSelected: _isService,
                    ),
                    SizedBox(width: 16),
                    FilterItem(
                      onTap: () {
                        setState(() {
                          _isService = false;
                        });
                      },
                      icon: Icons.business,
                      title: 'Favorite Companies',
                      count: 0,
                      isSelected: !_isService,
                    ),
                  ],
                ),
              ),
            ),
            _isService
                ? Expanded(
                    child: ListView.builder(
                      itemCount: 10,
                      itemBuilder: (context, index) => FavoriteServiceCard(),
                    ),
                  )
                : Expanded(
                    child: ListView.builder(
                      itemCount: 10,
                      itemBuilder: (context, index) => FavoriteCompanyCard(),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
