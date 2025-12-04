import 'package:json_annotation/json_annotation.dart';
import 'package:service_app/domain/model/booking/rating.dart';

part 'service_response.g.dart';

@JsonSerializable()
class ServiceResponse {
  @JsonKey(name: "id")
  final int? id;
  @JsonKey(name: "title")
  final String? title;
  @JsonKey(name: "slug")
  final String? slug;
  @JsonKey(name: "description")
  final String? description;
  @JsonKey(name: "duration")
  final String? duration;
  @JsonKey(name: "is_verified")
  final int? isVerified;
  @JsonKey(name: "provider_id")
  final int? providerId;
  @JsonKey(name: "banner_image")
  final String? bannerImage;
  @JsonKey(name: "is_bookmarked")
  final int? isBookmarked;
  @JsonKey(name: "location")
  final String? location;
  @JsonKey(name: "contact_no")
  final String? contactNo;
  @JsonKey(name: "price")
  final String? price;
  @JsonKey(name: "currency")
  final String? currency;
  @JsonKey(name: "ratings_count")
  final int? ratingsCount;
  @JsonKey(name: "avg_rating")
  final String? avgRating;
  @JsonKey(name: "note")
  final String? note;
  @JsonKey(name: "discount_id")
  final dynamic discountId;
  @JsonKey(name: "sub_category_id")
  final int? subCategoryId;
  @JsonKey(name: "status")
  final String? status;
  @JsonKey(name: "created_by")
  final int? createdBy;
  @JsonKey(name: "updated_by")
  final int? updatedBy;
  @JsonKey(name: "deleted_at")
  final dynamic deletedAt;
  @JsonKey(name: "created_at")
  final DateTime? createdAt;
  @JsonKey(name: "updated_at")
  final DateTime? updatedAt;
  @JsonKey(name: "provider")
  final ServiceCompany? provider;
  @JsonKey(name: "images")
  final List<dynamic>? images;
  @JsonKey(name: "ratings")
  final List<Rating>? ratings;

  ServiceResponse({
    this.id,
    this.title,
    this.slug,
    this.description,
    this.duration,
    this.providerId,
    this.bannerImage,
    this.location,
    this.isVerified,
    this.contactNo,
    this.price,
    this.currency,
    this.note,
    this.discountId,
    this.subCategoryId,
    this.status,
    this.createdBy,
    this.updatedBy,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.provider,
    this.images,
    this.isBookmarked,
    this.ratingsCount,
    this.avgRating,
    this.ratings,
  });

  ServiceResponse copyWith({
    int? id,
    String? title,
    String? slug,
    String? description,
    String? duration,
    int? isVerified,
    int? providerId,
    String? bannerImage,
    int? isBookmarked,
    String? location,
    String? contactNo,
    String? price,
    String? currency,
    String? note,
    dynamic discountId,
    int? subCategoryId,
    String? status,
    int? createdBy,
    int? updatedBy,
    dynamic deletedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
    ServiceCompany? provider,
    List<dynamic>? images,
    int? ratingsCount,
    String? avgRating,
    List<Rating>? ratings,
  }) {
    return ServiceResponse(
      id: id ?? this.id,
      title: title ?? this.title,
      slug: slug ?? this.slug,
      description: description ?? this.description,
      duration: duration ?? this.duration,
      isVerified: isVerified ?? this.isVerified,
      providerId: providerId ?? this.providerId,
      bannerImage: bannerImage ?? this.bannerImage,
      isBookmarked: isBookmarked ?? this.isBookmarked,
      location: location ?? this.location,
      contactNo: contactNo ?? this.contactNo,
      price: price ?? this.price,
      currency: currency ?? this.currency,
      note: note ?? this.note,
      discountId: discountId ?? this.discountId,
      subCategoryId: subCategoryId ?? this.subCategoryId,
      status: status ?? this.status,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
      deletedAt: deletedAt ?? this.deletedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      provider: provider ?? this.provider,
      images: images ?? this.images,
      ratingsCount: ratingsCount ?? this.ratingsCount,
      avgRating: avgRating ?? this.avgRating,
      ratings: ratings ?? this.ratings,
    );
  }

  factory ServiceResponse.fromJson(Map<String, dynamic> json) =>
      _$ServiceResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ServiceResponseToJson(this);
}

@JsonSerializable()
class ServiceCompany {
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
  @JsonKey(name: "company_name")
  final String? companyName;
  @JsonKey(name: "business_license")
  final String? businessLicense;
  @JsonKey(name: "experience")
  final String? experience;
  @JsonKey(name: "certifications")
  final String? certifications;

  ServiceCompany({
    this.id,
    this.firstName,
    this.lastName,
    this.email,
    this.profilePicture,
    this.companyName,
    this.businessLicense,
    this.experience,
    this.certifications,
  });

  factory ServiceCompany.fromJson(Map<String, dynamic> json) =>
      _$ServiceCompanyFromJson(json);

  Map<String, dynamic> toJson() => _$ServiceCompanyToJson(this);
}
