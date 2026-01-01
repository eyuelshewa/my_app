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

 int get id;@JsonKey(name: 'customer_id') String get customerId;@JsonKey(name: 'stylist_id') int get stylistId;@JsonKey(name: 'service_id') int get serviceId;@JsonKey(name: 'appointment_time') DateTime get appointmentTime; String get status;@JsonKey(name: 'total_price') double get totalPrice; String? get notes; Service? get service; Stylist? get stylist;
/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingCopyWith<Booking> get copyWith => _$BookingCopyWithImpl<Booking>(this as Booking, _$identity);

  /// Serializes this Booking to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Booking&&(identical(other.id, id) || other.id == id)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.stylistId, stylistId) || other.stylistId == stylistId)&&(identical(other.serviceId, serviceId) || other.serviceId == serviceId)&&(identical(other.appointmentTime, appointmentTime) || other.appointmentTime == appointmentTime)&&(identical(other.status, status) || other.status == status)&&(identical(other.totalPrice, totalPrice) || other.totalPrice == totalPrice)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.service, service) || other.service == service)&&(identical(other.stylist, stylist) || other.stylist == stylist));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,customerId,stylistId,serviceId,appointmentTime,status,totalPrice,notes,service,stylist);

@override
String toString() {
  return 'Booking(id: $id, customerId: $customerId, stylistId: $stylistId, serviceId: $serviceId, appointmentTime: $appointmentTime, status: $status, totalPrice: $totalPrice, notes: $notes, service: $service, stylist: $stylist)';
}


}

/// @nodoc
abstract mixin class $BookingCopyWith<$Res>  {
  factory $BookingCopyWith(Booking value, $Res Function(Booking) _then) = _$BookingCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'customer_id') String customerId,@JsonKey(name: 'stylist_id') int stylistId,@JsonKey(name: 'service_id') int serviceId,@JsonKey(name: 'appointment_time') DateTime appointmentTime, String status,@JsonKey(name: 'total_price') double totalPrice, String? notes, Service? service, Stylist? stylist
});


$ServiceCopyWith<$Res>? get service;$StylistCopyWith<$Res>? get stylist;

}
/// @nodoc
class _$BookingCopyWithImpl<$Res>
    implements $BookingCopyWith<$Res> {
  _$BookingCopyWithImpl(this._self, this._then);

  final Booking _self;
  final $Res Function(Booking) _then;

/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? customerId = null,Object? stylistId = null,Object? serviceId = null,Object? appointmentTime = null,Object? status = null,Object? totalPrice = null,Object? notes = freezed,Object? service = freezed,Object? stylist = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,stylistId: null == stylistId ? _self.stylistId : stylistId // ignore: cast_nullable_to_non_nullable
as int,serviceId: null == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as int,appointmentTime: null == appointmentTime ? _self.appointmentTime : appointmentTime // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,totalPrice: null == totalPrice ? _self.totalPrice : totalPrice // ignore: cast_nullable_to_non_nullable
as double,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,service: freezed == service ? _self.service : service // ignore: cast_nullable_to_non_nullable
as Service?,stylist: freezed == stylist ? _self.stylist : stylist // ignore: cast_nullable_to_non_nullable
as Stylist?,
  ));
}
/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServiceCopyWith<$Res>? get service {
    if (_self.service == null) {
    return null;
  }

  return $ServiceCopyWith<$Res>(_self.service!, (value) {
    return _then(_self.copyWith(service: value));
  });
}/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StylistCopyWith<$Res>? get stylist {
    if (_self.stylist == null) {
    return null;
  }

  return $StylistCopyWith<$Res>(_self.stylist!, (value) {
    return _then(_self.copyWith(stylist: value));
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'customer_id')  String customerId, @JsonKey(name: 'stylist_id')  int stylistId, @JsonKey(name: 'service_id')  int serviceId, @JsonKey(name: 'appointment_time')  DateTime appointmentTime,  String status, @JsonKey(name: 'total_price')  double totalPrice,  String? notes,  Service? service,  Stylist? stylist)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Booking() when $default != null:
return $default(_that.id,_that.customerId,_that.stylistId,_that.serviceId,_that.appointmentTime,_that.status,_that.totalPrice,_that.notes,_that.service,_that.stylist);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'customer_id')  String customerId, @JsonKey(name: 'stylist_id')  int stylistId, @JsonKey(name: 'service_id')  int serviceId, @JsonKey(name: 'appointment_time')  DateTime appointmentTime,  String status, @JsonKey(name: 'total_price')  double totalPrice,  String? notes,  Service? service,  Stylist? stylist)  $default,) {final _that = this;
switch (_that) {
case _Booking():
return $default(_that.id,_that.customerId,_that.stylistId,_that.serviceId,_that.appointmentTime,_that.status,_that.totalPrice,_that.notes,_that.service,_that.stylist);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'customer_id')  String customerId, @JsonKey(name: 'stylist_id')  int stylistId, @JsonKey(name: 'service_id')  int serviceId, @JsonKey(name: 'appointment_time')  DateTime appointmentTime,  String status, @JsonKey(name: 'total_price')  double totalPrice,  String? notes,  Service? service,  Stylist? stylist)?  $default,) {final _that = this;
switch (_that) {
case _Booking() when $default != null:
return $default(_that.id,_that.customerId,_that.stylistId,_that.serviceId,_that.appointmentTime,_that.status,_that.totalPrice,_that.notes,_that.service,_that.stylist);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Booking implements Booking {
  const _Booking({required this.id, @JsonKey(name: 'customer_id') required this.customerId, @JsonKey(name: 'stylist_id') required this.stylistId, @JsonKey(name: 'service_id') required this.serviceId, @JsonKey(name: 'appointment_time') required this.appointmentTime, this.status = 'pending', @JsonKey(name: 'total_price') required this.totalPrice, this.notes, this.service, this.stylist});
  factory _Booking.fromJson(Map<String, dynamic> json) => _$BookingFromJson(json);

@override final  int id;
@override@JsonKey(name: 'customer_id') final  String customerId;
@override@JsonKey(name: 'stylist_id') final  int stylistId;
@override@JsonKey(name: 'service_id') final  int serviceId;
@override@JsonKey(name: 'appointment_time') final  DateTime appointmentTime;
@override@JsonKey() final  String status;
@override@JsonKey(name: 'total_price') final  double totalPrice;
@override final  String? notes;
@override final  Service? service;
@override final  Stylist? stylist;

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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Booking&&(identical(other.id, id) || other.id == id)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.stylistId, stylistId) || other.stylistId == stylistId)&&(identical(other.serviceId, serviceId) || other.serviceId == serviceId)&&(identical(other.appointmentTime, appointmentTime) || other.appointmentTime == appointmentTime)&&(identical(other.status, status) || other.status == status)&&(identical(other.totalPrice, totalPrice) || other.totalPrice == totalPrice)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.service, service) || other.service == service)&&(identical(other.stylist, stylist) || other.stylist == stylist));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,customerId,stylistId,serviceId,appointmentTime,status,totalPrice,notes,service,stylist);

