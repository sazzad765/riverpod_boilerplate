import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:service_app/l10n/app_localizations.dart';
import 'package:service_app/presentation/screen/service_companys/provider/service_notifier.dart';
import 'package:service_app/presentation/screen/service_companys/widget/service_company_item.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';
import 'package:service_app/presentation/widget/custom_app_bar.dart';
import 'package:service_app/presentation/widget/custom_card.dart';
import 'package:service_app/presentation/widget/empty_state.dart';
import 'package:service_app/presentation/widget/loading.dart';

@RoutePage()
class ServiceCompaniesScreen extends ConsumerStatefulWidget {
  const ServiceCompaniesScreen({
    super.key,
    required this.id,
    required this.title,
  });

  final int id;
  final String title;

  @override
  ConsumerState<ServiceCompaniesScreen> createState() =>
      _ServiceCompaniesScreenState();
}

class _ServiceCompaniesScreenState
    extends ConsumerState<ServiceCompaniesScreen> {
  Future? _future;
  late ScrollController _scrollController;
  bool _isSearchCardVisible = true;
  static const double _searchCardVisibilityThreshold = 40.0;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_scrollListener);
    _future = ref.read(serviceProvider.notifier).getService(id: widget.id);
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
    final provider = ref.watch(serviceProvider);
    final companies = provider.serviceList;
    final lang = AppLocalizations.of(context)!;

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        appBar: CustomAppBar(title: widget.title),
        body: Container(
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: AppColors.appGradient,
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: FutureBuilder(
            future: _future,
            builder: (context, asyncSnapshot) {
              if (asyncSnapshot.connectionState == ConnectionState.waiting) {
                return Loading();
              }
              if (companies.isEmpty) {
                return EmptyState(title: lang.noCompanyAvailable);
              }
              return Column(
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    transitionBuilder:
                        (Widget child, Animation<double> animation) {
                          return SizeTransition(
                            axisAlignment: -1.0,
                            // Ensures it animates from/to the top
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
                                '${companies.length} ${lang.companiesAvailable}',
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
                      itemCount: companies.length,
                      itemBuilder: (context, index) {
                        final item = companies[index];
                        return ServiceCompanyItem(item: item);
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
