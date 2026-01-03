import 'package:freezed_annotation/freezed_annotation.dart';
import 'profile.dart';

part 'stylist.freezed.dart';
part 'stylist.g.dart';

@freezed
abstract class Stylist with _$Stylist {
  @JsonSerializable(explicitToJson: true)
  const factory Stylist({
    required int id,
    @JsonKey(name: 'profile_id') required String profileId,
    @JsonKey(name: 'salon_id') int? salonId,
    String? bio,
    @Default([]) List<String> specialties,
    @Default(0.0) double rating,
    @JsonKey(name: 'is_available') @Default(true) bool isAvailable,
    Profile? profile,
  }) = _Stylist;

  factory Stylist.fromJson(Map<String, dynamic> json) => _$StylistFromJson(json);
}
