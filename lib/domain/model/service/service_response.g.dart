// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ServiceResponse _$ServiceResponseFromJson(Map<String, dynamic> json) =>
    ServiceResponse(
      id: (json['id'] as num?)?.toInt(),
      title: json['title'] as String?,
      slug: json['slug'] as String?,
      description: json['description'] as String?,
      duration: json['duration'] as String?,
      providerId: (json['provider_id'] as num?)?.toInt(),
      bannerImage: json['banner_image'] as String?,
      location: json['location'] as String?,
      isVerified: (json['is_verified'] as num?)?.toInt(),
      contactNo: json['contact_no'] as String?,
      price: json['price'] as String?,
      currency: json['currency'] as String?,
      note: json['note'] as String?,
      discountId: json['discount_id'],
      subCategoryId: (json['sub_category_id'] as num?)?.toInt(),
      status: json['status'] as String?,
      createdBy: (json['created_by'] as num?)?.toInt(),
      updatedBy: (json['updated_by'] as num?)?.toInt(),
      deletedAt: json['deleted_at'],
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
      provider: json['provider'] == null
          ? null
          : ServiceCompany.fromJson(json['provider'] as Map<String, dynamic>),
      images: json['images'] as List<dynamic>?,
      isBookmarked: (json['is_bookmarked'] as num?)?.toInt(),
      ratingsCount: (json['ratings_count'] as num?)?.toInt(),
      avgRating: json['avg_rating'] as String?,
      ratings: (json['ratings'] as List<dynamic>?)
          ?.map((e) => Rating.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ServiceResponseToJson(ServiceResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'slug': instance.slug,
      'description': instance.description,
      'duration': instance.duration,
      'is_verified': instance.isVerified,
      'provider_id': instance.providerId,
      'banner_image': instance.bannerImage,
      'is_bookmarked': instance.isBookmarked,
      'location': instance.location,
      'contact_no': instance.contactNo,
      'price': instance.price,
      'currency': instance.currency,
      'ratings_count': instance.ratingsCount,
      'avg_rating': instance.avgRating,
      'note': instance.note,
      'discount_id': instance.discountId,
      'sub_category_id': instance.subCategoryId,
      'status': instance.status,
      'created_by': instance.createdBy,
      'updated_by': instance.updatedBy,
      'deleted_at': instance.deletedAt,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
      'provider': instance.provider,
      'images': instance.images,
      'ratings': instance.ratings,
    };

ServiceCompany _$ServiceCompanyFromJson(Map<String, dynamic> json) =>
    ServiceCompany(
      id: (json['id'] as num?)?.toInt(),
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      email: json['email'] as String?,
      profilePicture: json['profile_picture'] as String?,
      companyName: json['company_name'] as String?,
      businessLicense: json['business_license'] as String?,
      experience: json['experience'] as String?,
      certifications: json['certifications'] as String?,
    );

Map<String, dynamic> _$ServiceCompanyToJson(ServiceCompany instance) =>
    <String, dynamic>{
      'id': instance.id,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'email': instance.email,
      'profile_picture': instance.profilePicture,
      'company_name': instance.companyName,
      'business_license': instance.businessLicense,
      'experience': instance.experience,
      'certifications': instance.certifications,
    };
