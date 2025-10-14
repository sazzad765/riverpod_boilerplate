import 'package:flutter/foundation.dart';
import 'package:service_app/domain/model/base_response.dart';
import 'package:service_app/domain/model/category/service_category.dart';
import 'package:service_app/domain/repository/service_repository.dart';
import 'package:service_app/injection_container.dart';

class HomeProvider extends ChangeNotifier {
  List<ServiceCategory> _categoryList = [];

  List<ServiceCategory> get categoryList => _categoryList;

  Future<BaseResponse> getCategory() async {
    final useCase = getIt.get<ServiceRepository>();
    final result = await useCase.getCategory();
    _categoryList = result.data?.data ?? [];
    notifyListeners();
    return result;
  }
}
