// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bookmark_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BookmarkResponse<T> _$BookmarkResponseFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) => BookmarkResponse<T>(
  id: (json['id'] as num?)?.toInt(),
  userId: (json['user_id'] as num?)?.toInt(),
  bookmarkableId: (json['bookmarkable_id'] as num?)?.toInt(),
  type: json['type'] as String?,
  bookmarkable: _$nullableGenericFromJson(json['bookmarkable'], fromJsonT),
);

Map<String, dynamic> _$BookmarkResponseToJson<T>(
  BookmarkResponse<T> instance,
  Object? Function(T value) toJsonT,
) => <String, dynamic>{
  'id': instance.id,
  'user_id': instance.userId,
  'bookmarkable_id': instance.bookmarkableId,
  'type': instance.type,
  'bookmarkable': _$nullableGenericToJson(instance.bookmarkable, toJsonT),
};

T? _$nullableGenericFromJson<T>(
  Object? input,
  T Function(Object? json) fromJson,
) => input == null ? null : fromJson(input);

Object? _$nullableGenericToJson<T>(
  T? input,
  Object? Function(T value) toJson,
) => input == null ? null : toJson(input);
