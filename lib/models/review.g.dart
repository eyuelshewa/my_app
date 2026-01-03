// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Review _$ReviewFromJson(Map<String, dynamic> json) => _Review(
  id: (json['id'] as num).toInt(),
  bookingId: (json['booking_id'] as num).toInt(),
  customerId: json['customer_id'] as String,
  salonId: (json['salon_id'] as num).toInt(),
  rating: (json['rating'] as num).toInt(),
  comment: json['comment'] as String?,
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
  customer: json['customer'] == null
      ? null
      : Profile.fromJson(json['customer'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ReviewToJson(_Review instance) => <String, dynamic>{
  'id': instance.id,
  'booking_id': instance.bookingId,
  'customer_id': instance.customerId,
  'salon_id': instance.salonId,
  'rating': instance.rating,
  'comment': instance.comment,
  'created_at': instance.createdAt?.toIso8601String(),
  'customer': instance.customer?.toJson(),
};
