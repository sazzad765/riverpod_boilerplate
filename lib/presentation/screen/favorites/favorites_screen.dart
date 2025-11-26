import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:service_app/presentation/screen/favorites/provider/bookmark_notifier.dart';
import 'package:service_app/presentation/screen/favorites/widget/favorite_company_card.dart';
import 'package:service_app/presentation/screen/favorites/widget/favorite_service_card.dart';
import 'package:service_app/presentation/screen/favorites/widget/filter_item.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';
import 'package:service_app/presentation/widget/custom_app_bar.dart';
import 'package:service_app/presentation/widget/empty_state.dart';
import 'package:service_app/presentation/widget/loading.dart';

@RoutePage()
class FavoritesScreen extends ConsumerStatefulWidget {
  const FavoritesScreen({super.key});

  @override
  ConsumerState<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends ConsumerState<FavoritesScreen> {
  bool _isService = true;

  @override
  void initState() {
    Future.microtask(() {
      ref.read(bookmarkProvider.notifier).getServiceBookmarks();
      ref.read(bookmarkProvider.notifier).getSubCategoryBookmarks();
    });
    super.initState();
  }

  void removeBookmark(int id, bool isService) async {
    await ref.read(bookmarkProvider.notifier).removeBookmark(id, isService);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(bookmarkProvider);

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
                      count: state.subCategoryBookmarkList.length,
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
                      count: state.serviceBookmarkList.length,
                      isSelected: !_isService,
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (_isService) ...[
                    state.isLoadingSubCategory
                        ? Loading()
                        : state.subCategoryBookmarkList.isEmpty
                        ? EmptyState()
                        : ListView.builder(
                            itemCount: state.subCategoryBookmarkList.length,
                            itemBuilder: (context, index) {
                              final item = state.subCategoryBookmarkList[index];
                              return FavoriteServiceCard(
                                item: item.bookmarkable,
                                onRemove: () {
                                  removeBookmark(item.id!, false);
                                },
                              );
                            },
                          ),
                  ],

                  if (!_isService) ...[
                    state.isLoadingService
                        ? Loading()
                        : state.serviceBookmarkList.isEmpty
                        ? EmptyState()
                        : ListView.builder(
                            itemCount: state.serviceBookmarkList.length,
                            itemBuilder: (context, index) {
                              final item = state.serviceBookmarkList[index];
                              return FavoriteCompanyCard(
                                item: item.bookmarkable,
                                onRemove: () {
                                  removeBookmark(item.id!, true);
                                },
                              );
                            },
                          ),
                  ],

                  if (state.actionLoading) Loading(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
