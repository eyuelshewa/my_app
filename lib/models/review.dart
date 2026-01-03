import 'package:freezed_annotation/freezed_annotation.dart';
import 'profile.dart';

part 'review.freezed.dart';
part 'review.g.dart';

@freezed
abstract class Review with _$Review {
  @JsonSerializable(explicitToJson: true)
  const factory Review({
    required int id,
    @JsonKey(name: 'booking_id') required int bookingId,
    @JsonKey(name: 'customer_id') required String customerId,
    @JsonKey(name: 'salon_id') required int salonId,
    required int rating,
    String? comment,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    Profile? customer,
  }) = _Review;

  factory Review.fromJson(Map<String, dynamic> json) => _$ReviewFromJson(json);
}
