// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Service _$ServiceFromJson(Map<String, dynamic> json) => _Service(
  id: (json['id'] as num).toInt(),
  salonId: (json['salon_id'] as num?)?.toInt(),
  categoryId: (json['category_id'] as num?)?.toInt(),
  name: json['name'] as String,
  description: json['description'] as String?,
  price: (json['price'] as num).toDouble(),
  durationMinutes: (json['duration_minutes'] as num).toInt(),
  imageUrl: json['image_url'] as String?,
);

Map<String, dynamic> _$ServiceToJson(_Service instance) => <String, dynamic>{
  'id': instance.id,
  'salon_id': instance.salonId,
  'category_id': instance.categoryId,
  'name': instance.name,
  'description': instance.description,
  'price': instance.price,
  'duration_minutes': instance.durationMinutes,
  'image_url': instance.imageUrl,
};
