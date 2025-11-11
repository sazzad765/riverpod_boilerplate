import 'package:json_annotation/json_annotation.dart';

part 'promotion.g.dart';

@JsonSerializable()
class Promotion {
  @JsonKey(name: "id")
  final int? id;
  @JsonKey(name: "title")
  final String? title;
  @JsonKey(name: "subtitle")
  final String? subtitle;
  @JsonKey(name: "subtext")
  final String? subtext;
  @JsonKey(name: "percentage")
  final int? percentage;
  @JsonKey(name: "max_amount")
  final int? maxAmount;
  @JsonKey(name: "expired_at")
  final DateTime? expiredAt;
  @JsonKey(name: "is_active")
  final bool? isActive;
  @JsonKey(name: "created_at")
  final DateTime? createdAt;
  @JsonKey(name: "updated_at")
  final DateTime? updatedAt;

  Promotion({
    this.id,
    this.title,
    this.subtitle,
    this.subtext,
    this.percentage,
    this.maxAmount,
    this.expiredAt,
    this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory Promotion.fromJson(Map<String, dynamic> json) =>
      _$PromotionFromJson(json);

  Map<String, dynamic> toJson() => _$PromotionToJson(this);
}
