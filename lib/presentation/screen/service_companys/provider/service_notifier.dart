import 'package:flutter/cupertino.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:service_app/domain/model/base_response.dart';
import 'package:service_app/domain/model/category/sub_category.dart';
import 'package:service_app/domain/model/pagination_response.dart';
import 'package:service_app/domain/model/service/service_response.dart';
import 'package:service_app/domain/repository/service_repository.dart';
import 'package:service_app/injection_container.dart';
import 'package:service_app/presentation/screen/service_companys/provider/service_state.dart';

part 'service_notifier.g.dart';

@Riverpod(keepAlive: true)
class ServiceNotifier extends _$ServiceNotifier {
  @override
  ServiceState build() {
    return const ServiceState();
  }

  Future<void> getSubCategory({int? categoryId}) async {
    if (state.isSubCategoryLoading || !state.subCategoryHasNextPage) return;
    state = state.copyWith(isSubCategoryLoading: true, clearError: true);

    final repository = getIt.get<ServiceRepository>();
    final result = await repository.getSubCategory(
      categoryId: categoryId,
      page: state.subCategoryPage,
    );

    if (result.status == true && result.data != null) {
      final newData = result.data!.data;
      state = state.copyWith(
        subCategoryList: [...state.subCategoryList, ...?newData],
        subCategoryPage: state.subCategoryPage + 1,
        subCategoryHasNextPage:
            state.subCategoryPage < (result.data?.lastPage ?? 1),
        isSubCategoryLoading: false,
      );
    } else {
      state = state.copyWith(
        isSubCategoryLoading: false,
        errorMessage: result.error,
      );
    }
  }

  Future<void> resetSubCategoryPage() async {
    state = state.copyWith(
      subCategoryList: [],
      subCategoryPage: 1,
      subCategoryHasNextPage: true,
      isSubCategoryLoading: false,
    );
  }

  Future<BaseResponse> getService({int? id}) async {
    final repository = getIt.get<ServiceRepository>();
    final result = await repository.getService(subCatId: id);

    state = state.copyWith(serviceList: result.data?.data ?? []);

    return result;
  }

  Future<void> resetServicePage() async {
    state = state.copyWith(
      serviceList: [],
      servicePage: 1,
      serviceHasNextPage: true,
      isServiceLoading: false,
    );
  }

  void addService(ServiceResponse service) {
    state = state.copyWith(serviceList: [...state.serviceList, service]);
  }
}
