// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rating.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Rating _$RatingFromJson(Map<String, dynamic> json) => Rating(
  id: (json['id'] as num?)?.toInt(),
  bookingId: (json['booking_id'] as num?)?.toInt(),
  rating: json['rating'] as String?,
  comment: json['comment'] as String?,
);

Map<String, dynamic> _$RatingToJson(Rating instance) => <String, dynamic>{
  'id': instance.id,
  'booking_id': instance.bookingId,
  'rating': instance.rating,
  'comment': instance.comment,
};
