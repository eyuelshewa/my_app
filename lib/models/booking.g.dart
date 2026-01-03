// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Booking _$BookingFromJson(Map<String, dynamic> json) => _Booking(
  id: (json['id'] as num).toInt(),
  customerId: json['customer_id'] as String,
  salonId: (json['salon_id'] as num).toInt(),
  appointmentTime: DateTime.parse(json['appointment_time'] as String),
  status: json['status'] as String? ?? 'pending',
  totalPrice: (json['total_price'] as num).toDouble(),
  bookingFee: (json['booking_fee'] as num?)?.toDouble() ?? 0.0,
  promoCode: json['promo_code'] as String?,
  notes: json['notes'] as String?,
  salon: json['salon'] == null
      ? null
      : Salon.fromJson(json['salon'] as Map<String, dynamic>),
  services:
      (json['services'] as List<dynamic>?)
          ?.map((e) => BookingService.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$BookingToJson(_Booking instance) => <String, dynamic>{
  'id': instance.id,
  'customer_id': instance.customerId,
  'salon_id': instance.salonId,
  'appointment_time': instance.appointmentTime.toIso8601String(),
  'status': instance.status,
  'total_price': instance.totalPrice,
  'booking_fee': instance.bookingFee,
  'promo_code': instance.promoCode,
  'notes': instance.notes,
  'salon': instance.salon?.toJson(),
  'services': instance.services.map((e) => e.toJson()).toList(),
};
