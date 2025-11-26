import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:service_app/domain/model/base_response.dart';
import 'package:service_app/domain/repository/other_repository.dart';
import 'package:service_app/injection_container.dart';
import 'package:service_app/presentation/screen/favorites/provider/bookmark_state.dart';
import 'package:service_app/presentation/screen/service_companys/provider/service_notifier.dart';

part 'bookmark_notifier.g.dart';

@Riverpod(keepAlive: true)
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
    if (result.status == true) {
      ref.read(serviceProvider.notifier).updateServiceFavStatue(id, true);
    }

    state = state.copyWith(actionLoading: false);

    return result;
  }

  Future<BaseResponse> addBookmarkSubCategory(int id) async {
    state = state.copyWith(actionLoading: true);
    final repository = getIt.get<OtherRepository>();
    final result = await repository.addBookmark(type: 'subcategory', id: id);

    if (result.status == true) {
      ref.read(serviceProvider.notifier).updateSubCategoryFavStatue(id, true);
    }

    state = state.copyWith(actionLoading: false);

    return result;
  }

  Future<BaseResponse> removeBookmark(int id, bool isService) async {
    state = state.copyWith(actionLoading: true);
    final repository = getIt.get<OtherRepository>();
    final result = await repository.deleteBookmark(id);

    if (result.status) {
      if (isService) {
        final updatedList = state.serviceBookmarkList
            .where((element) => element.id != id)
            .toList();
        state = state.copyWith(serviceBookmarkList: updatedList);
      } else {
        final updatedList = state.subCategoryBookmarkList
            .where((element) => element.id != id)
            .toList();
        state = state.copyWith(subCategoryBookmarkList: updatedList);
      }
    }

    state = state.copyWith(actionLoading: false);

    return result;
  }
}
