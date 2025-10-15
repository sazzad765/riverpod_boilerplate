import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart'; // Required for ScrollDirection
import 'package:provider/provider.dart';
import 'package:service_app/domain/model/service/service_response.dart';
import 'package:service_app/l10n/app_localizations.dart';
import 'package:service_app/presentation/screen/service_companys/provider/service_provider.dart';
import 'package:service_app/presentation/screen/sub_service/widget/sub_category_item.dart';
import 'package:service_app/presentation/utils/app_route/app_route.dart';
import 'package:service_app/presentation/utils/app_route/app_route.gr.dart';
import 'package:service_app/presentation/utils/extension/color_extension.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';
import 'package:service_app/presentation/widget/custom_app_bar.dart';
import 'package:service_app/presentation/widget/custom_card.dart';
import 'package:service_app/presentation/widget/loading.dart';

@RoutePage()
class SubServiceScreen extends StatefulWidget {
  const SubServiceScreen({super.key, this.id});

  final int? id;

  @override
  State<SubServiceScreen> createState() => _SubServiceScreenState();
}

class _SubServiceScreenState extends State<SubServiceScreen> {
  Future? _future;
  final TextEditingController _textController = TextEditingController();

  late ScrollController _scrollController;
  bool _isSearchCardVisible = true;
  static const double _searchCardVisibilityThreshold = 50.0;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_scrollListener);
    _future = context.read<ServiceProvider>().getSubCategory(
      categoryId: widget.id,
    );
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
    final theme = Theme.of(context);
    final lang = AppLocalizations.of(context)!;

    final provider = Provider.of<ServiceProvider>(context);
    final list = provider.searchSubCategory(_textController.text);

    return Scaffold(
      appBar: CustomAppBar(title: lang.service),
      body: Container(
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: AppColors.appGradient,
            // Ensure AppColors.appGradient is defined
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: const EdgeInsets.fromLTRB(16.0, 0, 16.0, 16.0),
        // Adjust top padding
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
                  ? Padding(
                      // Add padding here to be consistent with body padding
                      padding: const EdgeInsets.only(top: 16.0),
                      child: searchCard(theme),
                    )
                  : const SizedBox(key: ValueKey('searchCardHidden')),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: CustomCard(
                backgroundColor: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16.0,
                        vertical: 24.0,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.miscellaneous_services_outlined,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Available Service', // Consider localizing this
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: FutureBuilder(
                        future: _future,
                        builder: (context, asyncSnapshot) {
                          if (asyncSnapshot.connectionState ==
                              ConnectionState.waiting) {
                            return Loading();
                          }
                          return ListView.builder(
                            controller: _scrollController,
                            itemCount: list.length,
                            itemBuilder: (context, index) {
                              final item = list[index];
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 16.0),
                                child: SubCategoryItem(
                                  iconData: item.icon ?? '',
                                  title: item.name ?? '',
                                  description: '',
                                  isFavorite: false,
                                  backgroundColor:
                                      item.color?.hexToColor ??
                                      AppColors.primary,
                                  // Example color
                                  onTap: () {
                                    context.router.push(
                                      ServiceCompaniesRoute(
                                        id: item.id ?? 0,
                                        title: item.name ?? '',
                                      ),
                                    );
                                  },
                                  onFavoriteTap: () {},
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget searchCard(ThemeData theme) => Card(
    key: const ValueKey('searchCardVisible'), // Key for AnimatedSwitcher
    elevation: 3.0,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
    child: Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        children: [
          Row(
            children: [
              Icon(
                Icons.search_rounded,
                color: theme.colorScheme.primary,
                size: 26,
              ),
              const SizedBox(width: 10),
              Text(
                'Search Service',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _textController,
            decoration: InputDecoration(
              hintText: 'E.g., "Kitchen Cleaning", "Pipe Repair"',
              prefixIcon: Icon(
                Icons.tune_rounded,
                color: theme.colorScheme.outline,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: theme.colorScheme.surfaceVariant.withOpacity(0.4),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 0,
              ),
            ),
            onChanged: (value) {
              setState(() {});
            },
          ),
        ],
      ),
    ),
  );
}
