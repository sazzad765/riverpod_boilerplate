import 'package:json_annotation/json_annotation.dart';

part 'base_response.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class BaseResponse<T> {
  BaseResponse({
    this.data,
    this.success = false,
    this.message = '',
  });

  @JsonKey(name: 'data')
  T? data;
  String message;
  bool success;

  /// Generated factory constructor
  factory BaseResponse.fromJson(
      Map<String, dynamic> json,
      T Function(Object? json) fromJsonT,
      ) => _$BaseResponseFromJson(json, fromJsonT);

  /// Generated toJson
  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$BaseResponseToJson(this, toJsonT);
}
