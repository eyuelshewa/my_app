// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Booking _$BookingFromJson(Map<String, dynamic> json) => _Booking(
  id: (json['id'] as num).toInt(),
  customerId: json['customer_id'] as String,
  stylistId: (json['stylist_id'] as num).toInt(),
  serviceId: (json['service_id'] as num).toInt(),
  appointmentTime: DateTime.parse(json['appointment_time'] as String),
  status: json['status'] as String? ?? 'pending',
  totalPrice: (json['total_price'] as num).toDouble(),
  notes: json['notes'] as String?,
  service: json['service'] == null
      ? null
      : Service.fromJson(json['service'] as Map<String, dynamic>),
  stylist: json['stylist'] == null
      ? null
      : Stylist.fromJson(json['stylist'] as Map<String, dynamic>),
);

Map<String, dynamic> _$BookingToJson(_Booking instance) => <String, dynamic>{
  'id': instance.id,
  'customer_id': instance.customerId,
  'stylist_id': instance.stylistId,
  'service_id': instance.serviceId,
  'appointment_time': instance.appointmentTime.toIso8601String(),
  'status': instance.status,
  'total_price': instance.totalPrice,
  'notes': instance.notes,
  'service': instance.service,
  'stylist': instance.stylist,
};
