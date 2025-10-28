// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BookingReq _$BookingReqFromJson(Map<String, dynamic> json) => BookingReq(
  serviceId: json['service_id'] as String?,
  price: json['price'] as String?,
  discountAmount: json['discount_amount'] as String?,
  netAmount: json['net_amount'] as String?,
  scheduleTime: json['schedule_time'] as String?,
  bookingDate: json['booking_date'] == null
      ? null
      : DateTime.parse(json['booking_date'] as String),
  mobileNo: json['mobile_no'] as String?,
  notes: json['notes'] as String?,
  status: json['status'] as String?,
  createdBy: json['created_by'] as String?,
  updatedBy: json['updated_by'] as String?,
);

Map<String, dynamic> _$BookingReqToJson(BookingReq instance) =>
    <String, dynamic>{
      'service_id': instance.serviceId,
      'price': instance.price,
      'discount_amount': instance.discountAmount,
      'net_amount': instance.netAmount,
      'schedule_time': instance.scheduleTime,
      'booking_date': instance.bookingDate?.toIso8601String(),
      'mobile_no': instance.mobileNo,
      'notes': instance.notes,
      'status': instance.status,
      'created_by': instance.createdBy,
      'updated_by': instance.updatedBy,
    };
