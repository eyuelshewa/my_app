import 'package:freezed_annotation/freezed_annotation.dart';
import 'service.dart';
import 'stylist.dart';

part 'booking.freezed.dart';
part 'booking.g.dart';

@freezed
abstract class Booking with _$Booking {
  const factory Booking({
    required int id,
    @JsonKey(name: 'customer_id') required String customerId,
    @JsonKey(name: 'stylist_id') required int stylistId,
    @JsonKey(name: 'service_id') required int serviceId,
    @JsonKey(name: 'appointment_time') required DateTime appointmentTime,
    @Default('pending') String status,
    @JsonKey(name: 'total_price') required double totalPrice,
    String? notes,
    Service? service,
    Stylist? stylist,
  }) = _Booking;

  factory Booking.fromJson(Map<String, dynamic> json) => _$BookingFromJson(json);
}
