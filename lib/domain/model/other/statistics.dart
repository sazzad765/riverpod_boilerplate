import 'package:json_annotation/json_annotation.dart';

part 'statistics.g.dart';

@JsonSerializable()
class Statistics {
  @JsonKey(name: "total_bookings")
  final int? totalBookings;
  @JsonKey(name: "confirmed_bookings")
  final int? confirmedBookings;
  @JsonKey(name: "pending_bookings")
  final int? pendingBookings;
  @JsonKey(name: "cancelled_bookings")
  final int? cancelledBookings;

  Statistics({
    this.totalBookings,
    this.confirmedBookings,
    this.pendingBookings,
    this.cancelledBookings,
  });

  factory Statistics.fromJson(Map<String, dynamic> json) =>
      _$StatisticsFromJson(json);

  Map<String, dynamic> toJson() => _$StatisticsToJson(this);
}
