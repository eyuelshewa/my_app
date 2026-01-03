// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stylist.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Stylist {

 int get id;@JsonKey(name: 'profile_id') String get profileId;@JsonKey(name: 'salon_id') int? get salonId; String? get bio; List<String> get specialties; double get rating;@JsonKey(name: 'is_available') bool get isAvailable; Profile? get profile;
/// Create a copy of Stylist
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StylistCopyWith<Stylist> get copyWith => _$StylistCopyWithImpl<Stylist>(this as Stylist, _$identity);

  /// Serializes this Stylist to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Stylist&&(identical(other.id, id) || other.id == id)&&(identical(other.profileId, profileId) || other.profileId == profileId)&&(identical(other.salonId, salonId) || other.salonId == salonId)&&(identical(other.bio, bio) || other.bio == bio)&&const DeepCollectionEquality().equals(other.specialties, specialties)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.isAvailable, isAvailable) || other.isAvailable == isAvailable)&&(identical(other.profile, profile) || other.profile == profile));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,profileId,salonId,bio,const DeepCollectionEquality().hash(specialties),rating,isAvailable,profile);

@override
String toString() {
  return 'Stylist(id: $id, profileId: $profileId, salonId: $salonId, bio: $bio, specialties: $specialties, rating: $rating, isAvailable: $isAvailable, profile: $profile)';
}


}

/// @nodoc
abstract mixin class $StylistCopyWith<$Res>  {
  factory $StylistCopyWith(Stylist value, $Res Function(Stylist) _then) = _$StylistCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'profile_id') String profileId,@JsonKey(name: 'salon_id') int? salonId, String? bio, List<String> specialties, double rating,@JsonKey(name: 'is_available') bool isAvailable, Profile? profile
});


$ProfileCopyWith<$Res>? get profile;

}
/// @nodoc
class _$StylistCopyWithImpl<$Res>
    implements $StylistCopyWith<$Res> {
  _$StylistCopyWithImpl(this._self, this._then);

  final Stylist _self;
  final $Res Function(Stylist) _then;

/// Create a copy of Stylist
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? profileId = null,Object? salonId = freezed,Object? bio = freezed,Object? specialties = null,Object? rating = null,Object? isAvailable = null,Object? profile = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,profileId: null == profileId ? _self.profileId : profileId // ignore: cast_nullable_to_non_nullable
as String,salonId: freezed == salonId ? _self.salonId : salonId // ignore: cast_nullable_to_non_nullable
as int?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,specialties: null == specialties ? _self.specialties : specialties // ignore: cast_nullable_to_non_nullable
as List<String>,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,isAvailable: null == isAvailable ? _self.isAvailable : isAvailable // ignore: cast_nullable_to_non_nullable
as bool,profile: freezed == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as Profile?,
  ));
}
/// Create a copy of Stylist
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileCopyWith<$Res>? get profile {
    if (_self.profile == null) {
    return null;
  }

  return $ProfileCopyWith<$Res>(_self.profile!, (value) {
    return _then(_self.copyWith(profile: value));
  });
}
}


