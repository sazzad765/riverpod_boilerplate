// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Booking _$BookingFromJson(Map<String, dynamic> json) => Booking(
  id: (json['id'] as num?)?.toInt(),
  serviceId: Booking._serviceIdFromJson(json['service_id']),
  providerId: (json['provider_id'] as num?)?.toInt(),
  subCategoryId: (json['sub_category_id'] as num?)?.toInt(),
  promotionId: json['promotion_id'],
  price: json['price'] as String?,
  currency: json['currency'] as String?,
  discountAmount: json['discount_amount'] as String?,
  netAmount: json['net_amount'] as String?,
  scheduleTime: json['schedule_time'] as String?,
  bookingDate: json['booking_date'] == null
      ? null
      : DateTime.parse(json['booking_date'] as String),
  mobileNo: json['mobile_no'] as String?,
  notes: json['notes'] as String?,
  status: json['status'] as String?,
  createdBy: (json['created_by'] as num?)?.toInt(),
  updatedBy: (json['updated_by'] as num?)?.toInt(),
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
  updatedAt: json['updated_at'] == null
      ? null
      : DateTime.parse(json['updated_at'] as String),
  service: json['service'] == null
      ? null
      : Service.fromJson(json['service'] as Map<String, dynamic>),
  provider: json['provider'] == null
      ? null
      : Customer.fromJson(json['provider'] as Map<String, dynamic>),
  subCategory: json['sub_category'] == null
      ? null
      : SubCategory.fromJson(json['sub_category'] as Map<String, dynamic>),
  customer: json['customer'] == null
      ? null
      : Customer.fromJson(json['customer'] as Map<String, dynamic>),
  rating: json['rating'] == null
      ? null
      : Rating.fromJson(json['rating'] as Map<String, dynamic>),
);

Map<String, dynamic> _$BookingToJson(Booking instance) => <String, dynamic>{
  'id': instance.id,
  'service_id': instance.serviceId,
  'provider_id': instance.providerId,
  'sub_category_id': instance.subCategoryId,
  'promotion_id': instance.promotionId,
  'price': instance.price,
  'currency': instance.currency,
  'discount_amount': instance.discountAmount,
  'net_amount': instance.netAmount,
  'schedule_time': instance.scheduleTime,
  'booking_date': instance.bookingDate?.toIso8601String(),
  'mobile_no': instance.mobileNo,
  'notes': instance.notes,
  'status': instance.status,
  'created_by': instance.createdBy,
  'updated_by': instance.updatedBy,
  'created_at': instance.createdAt?.toIso8601String(),
  'updated_at': instance.updatedAt?.toIso8601String(),
  'service': instance.service,
  'provider': instance.provider,
  'sub_category': instance.subCategory,
  'customer': instance.customer,
  'rating': instance.rating,
};

Customer _$CustomerFromJson(Map<String, dynamic> json) => Customer(
  id: (json['id'] as num?)?.toInt(),
  firstName: json['first_name'] as String?,
  lastName: json['last_name'] as String?,
  email: json['email'] as String?,
  profilePicture: json['profile_picture'] as String?,
);

Map<String, dynamic> _$CustomerToJson(Customer instance) => <String, dynamic>{
  'id': instance.id,
  'first_name': instance.firstName,
  'last_name': instance.lastName,
  'email': instance.email,
  'profile_picture': instance.profilePicture,
};

Service _$ServiceFromJson(Map<String, dynamic> json) => Service(
  id: (json['id'] as num?)?.toInt(),
  title: json['title'] as String?,
  duration: json['duration'] as String?,
  bannerImage: json['banner_image'] as String?,
  price: json['price'] as String?,
);

Map<String, dynamic> _$ServiceToJson(Service instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'duration': instance.duration,
  'banner_image': instance.bannerImage,
  'price': instance.price,
};
