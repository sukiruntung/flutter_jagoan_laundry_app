// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CustomerEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CustomerEvent()';
}


}

/// @nodoc
class $CustomerEventCopyWith<$Res>  {
$CustomerEventCopyWith(CustomerEvent _, $Res Function(CustomerEvent) __);
}


/// Adds pattern-matching-related methods to [CustomerEvent].
extension CustomerEventPatterns on CustomerEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CustomerFetch value)?  fetch,TResult Function( CustomerAdd value)?  add,TResult Function( CustomerReset value)?  reset,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CustomerFetch() when fetch != null:
return fetch(_that);case CustomerAdd() when add != null:
return add(_that);case CustomerReset() when reset != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CustomerFetch value)  fetch,required TResult Function( CustomerAdd value)  add,required TResult Function( CustomerReset value)  reset,}){
final _that = this;
switch (_that) {
case CustomerFetch():
return fetch(_that);case CustomerAdd():
return add(_that);case CustomerReset():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CustomerFetch value)?  fetch,TResult? Function( CustomerAdd value)?  add,TResult? Function( CustomerReset value)?  reset,}){
final _that = this;
switch (_that) {
case CustomerFetch() when fetch != null:
return fetch(_that);case CustomerAdd() when add != null:
return add(_that);case CustomerReset() when reset != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int outletId,  String? search,  int page,  int perPage,  bool? isActive,  bool showLoading,  bool reset)?  fetch,TResult Function( int outletId,  String name,  String phone,  String? email,  String? address,  bool isActive)?  add,TResult Function()?  reset,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CustomerFetch() when fetch != null:
return fetch(_that.outletId,_that.search,_that.page,_that.perPage,_that.isActive,_that.showLoading,_that.reset);case CustomerAdd() when add != null:
return add(_that.outletId,_that.name,_that.phone,_that.email,_that.address,_that.isActive);case CustomerReset() when reset != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int outletId,  String? search,  int page,  int perPage,  bool? isActive,  bool showLoading,  bool reset)  fetch,required TResult Function( int outletId,  String name,  String phone,  String? email,  String? address,  bool isActive)  add,required TResult Function()  reset,}) {final _that = this;
switch (_that) {
case CustomerFetch():
return fetch(_that.outletId,_that.search,_that.page,_that.perPage,_that.isActive,_that.showLoading,_that.reset);case CustomerAdd():
return add(_that.outletId,_that.name,_that.phone,_that.email,_that.address,_that.isActive);case CustomerReset():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int outletId,  String? search,  int page,  int perPage,  bool? isActive,  bool showLoading,  bool reset)?  fetch,TResult? Function( int outletId,  String name,  String phone,  String? email,  String? address,  bool isActive)?  add,TResult? Function()?  reset,}) {final _that = this;
switch (_that) {
case CustomerFetch() when fetch != null:
return fetch(_that.outletId,_that.search,_that.page,_that.perPage,_that.isActive,_that.showLoading,_that.reset);case CustomerAdd() when add != null:
return add(_that.outletId,_that.name,_that.phone,_that.email,_that.address,_that.isActive);case CustomerReset() when reset != null:
return reset();case _:
  return null;

}
}

}

/// @nodoc


class CustomerFetch implements CustomerEvent {
  const CustomerFetch({required this.outletId, this.search, this.page = 1, this.perPage = 15, this.isActive, this.showLoading = true, this.reset = true});
  

 final  int outletId;
 final  String? search;
@JsonKey() final  int page;
@JsonKey() final  int perPage;
 final  bool? isActive;
@JsonKey() final  bool showLoading;
@JsonKey() final  bool reset;

/// Create a copy of CustomerEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerFetchCopyWith<CustomerFetch> get copyWith => _$CustomerFetchCopyWithImpl<CustomerFetch>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerFetch&&(identical(other.outletId, outletId) || other.outletId == outletId)&&(identical(other.search, search) || other.search == search)&&(identical(other.page, page) || other.page == page)&&(identical(other.perPage, perPage) || other.perPage == perPage)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.showLoading, showLoading) || other.showLoading == showLoading)&&(identical(other.reset, reset) || other.reset == reset));
}


