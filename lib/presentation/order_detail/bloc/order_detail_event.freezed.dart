// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_detail_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrderDetailEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderDetailEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OrderDetailEvent()';
}


}

/// @nodoc
class $OrderDetailEventCopyWith<$Res>  {
$OrderDetailEventCopyWith(OrderDetailEvent _, $Res Function(OrderDetailEvent) __);
}


/// Adds pattern-matching-related methods to [OrderDetailEvent].
extension OrderDetailEventPatterns on OrderDetailEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( OrderDetailLoadOrder value)?  loadOrder,TResult Function( OrderDetailUpdateStatus value)?  updateStatus,TResult Function( OrderDetailReset value)?  reset,required TResult orElse(),}){
final _that = this;
switch (_that) {
case OrderDetailLoadOrder() when loadOrder != null:
return loadOrder(_that);case OrderDetailUpdateStatus() when updateStatus != null:
return updateStatus(_that);case OrderDetailReset() when reset != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( OrderDetailLoadOrder value)  loadOrder,required TResult Function( OrderDetailUpdateStatus value)  updateStatus,required TResult Function( OrderDetailReset value)  reset,}){
final _that = this;
switch (_that) {
case OrderDetailLoadOrder():
return loadOrder(_that);case OrderDetailUpdateStatus():
return updateStatus(_that);case OrderDetailReset():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( OrderDetailLoadOrder value)?  loadOrder,TResult? Function( OrderDetailUpdateStatus value)?  updateStatus,TResult? Function( OrderDetailReset value)?  reset,}){
final _that = this;
switch (_that) {
case OrderDetailLoadOrder() when loadOrder != null:
return loadOrder(_that);case OrderDetailUpdateStatus() when updateStatus != null:
return updateStatus(_that);case OrderDetailReset() when reset != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Order order)?  loadOrder,TResult Function( int outletId,  int orderId,  String status)?  updateStatus,TResult Function()?  reset,required TResult orElse(),}) {final _that = this;
switch (_that) {
case OrderDetailLoadOrder() when loadOrder != null:
return loadOrder(_that.order);case OrderDetailUpdateStatus() when updateStatus != null:
return updateStatus(_that.outletId,_that.orderId,_that.status);case OrderDetailReset() when reset != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Order order)  loadOrder,required TResult Function( int outletId,  int orderId,  String status)  updateStatus,required TResult Function()  reset,}) {final _that = this;
switch (_that) {
case OrderDetailLoadOrder():
return loadOrder(_that.order);case OrderDetailUpdateStatus():
return updateStatus(_that.outletId,_that.orderId,_that.status);case OrderDetailReset():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Order order)?  loadOrder,TResult? Function( int outletId,  int orderId,  String status)?  updateStatus,TResult? Function()?  reset,}) {final _that = this;
switch (_that) {
case OrderDetailLoadOrder() when loadOrder != null:
return loadOrder(_that.order);case OrderDetailUpdateStatus() when updateStatus != null:
return updateStatus(_that.outletId,_that.orderId,_that.status);case OrderDetailReset() when reset != null:
return reset();case _:
  return null;

}
}

}

/// @nodoc


class OrderDetailLoadOrder implements OrderDetailEvent {
  const OrderDetailLoadOrder({required this.order});
  

 final  Order order;

/// Create a copy of OrderDetailEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderDetailLoadOrderCopyWith<OrderDetailLoadOrder> get copyWith => _$OrderDetailLoadOrderCopyWithImpl<OrderDetailLoadOrder>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderDetailLoadOrder&&(identical(other.order, order) || other.order == order));
}


@override
int get hashCode => Object.hash(runtimeType,order);

@override
String toString() {
  return 'OrderDetailEvent.loadOrder(order: $order)';
}


}

/// @nodoc
abstract mixin class $OrderDetailLoadOrderCopyWith<$Res> implements $OrderDetailEventCopyWith<$Res> {
  factory $OrderDetailLoadOrderCopyWith(OrderDetailLoadOrder value, $Res Function(OrderDetailLoadOrder) _then) = _$OrderDetailLoadOrderCopyWithImpl;
@useResult
$Res call({
 Order order
});




}
/// @nodoc
class _$OrderDetailLoadOrderCopyWithImpl<$Res>
    implements $OrderDetailLoadOrderCopyWith<$Res> {
  _$OrderDetailLoadOrderCopyWithImpl(this._self, this._then);

  final OrderDetailLoadOrder _self;
  final $Res Function(OrderDetailLoadOrder) _then;

/// Create a copy of OrderDetailEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? order = null,}) {
  return _then(OrderDetailLoadOrder(
order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as Order,
  ));
}


}

/// @nodoc


class OrderDetailUpdateStatus implements OrderDetailEvent {
  const OrderDetailUpdateStatus({required this.outletId, required this.orderId, required this.status});
  

 final  int outletId;
 final  int orderId;
 final  String status;

/// Create a copy of OrderDetailEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderDetailUpdateStatusCopyWith<OrderDetailUpdateStatus> get copyWith => _$OrderDetailUpdateStatusCopyWithImpl<OrderDetailUpdateStatus>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderDetailUpdateStatus&&(identical(other.outletId, outletId) || other.outletId == outletId)&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,outletId,orderId,status);

@override
String toString() {
  return 'OrderDetailEvent.updateStatus(outletId: $outletId, orderId: $orderId, status: $status)';
}


}

/// @nodoc
abstract mixin class $OrderDetailUpdateStatusCopyWith<$Res> implements $OrderDetailEventCopyWith<$Res> {
  factory $OrderDetailUpdateStatusCopyWith(OrderDetailUpdateStatus value, $Res Function(OrderDetailUpdateStatus) _then) = _$OrderDetailUpdateStatusCopyWithImpl;
@useResult
$Res call({
 int outletId, int orderId, String status
});




}
/// @nodoc
class _$OrderDetailUpdateStatusCopyWithImpl<$Res>
    implements $OrderDetailUpdateStatusCopyWith<$Res> {
  _$OrderDetailUpdateStatusCopyWithImpl(this._self, this._then);

  final OrderDetailUpdateStatus _self;
  final $Res Function(OrderDetailUpdateStatus) _then;

/// Create a copy of OrderDetailEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? outletId = null,Object? orderId = null,Object? status = null,}) {
  return _then(OrderDetailUpdateStatus(
outletId: null == outletId ? _self.outletId : outletId // ignore: cast_nullable_to_non_nullable
as int,orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class OrderDetailReset implements OrderDetailEvent {
  const OrderDetailReset();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderDetailReset);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OrderDetailEvent.reset()';
}


}




// dart format on
