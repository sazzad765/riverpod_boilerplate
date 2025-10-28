import 'package:json_annotation/json_annotation.dart';

part 'booking_req.g.dart';

@JsonSerializable()
class BookingReq {
  @JsonKey(name: "service_id")
  final String? serviceId;
  @JsonKey(name: "price")
  final String? price;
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
  final String? createdBy;
  @JsonKey(name: "updated_by")
  final String? updatedBy;

  BookingReq({
    this.serviceId,
    this.price,
    this.discountAmount,
    this.netAmount,
    this.scheduleTime,
    this.bookingDate,
    this.mobileNo,
    this.notes,
    this.status,
    this.createdBy,
    this.updatedBy,
  });

  factory BookingReq.fromJson(Map<String, dynamic> json) =>
      _$BookingReqFromJson(json);

  Map<String, dynamic> toJson() => _$BookingReqToJson(this);
}
