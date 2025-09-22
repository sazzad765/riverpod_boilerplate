import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart'; // Required for ScrollDirection
import 'package:service_app/l10n/app_localizations.dart';
import 'package:service_app/presentation/screen/sub_service/widget/sub_category_item.dart';
import 'package:service_app/presentation/utils/app_route/app_route.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';
import 'package:service_app/presentation/widget/custom_app_bar.dart';
import 'package:service_app/presentation/widget/custom_card.dart';

@RoutePage()
class SubServiceScreen extends StatefulWidget {
  const SubServiceScreen({super.key, this.id});

  final int? id;

  @override
  State<SubServiceScreen> createState() => _SubServiceScreenState();
}

class _SubServiceScreenState extends State<SubServiceScreen> {
  final List<Map<String, dynamic>> _sampleSubCategories = const [
    // ... your sample data remains here ...
    {
      'icon': Icons.cleaning_services_rounded,
      'title': 'Deep Home Cleaning',
      'description':
          'Comprehensive cleaning for your entire home, top to bottom.',
      'isFavorite': true,
    },
    {
      'icon': Icons.iron_outlined,
      'title': 'Laundry & Ironing Express',
      'description': 'Quick wash, dry, and professional ironing services.',
      'isFavorite': false,
    },
    {
      'icon': Icons.plumbing_rounded,
      'title': 'Emergency Plumbing Fix',
      'description':
          'Urgent repairs for leaks, clogs, and other plumbing issues.',
      'isFavorite': false,
    },
    {
      'icon': Icons.plumbing_rounded,
      'title': 'Emergency Plumbing Fix',
      'description':
          'Urgent repairs for leaks, clogs, and other plumbing issues.',
      'isFavorite': false,
    },
    {
      'icon': Icons.plumbing_rounded,
      'title': 'Emergency Plumbing Fix',
      'description':
          'Urgent repairs for leaks, clogs, and other plumbing issues.',
      'isFavorite': false,
    },
    {
      'icon': Icons.electrical_services_rounded,
      'title': 'Electrical Wiring Check',
      'description': 'Inspection and repair of home electrical systems.',
      'isFavorite': true,
    },
    {
      'icon': Icons.carpenter_outlined,
      'title': 'Custom Furniture Assembly',
      'description': 'Professional assembly for all types of furniture.',
      'isFavorite': false,
    },
    {
      'icon': Icons.carpenter_outlined,
      'title': 'Custom Furniture Assembly',
      'description': 'Professional assembly for all types of furniture.',
      'isFavorite': false,
    },
    {
      'icon': Icons.carpenter_outlined,
      'title': 'Custom Furniture Assembly',
      'description': 'Professional assembly for all types of furniture.',
      'isFavorite': false,
    },
    {
      'icon': Icons.carpenter_outlined,
      'title': 'Custom Furniture Assembly',
      'description': 'Professional assembly for all types of furniture.',
      'isFavorite': false,
    },
    {
      'icon': Icons.carpenter_outlined,
      'title': 'Custom Furniture Assembly',
      'description': 'Professional assembly for all types of furniture.',
      'isFavorite': false,
    },
  ];

  late ScrollController _scrollController;
  bool _isSearchCardVisible = true;
  static const double _searchCardVisibilityThreshold =
      50.0; // Pixels to scroll before hiding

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
    final theme = Theme.of(context);
    final lang = AppLocalizations.of(context)!;

    // The Search Card Widget
    Widget searchCard = Card(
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
                // TODO: Implement search logic
                print('Search query: $value');
              },
            ),
          ],
        ),
      ),
    );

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
                      child: searchCard,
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
                      child: ListView.builder(
                        controller: _scrollController, // Attach controller
                        itemCount: _sampleSubCategories.length,
                        itemBuilder: (context, index) {
                          final item = _sampleSubCategories[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16.0),
                            child: SubCategoryItem(
                              iconData: item['icon'] as IconData,
                              title: item['title'] as String,
                              description: item['description'] as String,
                              isFavorite: item['isFavorite'] as bool,
                              backgroundColor: const Color(0xFF055BAF),
                              // Example color
                              onTap: () {
                                context.router.pushPath(
                                  AppRouter.serviceCompanies,
                                );
                              },
                              onFavoriteTap: () {},
                            ),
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
}
