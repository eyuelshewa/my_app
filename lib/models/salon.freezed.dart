// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'salon.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Salon {

 int get id; String get name; String? get description; String? get address; double? get latitude; double? get longitude;@JsonKey(name: 'image_url') String? get imageUrl; double get rating;@JsonKey(name: 'created_at') DateTime? get createdAt;
/// Create a copy of Salon
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SalonCopyWith<Salon> get copyWith => _$SalonCopyWithImpl<Salon>(this as Salon, _$identity);

  /// Serializes this Salon to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Salon&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.address, address) || other.address == address)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,address,latitude,longitude,imageUrl,rating,createdAt);

@override
String toString() {
  return 'Salon(id: $id, name: $name, description: $description, address: $address, latitude: $latitude, longitude: $longitude, imageUrl: $imageUrl, rating: $rating, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $SalonCopyWith<$Res>  {
  factory $SalonCopyWith(Salon value, $Res Function(Salon) _then) = _$SalonCopyWithImpl;
@useResult
$Res call({
 int id, String name, String? description, String? address, double? latitude, double? longitude,@JsonKey(name: 'image_url') String? imageUrl, double rating,@JsonKey(name: 'created_at') DateTime? createdAt
});




}
/// @nodoc
class _$SalonCopyWithImpl<$Res>
    implements $SalonCopyWith<$Res> {
  _$SalonCopyWithImpl(this._self, this._then);

  final Salon _self;
  final $Res Function(Salon) _then;

/// Create a copy of Salon
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? address = freezed,Object? latitude = freezed,Object? longitude = freezed,Object? imageUrl = freezed,Object? rating = null,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Salon].
extension SalonPatterns on Salon {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Salon value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Salon() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Salon value)  $default,){
final _that = this;
switch (_that) {
case _Salon():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Salon value)?  $default,){
final _that = this;
switch (_that) {
case _Salon() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String? description,  String? address,  double? latitude,  double? longitude, @JsonKey(name: 'image_url')  String? imageUrl,  double rating, @JsonKey(name: 'created_at')  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Salon() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.address,_that.latitude,_that.longitude,_that.imageUrl,_that.rating,_that.createdAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String? description,  String? address,  double? latitude,  double? longitude, @JsonKey(name: 'image_url')  String? imageUrl,  double rating, @JsonKey(name: 'created_at')  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _Salon():
return $default(_that.id,_that.name,_that.description,_that.address,_that.latitude,_that.longitude,_that.imageUrl,_that.rating,_that.createdAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String? description,  String? address,  double? latitude,  double? longitude, @JsonKey(name: 'image_url')  String? imageUrl,  double rating, @JsonKey(name: 'created_at')  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _Salon() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.address,_that.latitude,_that.longitude,_that.imageUrl,_that.rating,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Salon implements Salon {
  const _Salon({required this.id, required this.name, this.description, this.address, this.latitude, this.longitude, @JsonKey(name: 'image_url') this.imageUrl, this.rating = 0.0, @JsonKey(name: 'created_at') this.createdAt});
  factory _Salon.fromJson(Map<String, dynamic> json) => _$SalonFromJson(json);

@override final  int id;
@override final  String name;
@override final  String? description;
@override final  String? address;
@override final  double? latitude;
@override final  double? longitude;
@override@JsonKey(name: 'image_url') final  String? imageUrl;
@override@JsonKey() final  double rating;
@override@JsonKey(name: 'created_at') final  DateTime? createdAt;

/// Create a copy of Salon
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SalonCopyWith<_Salon> get copyWith => __$SalonCopyWithImpl<_Salon>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SalonToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Salon&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.address, address) || other.address == address)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,address,latitude,longitude,imageUrl,rating,createdAt);

@override
String toString() {
  return 'Salon(id: $id, name: $name, description: $description, address: $address, latitude: $latitude, longitude: $longitude, imageUrl: $imageUrl, rating: $rating, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$SalonCopyWith<$Res> implements $SalonCopyWith<$Res> {
  factory _$SalonCopyWith(_Salon value, $Res Function(_Salon) _then) = __$SalonCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String? description, String? address, double? latitude, double? longitude,@JsonKey(name: 'image_url') String? imageUrl, double rating,@JsonKey(name: 'created_at') DateTime? createdAt
});




}
/// @nodoc
class __$SalonCopyWithImpl<$Res>
    implements _$SalonCopyWith<$Res> {
  __$SalonCopyWithImpl(this._self, this._then);

  final _Salon _self;
  final $Res Function(_Salon) _then;

/// Create a copy of Salon
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? address = freezed,Object? latitude = freezed,Object? longitude = freezed,Object? imageUrl = freezed,Object? rating = null,Object? createdAt = freezed,}) {
  return _then(_Salon(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
