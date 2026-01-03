// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_service.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BookingService {

 int get id;@JsonKey(name: 'booking_id') int get bookingId;@JsonKey(name: 'service_id') int get serviceId;@JsonKey(name: 'stylist_id') int? get stylistId; double get price; Service? get service; Stylist? get stylist;
/// Create a copy of BookingService
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingServiceCopyWith<BookingService> get copyWith => _$BookingServiceCopyWithImpl<BookingService>(this as BookingService, _$identity);

  /// Serializes this BookingService to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingService&&(identical(other.id, id) || other.id == id)&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.serviceId, serviceId) || other.serviceId == serviceId)&&(identical(other.stylistId, stylistId) || other.stylistId == stylistId)&&(identical(other.price, price) || other.price == price)&&(identical(other.service, service) || other.service == service)&&(identical(other.stylist, stylist) || other.stylist == stylist));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,bookingId,serviceId,stylistId,price,service,stylist);

@override
String toString() {
  return 'BookingService(id: $id, bookingId: $bookingId, serviceId: $serviceId, stylistId: $stylistId, price: $price, service: $service, stylist: $stylist)';
}


}

/// @nodoc
abstract mixin class $BookingServiceCopyWith<$Res>  {
  factory $BookingServiceCopyWith(BookingService value, $Res Function(BookingService) _then) = _$BookingServiceCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'booking_id') int bookingId,@JsonKey(name: 'service_id') int serviceId,@JsonKey(name: 'stylist_id') int? stylistId, double price, Service? service, Stylist? stylist
});


$ServiceCopyWith<$Res>? get service;$StylistCopyWith<$Res>? get stylist;

}
/// @nodoc
class _$BookingServiceCopyWithImpl<$Res>
    implements $BookingServiceCopyWith<$Res> {
  _$BookingServiceCopyWithImpl(this._self, this._then);

  final BookingService _self;
  final $Res Function(BookingService) _then;

/// Create a copy of BookingService
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? bookingId = null,Object? serviceId = null,Object? stylistId = freezed,Object? price = null,Object? service = freezed,Object? stylist = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int,serviceId: null == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as int,stylistId: freezed == stylistId ? _self.stylistId : stylistId // ignore: cast_nullable_to_non_nullable
as int?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,service: freezed == service ? _self.service : service // ignore: cast_nullable_to_non_nullable
as Service?,stylist: freezed == stylist ? _self.stylist : stylist // ignore: cast_nullable_to_non_nullable
as Stylist?,
  ));
}
/// Create a copy of BookingService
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
}/// Create a copy of BookingService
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


/// Adds pattern-matching-related methods to [BookingService].
extension BookingServicePatterns on BookingService {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingService value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingService() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingService value)  $default,){
final _that = this;
switch (_that) {
case _BookingService():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingService value)?  $default,){
final _that = this;
switch (_that) {
case _BookingService() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'booking_id')  int bookingId, @JsonKey(name: 'service_id')  int serviceId, @JsonKey(name: 'stylist_id')  int? stylistId,  double price,  Service? service,  Stylist? stylist)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingService() when $default != null:
return $default(_that.id,_that.bookingId,_that.serviceId,_that.stylistId,_that.price,_that.service,_that.stylist);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'booking_id')  int bookingId, @JsonKey(name: 'service_id')  int serviceId, @JsonKey(name: 'stylist_id')  int? stylistId,  double price,  Service? service,  Stylist? stylist)  $default,) {final _that = this;
switch (_that) {
case _BookingService():
return $default(_that.id,_that.bookingId,_that.serviceId,_that.stylistId,_that.price,_that.service,_that.stylist);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'booking_id')  int bookingId, @JsonKey(name: 'service_id')  int serviceId, @JsonKey(name: 'stylist_id')  int? stylistId,  double price,  Service? service,  Stylist? stylist)?  $default,) {final _that = this;
switch (_that) {
case _BookingService() when $default != null:
return $default(_that.id,_that.bookingId,_that.serviceId,_that.stylistId,_that.price,_that.service,_that.stylist);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _BookingService implements BookingService {
  const _BookingService({required this.id, @JsonKey(name: 'booking_id') required this.bookingId, @JsonKey(name: 'service_id') required this.serviceId, @JsonKey(name: 'stylist_id') this.stylistId, required this.price, this.service, this.stylist});
  factory _BookingService.fromJson(Map<String, dynamic> json) => _$BookingServiceFromJson(json);

@override final  int id;
@override@JsonKey(name: 'booking_id') final  int bookingId;
@override@JsonKey(name: 'service_id') final  int serviceId;
@override@JsonKey(name: 'stylist_id') final  int? stylistId;
@override final  double price;
@override final  Service? service;
@override final  Stylist? stylist;

/// Create a copy of BookingService
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingServiceCopyWith<_BookingService> get copyWith => __$BookingServiceCopyWithImpl<_BookingService>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookingServiceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingService&&(identical(other.id, id) || other.id == id)&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.serviceId, serviceId) || other.serviceId == serviceId)&&(identical(other.stylistId, stylistId) || other.stylistId == stylistId)&&(identical(other.price, price) || other.price == price)&&(identical(other.service, service) || other.service == service)&&(identical(other.stylist, stylist) || other.stylist == stylist));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,bookingId,serviceId,stylistId,price,service,stylist);

@override
String toString() {
  return 'BookingService(id: $id, bookingId: $bookingId, serviceId: $serviceId, stylistId: $stylistId, price: $price, service: $service, stylist: $stylist)';
}


}

/// @nodoc
abstract mixin class _$BookingServiceCopyWith<$Res> implements $BookingServiceCopyWith<$Res> {
  factory _$BookingServiceCopyWith(_BookingService value, $Res Function(_BookingService) _then) = __$BookingServiceCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'booking_id') int bookingId,@JsonKey(name: 'service_id') int serviceId,@JsonKey(name: 'stylist_id') int? stylistId, double price, Service? service, Stylist? stylist
});


@override $ServiceCopyWith<$Res>? get service;@override $StylistCopyWith<$Res>? get stylist;

}
/// @nodoc
class __$BookingServiceCopyWithImpl<$Res>
    implements _$BookingServiceCopyWith<$Res> {
  __$BookingServiceCopyWithImpl(this._self, this._then);

  final _BookingService _self;
  final $Res Function(_BookingService) _then;

/// Create a copy of BookingService
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? bookingId = null,Object? serviceId = null,Object? stylistId = freezed,Object? price = null,Object? service = freezed,Object? stylist = freezed,}) {
  return _then(_BookingService(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int,serviceId: null == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as int,stylistId: freezed == stylistId ? _self.stylistId : stylistId // ignore: cast_nullable_to_non_nullable
as int?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,service: freezed == service ? _self.service : service // ignore: cast_nullable_to_non_nullable
as Service?,stylist: freezed == stylist ? _self.stylist : stylist // ignore: cast_nullable_to_non_nullable
as Stylist?,
  ));
}

/// Create a copy of BookingService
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
}/// Create a copy of BookingService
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
