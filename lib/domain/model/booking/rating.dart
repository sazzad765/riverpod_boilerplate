import 'package:json_annotation/json_annotation.dart';

part 'rating.g.dart';

@JsonSerializable()
class Rating {
  @JsonKey(name: "id")
  final int? id;
  @JsonKey(name: "booking_id")
  final int? bookingId;
  @JsonKey(name: "rating")
  final String? rating;
  @JsonKey(name: "comment")
  final String? comment;

  Rating({this.id, this.bookingId, this.rating, this.comment});

  factory Rating.fromJson(Map<String, dynamic> json) => _$RatingFromJson(json);

  Map<String, dynamic> toJson() => _$RatingToJson(this);
}
