// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Booking {

 int get id;@JsonKey(name: 'customer_id') String get customerId;@JsonKey(name: 'salon_id') int get salonId;@JsonKey(name: 'appointment_time') DateTime get appointmentTime; String get status;@JsonKey(name: 'total_price') double get totalPrice;@JsonKey(name: 'booking_fee') double get bookingFee;@JsonKey(name: 'promo_code') String? get promoCode; String? get notes; Salon? get salon; List<BookingService> get services;
/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingCopyWith<Booking> get copyWith => _$BookingCopyWithImpl<Booking>(this as Booking, _$identity);

  /// Serializes this Booking to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Booking&&(identical(other.id, id) || other.id == id)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.salonId, salonId) || other.salonId == salonId)&&(identical(other.appointmentTime, appointmentTime) || other.appointmentTime == appointmentTime)&&(identical(other.status, status) || other.status == status)&&(identical(other.totalPrice, totalPrice) || other.totalPrice == totalPrice)&&(identical(other.bookingFee, bookingFee) || other.bookingFee == bookingFee)&&(identical(other.promoCode, promoCode) || other.promoCode == promoCode)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.salon, salon) || other.salon == salon)&&const DeepCollectionEquality().equals(other.services, services));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,customerId,salonId,appointmentTime,status,totalPrice,bookingFee,promoCode,notes,salon,const DeepCollectionEquality().hash(services));

@override
String toString() {
  return 'Booking(id: $id, customerId: $customerId, salonId: $salonId, appointmentTime: $appointmentTime, status: $status, totalPrice: $totalPrice, bookingFee: $bookingFee, promoCode: $promoCode, notes: $notes, salon: $salon, services: $services)';
}


}

/// @nodoc
abstract mixin class $BookingCopyWith<$Res>  {
  factory $BookingCopyWith(Booking value, $Res Function(Booking) _then) = _$BookingCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'customer_id') String customerId,@JsonKey(name: 'salon_id') int salonId,@JsonKey(name: 'appointment_time') DateTime appointmentTime, String status,@JsonKey(name: 'total_price') double totalPrice,@JsonKey(name: 'booking_fee') double bookingFee,@JsonKey(name: 'promo_code') String? promoCode, String? notes, Salon? salon, List<BookingService> services
});


$SalonCopyWith<$Res>? get salon;

}
/// @nodoc
class _$BookingCopyWithImpl<$Res>
    implements $BookingCopyWith<$Res> {
  _$BookingCopyWithImpl(this._self, this._then);

  final Booking _self;
  final $Res Function(Booking) _then;

/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? customerId = null,Object? salonId = null,Object? appointmentTime = null,Object? status = null,Object? totalPrice = null,Object? bookingFee = null,Object? promoCode = freezed,Object? notes = freezed,Object? salon = freezed,Object? services = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,salonId: null == salonId ? _self.salonId : salonId // ignore: cast_nullable_to_non_nullable
as int,appointmentTime: null == appointmentTime ? _self.appointmentTime : appointmentTime // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,totalPrice: null == totalPrice ? _self.totalPrice : totalPrice // ignore: cast_nullable_to_non_nullable
as double,bookingFee: null == bookingFee ? _self.bookingFee : bookingFee // ignore: cast_nullable_to_non_nullable
as double,promoCode: freezed == promoCode ? _self.promoCode : promoCode // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,salon: freezed == salon ? _self.salon : salon // ignore: cast_nullable_to_non_nullable
as Salon?,services: null == services ? _self.services : services // ignore: cast_nullable_to_non_nullable
as List<BookingService>,
  ));
}
/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SalonCopyWith<$Res>? get salon {
    if (_self.salon == null) {
    return null;
  }

  return $SalonCopyWith<$Res>(_self.salon!, (value) {
    return _then(_self.copyWith(salon: value));
  });
}
}


