import 'package:freezed_annotation/freezed_annotation.dart';
import 'salon.dart';
import 'booking_service.dart';

part 'booking.freezed.dart';
part 'booking.g.dart';

@freezed
abstract class Booking with _$Booking {
  @JsonSerializable(explicitToJson: true)
  const factory Booking({
    required int id,
    @JsonKey(name: 'customer_id') required String customerId,
    @JsonKey(name: 'salon_id') required int salonId,
    @JsonKey(name: 'appointment_time') required DateTime appointmentTime,
    @Default('pending') String status,
    @JsonKey(name: 'total_price') required double totalPrice,
    @JsonKey(name: 'booking_fee') @Default(0.0) double bookingFee,
    @JsonKey(name: 'promo_code') String? promoCode,
    String? notes,
    Salon? salon,
    @Default([]) List<BookingService> services,
  }) = _Booking;

  factory Booking.fromJson(Map<String, dynamic> json) => _$BookingFromJson(json);
}
