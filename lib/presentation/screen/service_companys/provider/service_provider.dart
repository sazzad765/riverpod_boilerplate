import 'package:flutter/foundation.dart';
import 'package:service_app/domain/model/base_response.dart';
import 'package:service_app/domain/model/category/sub_category.dart';
import 'package:service_app/domain/model/service/service_response.dart';
import 'package:service_app/domain/repository/service_repository.dart';
import 'package:service_app/injection_container.dart';

class ServiceProvider extends ChangeNotifier {
  List<SubCategory> _subCategoryList = [];

  List<SubCategory> get subCategoryList => _subCategoryList;

  List<ServiceResponse> _subServiceList = [];

  List<ServiceResponse> get subServiceList => _subServiceList;

  Future<BaseResponse> getSubCategory({int? categoryId}) async {
    final useCase = getIt.get<ServiceRepository>();
    final result = await useCase.getSubCategory(categoryId: categoryId);
    _subCategoryList = result.data?.data ?? [];
    notifyListeners();
    return result;
  }

  Future<BaseResponse> getService({int? id}) async {
    final useCase = getIt.get<ServiceRepository>();
    final result = await useCase.getService(subCatId: id);
    _subServiceList = result.data?.data ?? [];
    notifyListeners();
    return result;
  }
}
