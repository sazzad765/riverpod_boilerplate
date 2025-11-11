import 'package:service_app/domain/model/category/service_category.dart';
import 'package:service_app/domain/model/other/promotion.dart';
import 'package:service_app/domain/model/other/statistics.dart';

class HomeState {
  final List<ServiceCategory> categoryList;
  final Promotion? promotion;
  final Statistics? statistics;
  final bool isLoading;

  const HomeState({
    this.categoryList = const [],
    this.isLoading = false,
    this.promotion,
    this.statistics,
  });

  HomeState copyWith({
    List<ServiceCategory>? categoryList,
    Promotion? promotion,
    Statistics? statistics,
    bool? isLoading,
  }) {
    return HomeState(
      categoryList: categoryList ?? this.categoryList,
      isLoading: isLoading ?? this.isLoading,
      promotion: promotion ?? this.promotion,
      statistics: statistics ?? this.statistics,
    );
  }
}