/// Adds pattern-matching-related methods to [Stylist].
extension StylistPatterns on Stylist {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Stylist value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Stylist() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Stylist value)  $default,){
final _that = this;
switch (_that) {
case _Stylist():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Stylist value)?  $default,){
final _that = this;
switch (_that) {
case _Stylist() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'profile_id')  String profileId, @JsonKey(name: 'salon_id')  int? salonId,  String? bio,  List<String> specialties,  double rating, @JsonKey(name: 'is_available')  bool isAvailable,  Profile? profile)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Stylist() when $default != null:
return $default(_that.id,_that.profileId,_that.salonId,_that.bio,_that.specialties,_that.rating,_that.isAvailable,_that.profile);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'profile_id')  String profileId, @JsonKey(name: 'salon_id')  int? salonId,  String? bio,  List<String> specialties,  double rating, @JsonKey(name: 'is_available')  bool isAvailable,  Profile? profile)  $default,) {final _that = this;
switch (_that) {
case _Stylist():
return $default(_that.id,_that.profileId,_that.salonId,_that.bio,_that.specialties,_that.rating,_that.isAvailable,_that.profile);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'profile_id')  String profileId, @JsonKey(name: 'salon_id')  int? salonId,  String? bio,  List<String> specialties,  double rating, @JsonKey(name: 'is_available')  bool isAvailable,  Profile? profile)?  $default,) {final _that = this;
switch (_that) {
case _Stylist() when $default != null:
return $default(_that.id,_that.profileId,_that.salonId,_that.bio,_that.specialties,_that.rating,_that.isAvailable,_that.profile);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _Stylist implements Stylist {
  const _Stylist({required this.id, @JsonKey(name: 'profile_id') required this.profileId, @JsonKey(name: 'salon_id') this.salonId, this.bio, final  List<String> specialties = const [], this.rating = 0.0, @JsonKey(name: 'is_available') this.isAvailable = true, this.profile}): _specialties = specialties;
  factory _Stylist.fromJson(Map<String, dynamic> json) => _$StylistFromJson(json);

@override final  int id;
@override@JsonKey(name: 'profile_id') final  String profileId;
@override@JsonKey(name: 'salon_id') final  int? salonId;
@override final  String? bio;
 final  List<String> _specialties;
@override@JsonKey() List<String> get specialties {
  if (_specialties is EqualUnmodifiableListView) return _specialties;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_specialties);
}

@override@JsonKey() final  double rating;
@override@JsonKey(name: 'is_available') final  bool isAvailable;
@override final  Profile? profile;

/// Create a copy of Stylist
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StylistCopyWith<_Stylist> get copyWith => __$StylistCopyWithImpl<_Stylist>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StylistToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Stylist&&(identical(other.id, id) || other.id == id)&&(identical(other.profileId, profileId) || other.profileId == profileId)&&(identical(other.salonId, salonId) || other.salonId == salonId)&&(identical(other.bio, bio) || other.bio == bio)&&const DeepCollectionEquality().equals(other._specialties, _specialties)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.isAvailable, isAvailable) || other.isAvailable == isAvailable)&&(identical(other.profile, profile) || other.profile == profile));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,profileId,salonId,bio,const DeepCollectionEquality().hash(_specialties),rating,isAvailable,profile);

@override
String toString() {
  return 'Stylist(id: $id, profileId: $profileId, salonId: $salonId, bio: $bio, specialties: $specialties, rating: $rating, isAvailable: $isAvailable, profile: $profile)';
}


}

/// @nodoc
abstract mixin class _$StylistCopyWith<$Res> implements $StylistCopyWith<$Res> {
  factory _$StylistCopyWith(_Stylist value, $Res Function(_Stylist) _then) = __$StylistCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'profile_id') String profileId,@JsonKey(name: 'salon_id') int? salonId, String? bio, List<String> specialties, double rating,@JsonKey(name: 'is_available') bool isAvailable, Profile? profile
});


@override $ProfileCopyWith<$Res>? get profile;

}
/// @nodoc
class __$StylistCopyWithImpl<$Res>
    implements _$StylistCopyWith<$Res> {
  __$StylistCopyWithImpl(this._self, this._then);

  final _Stylist _self;
  final $Res Function(_Stylist) _then;

/// Create a copy of Stylist
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? profileId = null,Object? salonId = freezed,Object? bio = freezed,Object? specialties = null,Object? rating = null,Object? isAvailable = null,Object? profile = freezed,}) {
  return _then(_Stylist(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,profileId: null == profileId ? _self.profileId : profileId // ignore: cast_nullable_to_non_nullable
as String,salonId: freezed == salonId ? _self.salonId : salonId // ignore: cast_nullable_to_non_nullable
as int?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,specialties: null == specialties ? _self._specialties : specialties // ignore: cast_nullable_to_non_nullable
as List<String>,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,isAvailable: null == isAvailable ? _self.isAvailable : isAvailable // ignore: cast_nullable_to_non_nullable
as bool,profile: freezed == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as Profile?,
  ));
}

/// Create a copy of Stylist
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileCopyWith<$Res>? get profile {
    if (_self.profile == null) {
    return null;
  }

  return $ProfileCopyWith<$Res>(_self.profile!, (value) {
    return _then(_self.copyWith(profile: value));
  });
}
}

// dart format on
