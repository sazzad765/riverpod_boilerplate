import 'package:json_annotation/json_annotation.dart';

part 'service_category.g.dart';

@JsonSerializable()
class ServiceCategory {
  @JsonKey(name: "id")
  final int? id;
  @JsonKey(name: "name")
  final String? name;
  @JsonKey(name: "icon")
  final String? icon;
  @JsonKey(name: "color")
  final String? color;
  @JsonKey(name: "slug")
  final String? slug;
  @JsonKey(name: "status")
  final String? status;

  ServiceCategory({
    this.id,
    this.name,
    this.icon,
    this.color,
    this.slug,
    this.status,
  });

  factory ServiceCategory.fromJson(Map<String, dynamic> json) =>
      _$ServiceCategoryFromJson(json);

  Map<String, dynamic> toJson() => _$ServiceCategoryToJson(this);
}
