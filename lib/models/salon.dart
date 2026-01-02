import 'package:freezed_annotation/freezed_annotation.dart';

part 'salon.freezed.dart';
part 'salon.g.dart';

@freezed
abstract class Salon with _$Salon {
  const factory Salon({
    required int id,
    required String name,
    String? description,
    String? address,
    double? latitude,
    double? longitude,
    @JsonKey(name: 'image_url') String? imageUrl,
    @Default(0.0) double rating,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  }) = _Salon;

  factory Salon.fromJson(Map<String, dynamic> json) => _$SalonFromJson(json);
}
