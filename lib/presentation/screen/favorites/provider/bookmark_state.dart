import 'package:service_app/domain/model/bookmark/bookmark_response.dart';
import 'package:service_app/domain/model/category/sub_category.dart';
import 'package:service_app/domain/model/service/service_response.dart';

class BookmarkState {
  final List<BookmarkResponse<ServiceResponse>> serviceBookmarkList;
  final List<BookmarkResponse<SubCategory>> subCategoryBookmarkList;
  final bool isLoadingService;
  final bool isLoadingSubCategory;
  final bool actionLoading;

  const BookmarkState({
    this.serviceBookmarkList = const [],
    this.subCategoryBookmarkList = const [],
    this.isLoadingService = false,
    this.isLoadingSubCategory = false,
    this.actionLoading = false,
  });

  BookmarkState copyWith({
    List<BookmarkResponse<ServiceResponse>>? serviceBookmarkList,
    List<BookmarkResponse<SubCategory>>? subCategoryBookmarkList,
    bool? isLoadingService,
    bool? isLoadingSubCategory,
    bool? actionLoading,
  }) {
    return BookmarkState(
      serviceBookmarkList: serviceBookmarkList ?? this.serviceBookmarkList,
      subCategoryBookmarkList:
          subCategoryBookmarkList ?? this.subCategoryBookmarkList,
      isLoadingService: isLoadingService ?? this.isLoadingService,
      isLoadingSubCategory: isLoadingSubCategory ?? this.isLoadingSubCategory,
      actionLoading: actionLoading ?? this.actionLoading,
    );
  }
}