/// Adds pattern-matching-related methods to [Booking].
extension BookingPatterns on Booking {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Booking value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Booking() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Booking value)  $default,){
final _that = this;
switch (_that) {
case _Booking():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Booking value)?  $default,){
final _that = this;
switch (_that) {
case _Booking() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'customer_id')  String customerId, @JsonKey(name: 'salon_id')  int salonId, @JsonKey(name: 'appointment_time')  DateTime appointmentTime,  String status, @JsonKey(name: 'total_price')  double totalPrice, @JsonKey(name: 'booking_fee')  double bookingFee, @JsonKey(name: 'promo_code')  String? promoCode,  String? notes,  Salon? salon,  List<BookingService> services)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Booking() when $default != null:
return $default(_that.id,_that.customerId,_that.salonId,_that.appointmentTime,_that.status,_that.totalPrice,_that.bookingFee,_that.promoCode,_that.notes,_that.salon,_that.services);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'customer_id')  String customerId, @JsonKey(name: 'salon_id')  int salonId, @JsonKey(name: 'appointment_time')  DateTime appointmentTime,  String status, @JsonKey(name: 'total_price')  double totalPrice, @JsonKey(name: 'booking_fee')  double bookingFee, @JsonKey(name: 'promo_code')  String? promoCode,  String? notes,  Salon? salon,  List<BookingService> services)  $default,) {final _that = this;
switch (_that) {
case _Booking():
return $default(_that.id,_that.customerId,_that.salonId,_that.appointmentTime,_that.status,_that.totalPrice,_that.bookingFee,_that.promoCode,_that.notes,_that.salon,_that.services);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'customer_id')  String customerId, @JsonKey(name: 'salon_id')  int salonId, @JsonKey(name: 'appointment_time')  DateTime appointmentTime,  String status, @JsonKey(name: 'total_price')  double totalPrice, @JsonKey(name: 'booking_fee')  double bookingFee, @JsonKey(name: 'promo_code')  String? promoCode,  String? notes,  Salon? salon,  List<BookingService> services)?  $default,) {final _that = this;
switch (_that) {
case _Booking() when $default != null:
return $default(_that.id,_that.customerId,_that.salonId,_that.appointmentTime,_that.status,_that.totalPrice,_that.bookingFee,_that.promoCode,_that.notes,_that.salon,_that.services);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _Booking implements Booking {
  const _Booking({required this.id, @JsonKey(name: 'customer_id') required this.customerId, @JsonKey(name: 'salon_id') required this.salonId, @JsonKey(name: 'appointment_time') required this.appointmentTime, this.status = 'pending', @JsonKey(name: 'total_price') required this.totalPrice, @JsonKey(name: 'booking_fee') this.bookingFee = 0.0, @JsonKey(name: 'promo_code') this.promoCode, this.notes, this.salon, final  List<BookingService> services = const []}): _services = services;
  factory _Booking.fromJson(Map<String, dynamic> json) => _$BookingFromJson(json);

@override final  int id;
@override@JsonKey(name: 'customer_id') final  String customerId;
@override@JsonKey(name: 'salon_id') final  int salonId;
@override@JsonKey(name: 'appointment_time') final  DateTime appointmentTime;
@override@JsonKey() final  String status;
@override@JsonKey(name: 'total_price') final  double totalPrice;
@override@JsonKey(name: 'booking_fee') final  double bookingFee;
@override@JsonKey(name: 'promo_code') final  String? promoCode;
@override final  String? notes;
@override final  Salon? salon;
 final  List<BookingService> _services;
@override@JsonKey() List<BookingService> get services {
  if (_services is EqualUnmodifiableListView) return _services;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_services);
}


/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingCopyWith<_Booking> get copyWith => __$BookingCopyWithImpl<_Booking>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Booking&&(identical(other.id, id) || other.id == id)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.salonId, salonId) || other.salonId == salonId)&&(identical(other.appointmentTime, appointmentTime) || other.appointmentTime == appointmentTime)&&(identical(other.status, status) || other.status == status)&&(identical(other.totalPrice, totalPrice) || other.totalPrice == totalPrice)&&(identical(other.bookingFee, bookingFee) || other.bookingFee == bookingFee)&&(identical(other.promoCode, promoCode) || other.promoCode == promoCode)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.salon, salon) || other.salon == salon)&&const DeepCollectionEquality().equals(other._services, _services));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,customerId,salonId,appointmentTime,status,totalPrice,bookingFee,promoCode,notes,salon,const DeepCollectionEquality().hash(_services));

@override
String toString() {
  return 'Booking(id: $id, customerId: $customerId, salonId: $salonId, appointmentTime: $appointmentTime, status: $status, totalPrice: $totalPrice, bookingFee: $bookingFee, promoCode: $promoCode, notes: $notes, salon: $salon, services: $services)';
}


}

/// @nodoc
abstract mixin class _$BookingCopyWith<$Res> implements $BookingCopyWith<$Res> {
  factory _$BookingCopyWith(_Booking value, $Res Function(_Booking) _then) = __$BookingCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'customer_id') String customerId,@JsonKey(name: 'salon_id') int salonId,@JsonKey(name: 'appointment_time') DateTime appointmentTime, String status,@JsonKey(name: 'total_price') double totalPrice,@JsonKey(name: 'booking_fee') double bookingFee,@JsonKey(name: 'promo_code') String? promoCode, String? notes, Salon? salon, List<BookingService> services
});


@override $SalonCopyWith<$Res>? get salon;

}
/// @nodoc
class __$BookingCopyWithImpl<$Res>
    implements _$BookingCopyWith<$Res> {
  __$BookingCopyWithImpl(this._self, this._then);

  final _Booking _self;
  final $Res Function(_Booking) _then;

/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? customerId = null,Object? salonId = null,Object? appointmentTime = null,Object? status = null,Object? totalPrice = null,Object? bookingFee = null,Object? promoCode = freezed,Object? notes = freezed,Object? salon = freezed,Object? services = null,}) {
  return _then(_Booking(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,salonId: null == salonId ? _self.salonId : salonId // ignore: cast_nullable_to_non_nullable
as int,appointmentTime: null == appointmentTime ? _self.appointmentTime : appointmentTime // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,totalPrice: null == totalPrice ? _self.totalPrice : totalPrice // ignore: cast_nullable_to_non_nullable
as double,bookingFee: null == bookingFee ? _self.bookingFee : bookingFee // ignore: cast_nullable_to_non_nullable
as double,promoCode: freezed == promoCode ? _self.promoCode : promoCode // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,salon: freezed == salon ? _self.salon : salon // ignore: cast_nullable_to_non_nullable
as Salon?,services: null == services ? _self._services : services // ignore: cast_nullable_to_non_nullable
as List<BookingService>,
  ));
}

/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SalonCopyWith<$Res>? get salon {
    if (_self.salon == null) {
    return null;
  }

  return $SalonCopyWith<$Res>(_self.salon!, (value) {
    return _then(_self.copyWith(salon: value));
  });
}
}

// dart format on
