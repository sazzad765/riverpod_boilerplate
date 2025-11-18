import 'package:flutter/cupertino.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:service_app/domain/model/base_response.dart';
import 'package:service_app/domain/repository/other_repository.dart';
import 'package:service_app/domain/repository/service_repository.dart';
import 'package:service_app/injection_container.dart';
import 'package:service_app/presentation/screen/favorites/provider/bookmark_state.dart';
import 'package:service_app/presentation/screen/home/provider/home_state.dart';

part 'bookmark_notifier.g.dart';

@Riverpod()
class BookmarkNotifier extends _$BookmarkNotifier {
  @override
  BookmarkState build() {
    return const BookmarkState();
  }

  Future<BaseResponse> getServiceBookmarks() async {
    state = state.copyWith(isLoadingService: true);

    final repository = getIt.get<OtherRepository>();
    final result = await repository.getServiceBookmarks();

    state = state.copyWith(
      serviceBookmarkList: result.data ?? [],
      isLoadingService: false,
    );

    return result;
  }

  Future<BaseResponse> getSubCategoryBookmarks() async {
    state = state.copyWith(isLoadingSubCategory: true);
    final repository = getIt.get<OtherRepository>();
    final result = await repository.getSubCategoryBookmarks();

    state = state.copyWith(
      subCategoryBookmarkList: result.data ?? [],
      isLoadingSubCategory: false,
    );

    return result;
  }

  Future<BaseResponse> addBookmarkService(int id) async {
    state = state.copyWith(actionLoading: true);
    final repository = getIt.get<OtherRepository>();
    final result = await repository.addBookmark(type: 'service', id: id);

    state = state.copyWith(actionLoading: false);

    return result;
  }

  Future<BaseResponse> addBookmarkSubCategory(int id) async {
    state = state.copyWith(actionLoading: true);
    final repository = getIt.get<OtherRepository>();
    final result = await repository.addBookmark(type: 'subcategory', id: id);

    state = state.copyWith(actionLoading: false);

    return result;
  }

  Future<BaseResponse> removeBookmark(int id) async {
    state = state.copyWith(actionLoading: true);
    final repository = getIt.get<OtherRepository>();
    final result = await repository.deleteBookmark(id);

    state = state.copyWith(actionLoading: false);

    return result;
  }
}