@override
int get hashCode => Object.hash(runtimeType,outletId,search,page,perPage,isActive,showLoading,reset);

@override
String toString() {
  return 'CustomerEvent.fetch(outletId: $outletId, search: $search, page: $page, perPage: $perPage, isActive: $isActive, showLoading: $showLoading, reset: $reset)';
}


}

/// @nodoc
abstract mixin class $CustomerFetchCopyWith<$Res> implements $CustomerEventCopyWith<$Res> {
  factory $CustomerFetchCopyWith(CustomerFetch value, $Res Function(CustomerFetch) _then) = _$CustomerFetchCopyWithImpl;
@useResult
$Res call({
 int outletId, String? search, int page, int perPage, bool? isActive, bool showLoading, bool reset
});




}
/// @nodoc
class _$CustomerFetchCopyWithImpl<$Res>
    implements $CustomerFetchCopyWith<$Res> {
  _$CustomerFetchCopyWithImpl(this._self, this._then);

  final CustomerFetch _self;
  final $Res Function(CustomerFetch) _then;

/// Create a copy of CustomerEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? outletId = null,Object? search = freezed,Object? page = null,Object? perPage = null,Object? isActive = freezed,Object? showLoading = null,Object? reset = null,}) {
  return _then(CustomerFetch(
outletId: null == outletId ? _self.outletId : outletId // ignore: cast_nullable_to_non_nullable
as int,search: freezed == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String?,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,perPage: null == perPage ? _self.perPage : perPage // ignore: cast_nullable_to_non_nullable
as int,isActive: freezed == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool?,showLoading: null == showLoading ? _self.showLoading : showLoading // ignore: cast_nullable_to_non_nullable
as bool,reset: null == reset ? _self.reset : reset // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class CustomerAdd implements CustomerEvent {
  const CustomerAdd({required this.outletId, required this.name, required this.phone, this.email, this.address, this.isActive = true});
  

 final  int outletId;
 final  String name;
 final  String phone;
 final  String? email;
 final  String? address;
@JsonKey() final  bool isActive;

/// Create a copy of CustomerEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerAddCopyWith<CustomerAdd> get copyWith => _$CustomerAddCopyWithImpl<CustomerAdd>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerAdd&&(identical(other.outletId, outletId) || other.outletId == outletId)&&(identical(other.name, name) || other.name == name)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.address, address) || other.address == address)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}


@override
int get hashCode => Object.hash(runtimeType,outletId,name,phone,email,address,isActive);

@override
String toString() {
  return 'CustomerEvent.add(outletId: $outletId, name: $name, phone: $phone, email: $email, address: $address, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class $CustomerAddCopyWith<$Res> implements $CustomerEventCopyWith<$Res> {
  factory $CustomerAddCopyWith(CustomerAdd value, $Res Function(CustomerAdd) _then) = _$CustomerAddCopyWithImpl;
@useResult
$Res call({
 int outletId, String name, String phone, String? email, String? address, bool isActive
});




}
/// @nodoc
class _$CustomerAddCopyWithImpl<$Res>
    implements $CustomerAddCopyWith<$Res> {
  _$CustomerAddCopyWithImpl(this._self, this._then);

  final CustomerAdd _self;
  final $Res Function(CustomerAdd) _then;

/// Create a copy of CustomerEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? outletId = null,Object? name = null,Object? phone = null,Object? email = freezed,Object? address = freezed,Object? isActive = null,}) {
  return _then(CustomerAdd(
outletId: null == outletId ? _self.outletId : outletId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class CustomerReset implements CustomerEvent {
  const CustomerReset();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerReset);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CustomerEvent.reset()';
}


}




// dart format on
