import 'package:service_app/domain/model/category/service_category.dart';

class HomeState {
  final List<ServiceCategory> categoryList;
  final bool isLoading;

  const HomeState({
    this.categoryList = const [],
    this.isLoading = false,
  });

  HomeState copyWith({
    List<ServiceCategory>? categoryList,
    bool? isLoading,
  }) {
    return HomeState(
      categoryList: categoryList ?? this.categoryList,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
