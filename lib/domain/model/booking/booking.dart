import 'package:json_annotation/json_annotation.dart';
import 'package:service_app/domain/model/booking/rating.dart';

import 'package:service_app/domain/model/category/sub_category.dart';

part 'booking.g.dart';

@JsonSerializable()
class Booking {
  @JsonKey(name: "id")
  final int? id;
  @JsonKey(name: "service_id", fromJson: _serviceIdFromJson)
  final int? serviceId;
  @JsonKey(name: "provider_id")
  final int? providerId;
  @JsonKey(name: "sub_category_id")
  final int? subCategoryId;
  @JsonKey(name: "promotion_id")
  final dynamic promotionId;
  @JsonKey(name: "price")
  final String? price;
  @JsonKey(name: "currency")
  final String? currency;
  @JsonKey(name: "discount_amount")
  final String? discountAmount;
  @JsonKey(name: "net_amount")
  final String? netAmount;
  @JsonKey(name: "schedule_time")
  final String? scheduleTime;
  @JsonKey(name: "booking_date")
  final DateTime? bookingDate;
  @JsonKey(name: "mobile_no")
  final String? mobileNo;
  @JsonKey(name: "notes")
  final String? notes;
  @JsonKey(name: "status")
  final String? status;
  @JsonKey(name: "created_by")
  final int? createdBy;
  @JsonKey(name: "updated_by")
  final int? updatedBy;
  @JsonKey(name: "created_at")
  final DateTime? createdAt;
  @JsonKey(name: "updated_at")
  final DateTime? updatedAt;
  @JsonKey(name: "service")
  final Service? service;
  @JsonKey(name: "provider")
  final Customer? provider;
  @JsonKey(name: "sub_category")
  final SubCategory? subCategory;
  @JsonKey(name: "customer")
  final Customer? customer;
  @JsonKey(name: "rating")
  final Rating? rating;

  Booking({
    this.id,
    this.serviceId,
    this.providerId,
    this.subCategoryId,
    this.promotionId,
    this.price,
    this.currency,
    this.discountAmount,
    this.netAmount,
    this.scheduleTime,
    this.bookingDate,
    this.mobileNo,
    this.notes,
    this.status,
    this.createdBy,
    this.updatedBy,
    this.createdAt,
    this.updatedAt,
    this.service,
    this.provider,
    this.subCategory,
    this.customer,
    this.rating,

  });

  Booking copyWith({
    int? id,
    int? serviceId,
    int? providerId,
    int? subCategoryId,
    dynamic promotionId,
    String? price,
    String? currency,
    String? discountAmount,
    String? netAmount,
    String? scheduleTime,
    DateTime? bookingDate,
    String? mobileNo,
    String? notes,
    String? status,
    int? createdBy,
    int? updatedBy,
    DateTime? createdAt,
    DateTime? updatedAt,
    Service? service,
    Customer? provider,
    SubCategory? subCategory,
    Customer? customer,
    Rating? rating,

  }) =>
      Booking(
        id: id ?? this.id,
        serviceId: serviceId ?? this.serviceId,
        providerId: providerId ?? this.providerId,
        subCategoryId: subCategoryId ?? this.subCategoryId,
        promotionId: promotionId ?? this.promotionId,
        price: price ?? this.price,
        currency: currency ?? this.currency,
        discountAmount: discountAmount ?? this.discountAmount,
        netAmount: netAmount ?? this.netAmount,
        scheduleTime: scheduleTime ?? this.scheduleTime,
        bookingDate: bookingDate ?? this.bookingDate,
        mobileNo: mobileNo ?? this.mobileNo,
        notes: notes ?? this.notes,
        status: status ?? this.status,
        createdBy: createdBy ?? this.createdBy,
        updatedBy: updatedBy ?? this.updatedBy,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        service: service ?? this.service,
        provider: provider ?? this.provider,
        subCategory: subCategory ?? this.subCategory,
        customer: customer ?? this.customer,
        rating: rating ?? this.rating,

      );

  static int _serviceIdFromJson(dynamic value) {
    if (value is int) return value;
    return int.tryParse(value) ?? 0;
  }

  factory Booking.fromJson(Map<String, dynamic> json) =>
      _$BookingFromJson(json);

  Map<String, dynamic> toJson() => _$BookingToJson(this);
}

@JsonSerializable()
class Customer {
  @JsonKey(name: "id")
  final int? id;
  @JsonKey(name: "first_name")
  final String? firstName;
  @JsonKey(name: "last_name")
  final String? lastName;
  @JsonKey(name: "email")
  final String? email;
  @JsonKey(name: "profile_picture")
  final String? profilePicture;

  Customer({
    this.id,
    this.firstName,
    this.lastName,
    this.email,
    this.profilePicture,
  });

  factory Customer.fromJson(Map<String, dynamic> json) =>
      _$CustomerFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerToJson(this);
}

@JsonSerializable()
class Service {
  @JsonKey(name: "id")
  final int? id;
  @JsonKey(name: "title")
  final String? title;
  @JsonKey(name: "duration")
  final String? duration;
  @JsonKey(name: "banner_image")
  final String? bannerImage;
  @JsonKey(name: "price")
  final String? price;

  Service({this.id, this.title, this.duration, this.bannerImage, this.price});

  factory Service.fromJson(Map<String, dynamic> json) =>
      _$ServiceFromJson(json);

  Map<String, dynamic> toJson() => _$ServiceToJson(this);
}
