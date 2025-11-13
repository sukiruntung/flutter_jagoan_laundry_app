// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'outlet_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OutletEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OutletEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OutletEvent()';
}


}

/// @nodoc
class $OutletEventCopyWith<$Res>  {
$OutletEventCopyWith(OutletEvent _, $Res Function(OutletEvent) __);
}


/// Adds pattern-matching-related methods to [OutletEvent].
extension OutletEventPatterns on OutletEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( OutletCheckStatus value)?  checkStatus,TResult Function( OutletLoadCached value)?  loadCached,TResult Function( OutletFetchOutlets value)?  fetchOutlets,TResult Function( OutletAddOutlet value)?  addOutlet,TResult Function( OutletSelectOutlet value)?  selectOutlet,TResult Function( OutletReset value)?  reset,required TResult orElse(),}){
final _that = this;
switch (_that) {
case OutletCheckStatus() when checkStatus != null:
return checkStatus(_that);case OutletLoadCached() when loadCached != null:
return loadCached(_that);case OutletFetchOutlets() when fetchOutlets != null:
return fetchOutlets(_that);case OutletAddOutlet() when addOutlet != null:
return addOutlet(_that);case OutletSelectOutlet() when selectOutlet != null:
return selectOutlet(_that);case OutletReset() when reset != null:
return reset(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( OutletCheckStatus value)  checkStatus,required TResult Function( OutletLoadCached value)  loadCached,required TResult Function( OutletFetchOutlets value)  fetchOutlets,required TResult Function( OutletAddOutlet value)  addOutlet,required TResult Function( OutletSelectOutlet value)  selectOutlet,required TResult Function( OutletReset value)  reset,}){
final _that = this;
switch (_that) {
case OutletCheckStatus():
return checkStatus(_that);case OutletLoadCached():
return loadCached(_that);case OutletFetchOutlets():
return fetchOutlets(_that);case OutletAddOutlet():
return addOutlet(_that);case OutletSelectOutlet():
return selectOutlet(_that);case OutletReset():
return reset(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( OutletCheckStatus value)?  checkStatus,TResult? Function( OutletLoadCached value)?  loadCached,TResult? Function( OutletFetchOutlets value)?  fetchOutlets,TResult? Function( OutletAddOutlet value)?  addOutlet,TResult? Function( OutletSelectOutlet value)?  selectOutlet,TResult? Function( OutletReset value)?  reset,}){
final _that = this;
switch (_that) {
case OutletCheckStatus() when checkStatus != null:
return checkStatus(_that);case OutletLoadCached() when loadCached != null:
return loadCached(_that);case OutletFetchOutlets() when fetchOutlets != null:
return fetchOutlets(_that);case OutletAddOutlet() when addOutlet != null:
return addOutlet(_that);case OutletSelectOutlet() when selectOutlet != null:
return selectOutlet(_that);case OutletReset() when reset != null:
return reset(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String token)?  checkStatus,TResult Function()?  loadCached,TResult Function( String? token,  bool showLoading)?  fetchOutlets,TResult Function( String? token,  String name,  String address,  String? phone)?  addOutlet,TResult Function( OutletModel outlet,  bool navigateToHome)?  selectOutlet,TResult Function()?  reset,required TResult orElse(),}) {final _that = this;
switch (_that) {
case OutletCheckStatus() when checkStatus != null:
return checkStatus(_that.token);case OutletLoadCached() when loadCached != null:
return loadCached();case OutletFetchOutlets() when fetchOutlets != null:
return fetchOutlets(_that.token,_that.showLoading);case OutletAddOutlet() when addOutlet != null:
return addOutlet(_that.token,_that.name,_that.address,_that.phone);case OutletSelectOutlet() when selectOutlet != null:
return selectOutlet(_that.outlet,_that.navigateToHome);case OutletReset() when reset != null:
return reset();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String token)  checkStatus,required TResult Function()  loadCached,required TResult Function( String? token,  bool showLoading)  fetchOutlets,required TResult Function( String? token,  String name,  String address,  String? phone)  addOutlet,required TResult Function( OutletModel outlet,  bool navigateToHome)  selectOutlet,required TResult Function()  reset,}) {final _that = this;
switch (_that) {
case OutletCheckStatus():
return checkStatus(_that.token);case OutletLoadCached():
return loadCached();case OutletFetchOutlets():
return fetchOutlets(_that.token,_that.showLoading);case OutletAddOutlet():
return addOutlet(_that.token,_that.name,_that.address,_that.phone);case OutletSelectOutlet():
return selectOutlet(_that.outlet,_that.navigateToHome);case OutletReset():
return reset();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String token)?  checkStatus,TResult? Function()?  loadCached,TResult? Function( String? token,  bool showLoading)?  fetchOutlets,TResult? Function( String? token,  String name,  String address,  String? phone)?  addOutlet,TResult? Function( OutletModel outlet,  bool navigateToHome)?  selectOutlet,TResult? Function()?  reset,}) {final _that = this;
switch (_that) {
case OutletCheckStatus() when checkStatus != null:
return checkStatus(_that.token);case OutletLoadCached() when loadCached != null:
return loadCached();case OutletFetchOutlets() when fetchOutlets != null:
return fetchOutlets(_that.token,_that.showLoading);case OutletAddOutlet() when addOutlet != null:
return addOutlet(_that.token,_that.name,_that.address,_that.phone);case OutletSelectOutlet() when selectOutlet != null:
return selectOutlet(_that.outlet,_that.navigateToHome);case OutletReset() when reset != null:
return reset();case _:
  return null;

}
}

}

