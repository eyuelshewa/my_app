import 'package:freezed_annotation/freezed_annotation.dart';
import 'service.dart';
import 'stylist.dart';

part 'booking_service.freezed.dart';
part 'booking_service.g.dart';

@freezed
abstract class BookingService with _$BookingService {
  @JsonSerializable(explicitToJson: true)
  const factory BookingService({
    required int id,
    @JsonKey(name: 'booking_id') required int bookingId,
    @JsonKey(name: 'service_id') required int serviceId,
    @JsonKey(name: 'stylist_id') int? stylistId,
    required double price,
    Service? service,
    Stylist? stylist,
  }) = _BookingService;

  factory BookingService.fromJson(Map<String, dynamic> json) => _$BookingServiceFromJson(json);
}
