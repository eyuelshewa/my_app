// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stylist.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Stylist _$StylistFromJson(Map<String, dynamic> json) => _Stylist(
  id: (json['id'] as num).toInt(),
  profileId: json['profile_id'] as String,
  bio: json['bio'] as String?,
  specialties:
      (json['specialties'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
  isAvailable: json['is_available'] as bool? ?? true,
  profile: json['profile'] == null
      ? null
      : Profile.fromJson(json['profile'] as Map<String, dynamic>),
);

Map<String, dynamic> _$StylistToJson(_Stylist instance) => <String, dynamic>{
  'id': instance.id,
  'profile_id': instance.profileId,
  'bio': instance.bio,
  'specialties': instance.specialties,
  'rating': instance.rating,
  'is_available': instance.isAvailable,
  'profile': instance.profile,
};