/// @nodoc


class OutletCheckStatus implements OutletEvent {
  const OutletCheckStatus({required this.token});
  

 final  String token;

/// Create a copy of OutletEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OutletCheckStatusCopyWith<OutletCheckStatus> get copyWith => _$OutletCheckStatusCopyWithImpl<OutletCheckStatus>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OutletCheckStatus&&(identical(other.token, token) || other.token == token));
}


@override
int get hashCode => Object.hash(runtimeType,token);

@override
String toString() {
  return 'OutletEvent.checkStatus(token: $token)';
}


}

/// @nodoc
abstract mixin class $OutletCheckStatusCopyWith<$Res> implements $OutletEventCopyWith<$Res> {
  factory $OutletCheckStatusCopyWith(OutletCheckStatus value, $Res Function(OutletCheckStatus) _then) = _$OutletCheckStatusCopyWithImpl;
@useResult
$Res call({
 String token
});




}
/// @nodoc
class _$OutletCheckStatusCopyWithImpl<$Res>
    implements $OutletCheckStatusCopyWith<$Res> {
  _$OutletCheckStatusCopyWithImpl(this._self, this._then);

  final OutletCheckStatus _self;
  final $Res Function(OutletCheckStatus) _then;

/// Create a copy of OutletEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? token = null,}) {
  return _then(OutletCheckStatus(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class OutletLoadCached implements OutletEvent {
  const OutletLoadCached();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OutletLoadCached);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OutletEvent.loadCached()';
}


}




/// @nodoc


class OutletFetchOutlets implements OutletEvent {
  const OutletFetchOutlets({this.token, this.showLoading = true});
  

 final  String? token;
@JsonKey() final  bool showLoading;

/// Create a copy of OutletEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OutletFetchOutletsCopyWith<OutletFetchOutlets> get copyWith => _$OutletFetchOutletsCopyWithImpl<OutletFetchOutlets>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OutletFetchOutlets&&(identical(other.token, token) || other.token == token)&&(identical(other.showLoading, showLoading) || other.showLoading == showLoading));
}


@override
int get hashCode => Object.hash(runtimeType,token,showLoading);

@override
String toString() {
  return 'OutletEvent.fetchOutlets(token: $token, showLoading: $showLoading)';
}


}

