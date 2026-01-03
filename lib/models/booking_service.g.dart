// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_service.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BookingService _$BookingServiceFromJson(Map<String, dynamic> json) =>
    _BookingService(
      id: (json['id'] as num).toInt(),
      bookingId: (json['booking_id'] as num).toInt(),
      serviceId: (json['service_id'] as num).toInt(),
      stylistId: (json['stylist_id'] as num?)?.toInt(),
      price: (json['price'] as num).toDouble(),
      service: json['service'] == null
          ? null
          : Service.fromJson(json['service'] as Map<String, dynamic>),
      stylist: json['stylist'] == null
          ? null
          : Stylist.fromJson(json['stylist'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$BookingServiceToJson(_BookingService instance) =>
    <String, dynamic>{
      'id': instance.id,
      'booking_id': instance.bookingId,
      'service_id': instance.serviceId,
      'stylist_id': instance.stylistId,
      'price': instance.price,
      'service': instance.service?.toJson(),
      'stylist': instance.stylist?.toJson(),
    };
