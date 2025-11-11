// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'statistics.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Statistics _$StatisticsFromJson(Map<String, dynamic> json) => Statistics(
  totalBookings: (json['total_bookings'] as num?)?.toInt(),
  confirmedBookings: (json['confirmed_bookings'] as num?)?.toInt(),
  pendingBookings: (json['pending_bookings'] as num?)?.toInt(),
  cancelledBookings: (json['cancelled_bookings'] as num?)?.toInt(),
);

Map<String, dynamic> _$StatisticsToJson(Statistics instance) =>
    <String, dynamic>{
      'total_bookings': instance.totalBookings,
      'confirmed_bookings': instance.confirmedBookings,
      'pending_bookings': instance.pendingBookings,
      'cancelled_bookings': instance.cancelledBookings,
    };
