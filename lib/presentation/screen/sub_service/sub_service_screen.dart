import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:service_app/l10n/app_localizations.dart';
import 'package:service_app/presentation/screen/favorites/provider/bookmark_notifier.dart';
import 'package:service_app/presentation/screen/service_companys/provider/service_notifier.dart';
import 'package:service_app/presentation/screen/service_companys/provider/service_state.dart';
import 'package:service_app/presentation/screen/sub_service/widget/sub_category_item.dart';
import 'package:service_app/presentation/utils/app_route/app_route.gr.dart';
import 'package:service_app/presentation/utils/extension/color_extension.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';
import 'package:service_app/presentation/widget/custom_app_bar.dart';
import 'package:service_app/presentation/widget/custom_card.dart';
import 'package:service_app/presentation/widget/empty_state.dart';
import 'package:service_app/presentation/widget/loading.dart';

@RoutePage()
class SubServiceScreen extends ConsumerStatefulWidget {
  const SubServiceScreen({super.key, this.id});

  final int? id;

  @override
  ConsumerState<SubServiceScreen> createState() => _SubServiceScreenState();
}

class _SubServiceScreenState extends ConsumerState<SubServiceScreen> {
  final _scrollController = ScrollController();
  final TextEditingController _textController = TextEditingController();
  bool _isSearchCardVisible = true;

  @override
  void initState() {
    super.initState();
    // Add listener to scroll controller
    _scrollController.addListener(_onScroll);
    // Fetch initial data
    Future.microtask(() {
      ref.read(serviceProvider.notifier).resetSubCategoryPage();
      ref.read(serviceProvider.notifier).getSubCategory(categoryId: widget.id);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom) {
      ref.read(serviceProvider.notifier).getSubCategory(categoryId: widget.id);
    }

    if (!_scrollController.hasClients) return;

    final offset = _scrollController.offset;
    final direction = _scrollController.position.userScrollDirection;

    bool newIsSearchCardVisible = _isSearchCardVisible;

    if (offset <= 0) {
      newIsSearchCardVisible = true;
    } else if (direction == ScrollDirection.reverse) {
      if (offset > 50) {
        newIsSearchCardVisible = false;
      }
    }

    if (_isSearchCardVisible != newIsSearchCardVisible) {
      setState(() {
        _isSearchCardVisible = newIsSearchCardVisible;
      });
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  Future<void> _onRefresh() async {
    await ref.read(serviceProvider.notifier).resetSubCategoryPage();
    await ref
        .read(serviceProvider.notifier)
        .getSubCategory(categoryId: widget.id);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final lang = AppLocalizations.of(context)!;
    final state = ref.watch(serviceProvider);

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        appBar: CustomAppBar(title: lang.service),
        body: Container(
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: AppColors.appGradient,
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          padding: const EdgeInsets.fromLTRB(16.0, 0, 16.0, 16.0),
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
                        child: searchCard(theme, lang),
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
                        padding: const EdgeInsets.all(16.0),
                        child: Text(
                          lang.availableServices,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Expanded(
                        child: RefreshIndicator(
                          onRefresh: _onRefresh,
                          child: _buildBody(state, lang),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget searchCard(ThemeData theme, AppLocalizations lang) => Card(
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
                lang.searchService,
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

  Widget _buildBody(ServiceState state, AppLocalizations lang) {
    if (state.subCategoryList.isEmpty && state.isSubCategoryLoading) {
      return const Center(child: Loading());
    }

    if (state.subCategoryList.isEmpty) {
      return EmptyState();
    }

    if (state.errorMessage != null && !state.isSubCategoryLoading) {
      return Center(child: Text(state.errorMessage!));
    }

    return ListView.builder(
      controller: _scrollController,
      itemCount:
          state.subCategoryList.length + (state.subCategoryHasNextPage ? 1 : 0),
      itemBuilder: (context, index) {
        if (index >= state.subCategoryList.length) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 20.0),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        final item = state.subCategoryList[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 16.0),
          child: SubCategoryItem(
            iconData: item.icon ?? '',
            title: item.name ?? '',
            description: lang.tabToViewAvailableCompanies,
            isFavorite: item.isBookmarked == 1,
            backgroundColor: item.color?.hexToColor ?? AppColors.primary,
            onTap: () {
              context.router.push(
                ServiceCompaniesRoute(id: item.id ?? 0, title: item.name ?? ''),
              );
            },
            onFavoriteTap: () {
              ref
                  .read(bookmarkProvider.notifier)
                  .addBookmarkSubCategory(item.id!);
            },
          ),
        );
      },
    );
  }
}
