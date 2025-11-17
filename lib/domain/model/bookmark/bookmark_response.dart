import 'package:json_annotation/json_annotation.dart';

part 'bookmark_response.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class BookmarkResponse<T> {
  @JsonKey(name: "id")
  final int? id;
  @JsonKey(name: "user_id")
  final int? userId;
  @JsonKey(name: "bookmarkable_id")
  final int? bookmarkableId;
  @JsonKey(name: "type")
  final String? type;
  @JsonKey(name: "bookmarkable")
  final T? bookmarkable;

  BookmarkResponse({
    this.id,
    this.userId,
    this.bookmarkableId,
    this.type,
    this.bookmarkable,
  });

  factory BookmarkResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) => _$BookmarkResponseFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$BookmarkResponseToJson(this, toJsonT);
}
