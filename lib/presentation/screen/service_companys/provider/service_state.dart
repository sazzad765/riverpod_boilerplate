import 'package:service_app/domain/model/category/sub_category.dart';
import 'package:service_app/domain/model/service/service_response.dart';

class ServiceState {
  const ServiceState({
    this.subCategoryList = const [],
    this.serviceList = const [],
  });

  final List<SubCategory> subCategoryList;
  final List<ServiceResponse> serviceList;

  ServiceState copyWith({
    List<SubCategory>? subCategoryList,
    List<ServiceResponse>? serviceList,
  }) {
    return ServiceState(
      subCategoryList: subCategoryList ?? this.subCategoryList,
      serviceList: serviceList ?? this.serviceList,
    );
  }

  ServiceResponse getServiceById(int id) {
    return serviceList.firstWhere((service) => service.id == id);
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