/// @nodoc
abstract mixin class $OutletFetchOutletsCopyWith<$Res> implements $OutletEventCopyWith<$Res> {
  factory $OutletFetchOutletsCopyWith(OutletFetchOutlets value, $Res Function(OutletFetchOutlets) _then) = _$OutletFetchOutletsCopyWithImpl;
@useResult
$Res call({
 String? token, bool showLoading
});




}
/// @nodoc
class _$OutletFetchOutletsCopyWithImpl<$Res>
    implements $OutletFetchOutletsCopyWith<$Res> {
  _$OutletFetchOutletsCopyWithImpl(this._self, this._then);

  final OutletFetchOutlets _self;
  final $Res Function(OutletFetchOutlets) _then;

/// Create a copy of OutletEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? token = freezed,Object? showLoading = null,}) {
  return _then(OutletFetchOutlets(
token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,showLoading: null == showLoading ? _self.showLoading : showLoading // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class OutletAddOutlet implements OutletEvent {
  const OutletAddOutlet({this.token, required this.name, required this.address, this.phone});
  

 final  String? token;
 final  String name;
 final  String address;
 final  String? phone;

/// Create a copy of OutletEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OutletAddOutletCopyWith<OutletAddOutlet> get copyWith => _$OutletAddOutletCopyWithImpl<OutletAddOutlet>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OutletAddOutlet&&(identical(other.token, token) || other.token == token)&&(identical(other.name, name) || other.name == name)&&(identical(other.address, address) || other.address == address)&&(identical(other.phone, phone) || other.phone == phone));
}


@override
int get hashCode => Object.hash(runtimeType,token,name,address,phone);

@override
String toString() {
  return 'OutletEvent.addOutlet(token: $token, name: $name, address: $address, phone: $phone)';
}


}

/// @nodoc
abstract mixin class $OutletAddOutletCopyWith<$Res> implements $OutletEventCopyWith<$Res> {
  factory $OutletAddOutletCopyWith(OutletAddOutlet value, $Res Function(OutletAddOutlet) _then) = _$OutletAddOutletCopyWithImpl;
@useResult
$Res call({
 String? token, String name, String address, String? phone
});




}
/// @nodoc
class _$OutletAddOutletCopyWithImpl<$Res>
    implements $OutletAddOutletCopyWith<$Res> {
  _$OutletAddOutletCopyWithImpl(this._self, this._then);

  final OutletAddOutlet _self;
  final $Res Function(OutletAddOutlet) _then;

/// Create a copy of OutletEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? token = freezed,Object? name = null,Object? address = null,Object? phone = freezed,}) {
  return _then(OutletAddOutlet(
token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class OutletSelectOutlet implements OutletEvent {
  const OutletSelectOutlet({required this.outlet, this.navigateToHome = false});
  

 final  OutletModel outlet;
@JsonKey() final  bool navigateToHome;

/// Create a copy of OutletEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OutletSelectOutletCopyWith<OutletSelectOutlet> get copyWith => _$OutletSelectOutletCopyWithImpl<OutletSelectOutlet>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OutletSelectOutlet&&(identical(other.outlet, outlet) || other.outlet == outlet)&&(identical(other.navigateToHome, navigateToHome) || other.navigateToHome == navigateToHome));
}


@override
int get hashCode => Object.hash(runtimeType,outlet,navigateToHome);

@override
String toString() {
  return 'OutletEvent.selectOutlet(outlet: $outlet, navigateToHome: $navigateToHome)';
}


}

/// @nodoc
abstract mixin class $OutletSelectOutletCopyWith<$Res> implements $OutletEventCopyWith<$Res> {
  factory $OutletSelectOutletCopyWith(OutletSelectOutlet value, $Res Function(OutletSelectOutlet) _then) = _$OutletSelectOutletCopyWithImpl;
@useResult
$Res call({
 OutletModel outlet, bool navigateToHome
});




}
/// @nodoc
class _$OutletSelectOutletCopyWithImpl<$Res>
    implements $OutletSelectOutletCopyWith<$Res> {
  _$OutletSelectOutletCopyWithImpl(this._self, this._then);

  final OutletSelectOutlet _self;
  final $Res Function(OutletSelectOutlet) _then;

/// Create a copy of OutletEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? outlet = null,Object? navigateToHome = null,}) {
  return _then(OutletSelectOutlet(
outlet: null == outlet ? _self.outlet : outlet // ignore: cast_nullable_to_non_nullable
as OutletModel,navigateToHome: null == navigateToHome ? _self.navigateToHome : navigateToHome // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class OutletReset implements OutletEvent {
  const OutletReset();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OutletReset);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OutletEvent.reset()';
}


}




// dart format on
