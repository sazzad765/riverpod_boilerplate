import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:service_app/domain/model/base_response.dart';
import 'package:service_app/domain/model/category/sub_category.dart';
import 'package:service_app/domain/model/service/service_response.dart';
import 'package:service_app/domain/repository/service_repository.dart';
import 'package:service_app/injection_container.dart';
import 'package:service_app/presentation/screen/service_companys/provider/service_state.dart';

part 'service_notifier.g.dart';

@riverpod
class ServiceNotifier extends _$ServiceNotifier {
  @override
  ServiceState build() {
    return const ServiceState();
  }

  /// Get subcategories
  Future<BaseResponse> getSubCategory({int? categoryId}) async {
    final repository = getIt.get<ServiceRepository>();
    final result = await repository.getSubCategory(categoryId: categoryId);

    state = state.copyWith(subCategoryList: result.data?.data ?? []);

    return result;
  }

  /// Get services
  Future<BaseResponse> getService({int? id}) async {
    final repository = getIt.get<ServiceRepository>();
    final result = await repository.getService(subCatId: id);

    state = state.copyWith(serviceList: result.data?.data ?? []);

    return result;
  }

  /// Search subcategories
  List<SubCategory> searchSubCategory(String query) {
    if (query.isEmpty) return state.subCategoryList;

    return state.subCategoryList
        .where(
          (element) =>
              (element.name ?? '').toLowerCase().contains(query.toLowerCase()),
        )
        .toList();
  }
}
