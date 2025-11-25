import 'package:json_annotation/json_annotation.dart';

part 'sub_category.g.dart';

@JsonSerializable()
class SubCategory {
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
  @JsonKey(name: "category_id")
  final int? categoryId;
  @JsonKey(name: "status")
  final String? status;
  @JsonKey(name: "created_by")
  final int? createdBy;
  @JsonKey(name: "updated_by")
  final int? updatedBy;
  @JsonKey(name: "created_at")
  final DateTime? createdAt;
  @JsonKey(name: "updated_at")
  final DateTime? updatedAt;
  @JsonKey(name: "category")
  final Category? category;
  @JsonKey(name: "is_bookmarked")
  final int? isBookmarked;

  SubCategory({
    this.id,
    this.name,
    this.icon,
    this.color,
    this.slug,
    this.categoryId,
    this.status,
    this.createdBy,
    this.updatedBy,
    this.createdAt,
    this.updatedAt,
    this.category,
    this.isBookmarked,

  });

  factory SubCategory.fromJson(Map<String, dynamic> json) =>
      _$SubCategoryFromJson(json);

  Map<String, dynamic> toJson() => _$SubCategoryToJson(this);
}

@JsonSerializable()
class Category {
  @JsonKey(name: "id")
  final int? id;
  @JsonKey(name: "name")
  final String? name;

  Category({this.id, this.name});

  factory Category.fromJson(Map<String, dynamic> json) =>
      _$CategoryFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryToJson(this);
}
