// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrderListState {

 bool get isLoading; List<Order> get orders; Links? get links; Meta? get meta; String? get message; String? get error; bool get hasMore;
/// Create a copy of OrderListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderListStateCopyWith<OrderListState> get copyWith => _$OrderListStateCopyWithImpl<OrderListState>(this as OrderListState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderListState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other.orders, orders)&&(identical(other.links, links) || other.links == links)&&(identical(other.meta, meta) || other.meta == meta)&&(identical(other.message, message) || other.message == message)&&(identical(other.error, error) || other.error == error)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(orders),links,meta,message,error,hasMore);

@override
String toString() {
  return 'OrderListState(isLoading: $isLoading, orders: $orders, links: $links, meta: $meta, message: $message, error: $error, hasMore: $hasMore)';
}


}

/// @nodoc
abstract mixin class $OrderListStateCopyWith<$Res>  {
  factory $OrderListStateCopyWith(OrderListState value, $Res Function(OrderListState) _then) = _$OrderListStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, List<Order> orders, Links? links, Meta? meta, String? message, String? error, bool hasMore
});




}
/// @nodoc
class _$OrderListStateCopyWithImpl<$Res>
    implements $OrderListStateCopyWith<$Res> {
  _$OrderListStateCopyWithImpl(this._self, this._then);

  final OrderListState _self;
  final $Res Function(OrderListState) _then;

/// Create a copy of OrderListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? orders = null,Object? links = freezed,Object? meta = freezed,Object? message = freezed,Object? error = freezed,Object? hasMore = null,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,orders: null == orders ? _self.orders : orders // ignore: cast_nullable_to_non_nullable
as List<Order>,links: freezed == links ? _self.links : links // ignore: cast_nullable_to_non_nullable
as Links?,meta: freezed == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as Meta?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderListState].
extension OrderListStatePatterns on OrderListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderListState value)  $default,){
final _that = this;
switch (_that) {
case _OrderListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderListState value)?  $default,){
final _that = this;
switch (_that) {
case _OrderListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  List<Order> orders,  Links? links,  Meta? meta,  String? message,  String? error,  bool hasMore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderListState() when $default != null:
return $default(_that.isLoading,_that.orders,_that.links,_that.meta,_that.message,_that.error,_that.hasMore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  List<Order> orders,  Links? links,  Meta? meta,  String? message,  String? error,  bool hasMore)  $default,) {final _that = this;
switch (_that) {
case _OrderListState():
return $default(_that.isLoading,_that.orders,_that.links,_that.meta,_that.message,_that.error,_that.hasMore);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  List<Order> orders,  Links? links,  Meta? meta,  String? message,  String? error,  bool hasMore)?  $default,) {final _that = this;
switch (_that) {
case _OrderListState() when $default != null:
return $default(_that.isLoading,_that.orders,_that.links,_that.meta,_that.message,_that.error,_that.hasMore);case _:
  return null;

}
}

}

/// @nodoc


class _OrderListState extends OrderListState {
  const _OrderListState({this.isLoading = false, final  List<Order> orders = const <Order>[], this.links, this.meta, this.message, this.error, this.hasMore = false}): _orders = orders,super._();
  

@override@JsonKey() final  bool isLoading;
 final  List<Order> _orders;
@override@JsonKey() List<Order> get orders {
  if (_orders is EqualUnmodifiableListView) return _orders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_orders);
}

@override final  Links? links;
@override final  Meta? meta;
@override final  String? message;
@override final  String? error;
@override@JsonKey() final  bool hasMore;

/// Create a copy of OrderListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderListStateCopyWith<_OrderListState> get copyWith => __$OrderListStateCopyWithImpl<_OrderListState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderListState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other._orders, _orders)&&(identical(other.links, links) || other.links == links)&&(identical(other.meta, meta) || other.meta == meta)&&(identical(other.message, message) || other.message == message)&&(identical(other.error, error) || other.error == error)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(_orders),links,meta,message,error,hasMore);

@override
String toString() {
  return 'OrderListState(isLoading: $isLoading, orders: $orders, links: $links, meta: $meta, message: $message, error: $error, hasMore: $hasMore)';
}


}

/// @nodoc
abstract mixin class _$OrderListStateCopyWith<$Res> implements $OrderListStateCopyWith<$Res> {
  factory _$OrderListStateCopyWith(_OrderListState value, $Res Function(_OrderListState) _then) = __$OrderListStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, List<Order> orders, Links? links, Meta? meta, String? message, String? error, bool hasMore
});




}
/// @nodoc
class __$OrderListStateCopyWithImpl<$Res>
    implements _$OrderListStateCopyWith<$Res> {
  __$OrderListStateCopyWithImpl(this._self, this._then);

  final _OrderListState _self;
  final $Res Function(_OrderListState) _then;

/// Create a copy of OrderListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? orders = null,Object? links = freezed,Object? meta = freezed,Object? message = freezed,Object? error = freezed,Object? hasMore = null,}) {
  return _then(_OrderListState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,orders: null == orders ? _self._orders : orders // ignore: cast_nullable_to_non_nullable
as List<Order>,links: freezed == links ? _self.links : links // ignore: cast_nullable_to_non_nullable
as Links?,meta: freezed == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as Meta?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
