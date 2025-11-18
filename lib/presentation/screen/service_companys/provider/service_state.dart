import 'package:collection/collection.dart';
import 'package:service_app/domain/model/category/sub_category.dart';
import 'package:service_app/domain/model/service/service_response.dart';

class ServiceState {
  const ServiceState({
    this.subCategoryList = const [],
    this.isSubCategoryLoading = false,
    this.subCategoryPage = 1,
    this.subCategoryHasNextPage = true,
    this.serviceList = const [],
    this.isServiceLoading = false,
    this.servicePage = 1,
    this.serviceHasNextPage = true,
    this.errorMessage,
  });

  final List<SubCategory> subCategoryList;
  final bool isSubCategoryLoading;
  final int subCategoryPage;
  final bool subCategoryHasNextPage;

  final List<ServiceResponse> serviceList;
  final bool isServiceLoading;
  final int servicePage;
  final bool serviceHasNextPage;

  final String? errorMessage;

  ServiceState copyWith({
    List<SubCategory>? subCategoryList,
    bool? isSubCategoryLoading,
    int? subCategoryPage,
    bool? subCategoryHasNextPage,
    List<ServiceResponse>? serviceList,
    bool? isServiceLoading,
    int? servicePage,
    bool? serviceHasNextPage,
    String? errorMessage,
    bool clearError = false,
  }) {
    return ServiceState(
      subCategoryList: subCategoryList ?? this.subCategoryList,
      isSubCategoryLoading: isSubCategoryLoading ?? this.isSubCategoryLoading,
      subCategoryPage: subCategoryPage ?? this.subCategoryPage,
      subCategoryHasNextPage:
          subCategoryHasNextPage ?? this.subCategoryHasNextPage,
      serviceList: serviceList ?? this.serviceList,
      isServiceLoading: isServiceLoading ?? this.isServiceLoading,
      servicePage: servicePage ?? this.servicePage,
      serviceHasNextPage: serviceHasNextPage ?? this.serviceHasNextPage,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }

  ServiceResponse? getServiceById(int id) {
    return serviceList.firstWhereOrNull((service) => service.id == id);
  }

  List<SubCategory> searchSubCategory(String query) {
    if (query.isEmpty) return subCategoryList;

    return subCategoryList
        .where(
          (subCategory) =>
              _subCategoryMatchesQuery(subCategory, query.toLowerCase()),
        )
        .toList();
  }

  bool _subCategoryMatchesQuery(
    SubCategory subCategory,
    String lowerCaseQuery,
  ) {
    final name = subCategory.name;
    if (name == null) {
      return false;
    }
    return name.toLowerCase().contains(lowerCaseQuery);
  }
}
