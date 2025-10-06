import 'package:json_annotation/json_annotation.dart';

part 'base_response.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class BaseResponse<T> {
  BaseResponse({
    this.data,
    this.success = false,
    this.message = '',
    this.errors,
  });

  @JsonKey(name: 'data')
  T? data;
  String message;
  bool success;
  Map<String, List<String>>? errors;

  String get error => errors != null
      ? errors!.isNotEmpty
            ? errors!.values.map((e) => e.join(',')).join('\n')
            : message
      : message;

  /// Generated factory constructor
  factory BaseResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) => _$BaseResponseFromJson(json, fromJsonT);

  factory BaseResponse.fromError(Map<String, dynamic> json) {
    Map<String, List<String>>? errorsMap;
    if (json['errors'] is Map<String, dynamic>) {
      errorsMap = (json['errors'] as Map<String, dynamic>).map(
        (key, value) => MapEntry(
          key,
          (value as List<dynamic>).map((item) => item.toString()).toList(),
        ),
      );
    }

    return BaseResponse(
      success: false,
      message: json['message'] as String? ?? 'An unknown error occurred.',
      errors: errorsMap,
      data: null,
    );
  }

  /// Generated toJson
  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$BaseResponseToJson(this, toJsonT);
}