@override
String toString() {
  return 'Booking(id: $id, customerId: $customerId, stylistId: $stylistId, serviceId: $serviceId, appointmentTime: $appointmentTime, status: $status, totalPrice: $totalPrice, notes: $notes, service: $service, stylist: $stylist)';
}


}

/// @nodoc
abstract mixin class _$BookingCopyWith<$Res> implements $BookingCopyWith<$Res> {
  factory _$BookingCopyWith(_Booking value, $Res Function(_Booking) _then) = __$BookingCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'customer_id') String customerId,@JsonKey(name: 'stylist_id') int stylistId,@JsonKey(name: 'service_id') int serviceId,@JsonKey(name: 'appointment_time') DateTime appointmentTime, String status,@JsonKey(name: 'total_price') double totalPrice, String? notes, Service? service, Stylist? stylist
});


@override $ServiceCopyWith<$Res>? get service;@override $StylistCopyWith<$Res>? get stylist;

}
/// @nodoc
class __$BookingCopyWithImpl<$Res>
    implements _$BookingCopyWith<$Res> {
  __$BookingCopyWithImpl(this._self, this._then);

  final _Booking _self;
  final $Res Function(_Booking) _then;

/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? customerId = null,Object? stylistId = null,Object? serviceId = null,Object? appointmentTime = null,Object? status = null,Object? totalPrice = null,Object? notes = freezed,Object? service = freezed,Object? stylist = freezed,}) {
  return _then(_Booking(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,stylistId: null == stylistId ? _self.stylistId : stylistId // ignore: cast_nullable_to_non_nullable
as int,serviceId: null == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as int,appointmentTime: null == appointmentTime ? _self.appointmentTime : appointmentTime // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,totalPrice: null == totalPrice ? _self.totalPrice : totalPrice // ignore: cast_nullable_to_non_nullable
as double,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,service: freezed == service ? _self.service : service // ignore: cast_nullable_to_non_nullable
as Service?,stylist: freezed == stylist ? _self.stylist : stylist // ignore: cast_nullable_to_non_nullable
as Stylist?,
  ));
}

/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServiceCopyWith<$Res>? get service {
    if (_self.service == null) {
    return null;
  }

  return $ServiceCopyWith<$Res>(_self.service!, (value) {
    return _then(_self.copyWith(service: value));
  });
}/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StylistCopyWith<$Res>? get stylist {
    if (_self.stylist == null) {
    return null;
  }

  return $StylistCopyWith<$Res>(_self.stylist!, (value) {
    return _then(_self.copyWith(stylist: value));
  });
}
}

// dart format on
