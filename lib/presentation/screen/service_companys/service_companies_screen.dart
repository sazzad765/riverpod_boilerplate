import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:service_app/presentation/screen/service_companys/widget/service_company_item.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';
import 'package:service_app/presentation/widget/custom_app_bar.dart';
import 'package:service_app/presentation/widget/custom_card.dart';

@RoutePage()
class ServiceCompaniesScreen extends StatefulWidget {
  const ServiceCompaniesScreen({super.key});

  @override
  State<ServiceCompaniesScreen> createState() => _ServiceCompaniesScreenState();
}

class _ServiceCompaniesScreenState extends State<ServiceCompaniesScreen> {
  late ScrollController _scrollController;
  bool _isSearchCardVisible = true;
  static const double _searchCardVisibilityThreshold = 40.0;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_scrollListener);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollListener() {
    if (!_scrollController.hasClients) return;

    final offset = _scrollController.offset;
    final direction = _scrollController.position.userScrollDirection;

    bool newIsSearchCardVisible = _isSearchCardVisible;

    if (offset <= 0) {
      newIsSearchCardVisible = true;
    } else if (direction == ScrollDirection.reverse) {
      if (offset > _searchCardVisibilityThreshold) {
        newIsSearchCardVisible = false;
      }
    }

    if (_isSearchCardVisible != newIsSearchCardVisible) {
      setState(() {
        _isSearchCardVisible = newIsSearchCardVisible;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: CustomAppBar(title: 'House Cleaning'),
      body: Container(
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: AppColors.appGradient,
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (Widget child, Animation<double> animation) {
                return SizeTransition(
                  axisAlignment: -1.0, // Ensures it animates from/to the top
                  sizeFactor: animation,
                  child: child,
                );
              },
              child: _isSearchCardVisible
                  ? SizedBox(
                      width: double.infinity,
                      child: CustomCard(
                        backgroundColor: AppColors.primary.withValues(
                          alpha: .07,
                        ),
                        margin: EdgeInsets.all(16),
                        padding: EdgeInsets.all(16),
                        child: Text(
                          '5 Companies available',
                          textAlign: TextAlign.center,
                          style: textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    )
                  : const SizedBox(key: ValueKey('searchCardHidden')),
            ),

            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
                itemCount: 5,
                itemBuilder: (context, index) {
                  return ServiceCompanyItem();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
