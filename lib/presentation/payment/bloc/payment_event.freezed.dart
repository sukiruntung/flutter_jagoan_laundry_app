// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PaymentEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PaymentEvent()';
}


}

/// @nodoc
class $PaymentEventCopyWith<$Res>  {
$PaymentEventCopyWith(PaymentEvent _, $Res Function(PaymentEvent) __);
}


/// Adds pattern-matching-related methods to [PaymentEvent].
extension PaymentEventPatterns on PaymentEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PaymentPayOrder value)?  payOrder,TResult Function( PaymentReset value)?  reset,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PaymentPayOrder() when payOrder != null:
return payOrder(_that);case PaymentReset() when reset != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PaymentPayOrder value)  payOrder,required TResult Function( PaymentReset value)  reset,}){
final _that = this;
switch (_that) {
case PaymentPayOrder():
return payOrder(_that);case PaymentReset():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PaymentPayOrder value)?  payOrder,TResult? Function( PaymentReset value)?  reset,}){
final _that = this;
switch (_that) {
case PaymentPayOrder() when payOrder != null:
return payOrder(_that);case PaymentReset() when reset != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int outletId,  int orderId,  int paymentMethodId,  int amount)?  payOrder,TResult Function()?  reset,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PaymentPayOrder() when payOrder != null:
return payOrder(_that.outletId,_that.orderId,_that.paymentMethodId,_that.amount);case PaymentReset() when reset != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int outletId,  int orderId,  int paymentMethodId,  int amount)  payOrder,required TResult Function()  reset,}) {final _that = this;
switch (_that) {
case PaymentPayOrder():
return payOrder(_that.outletId,_that.orderId,_that.paymentMethodId,_that.amount);case PaymentReset():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int outletId,  int orderId,  int paymentMethodId,  int amount)?  payOrder,TResult? Function()?  reset,}) {final _that = this;
switch (_that) {
case PaymentPayOrder() when payOrder != null:
return payOrder(_that.outletId,_that.orderId,_that.paymentMethodId,_that.amount);case PaymentReset() when reset != null:
return reset();case _:
  return null;

}
}

}

/// @nodoc


class PaymentPayOrder implements PaymentEvent {
  const PaymentPayOrder({required this.outletId, required this.orderId, required this.paymentMethodId, required this.amount});
  

 final  int outletId;
 final  int orderId;
 final  int paymentMethodId;
 final  int amount;

/// Create a copy of PaymentEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentPayOrderCopyWith<PaymentPayOrder> get copyWith => _$PaymentPayOrderCopyWithImpl<PaymentPayOrder>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentPayOrder&&(identical(other.outletId, outletId) || other.outletId == outletId)&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.paymentMethodId, paymentMethodId) || other.paymentMethodId == paymentMethodId)&&(identical(other.amount, amount) || other.amount == amount));
}


@override
int get hashCode => Object.hash(runtimeType,outletId,orderId,paymentMethodId,amount);

@override
String toString() {
  return 'PaymentEvent.payOrder(outletId: $outletId, orderId: $orderId, paymentMethodId: $paymentMethodId, amount: $amount)';
}


}

/// @nodoc
abstract mixin class $PaymentPayOrderCopyWith<$Res> implements $PaymentEventCopyWith<$Res> {
  factory $PaymentPayOrderCopyWith(PaymentPayOrder value, $Res Function(PaymentPayOrder) _then) = _$PaymentPayOrderCopyWithImpl;
@useResult
$Res call({
 int outletId, int orderId, int paymentMethodId, int amount
});




}
/// @nodoc
class _$PaymentPayOrderCopyWithImpl<$Res>
    implements $PaymentPayOrderCopyWith<$Res> {
  _$PaymentPayOrderCopyWithImpl(this._self, this._then);

  final PaymentPayOrder _self;
  final $Res Function(PaymentPayOrder) _then;

/// Create a copy of PaymentEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? outletId = null,Object? orderId = null,Object? paymentMethodId = null,Object? amount = null,}) {
  return _then(PaymentPayOrder(
outletId: null == outletId ? _self.outletId : outletId // ignore: cast_nullable_to_non_nullable
as int,orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as int,paymentMethodId: null == paymentMethodId ? _self.paymentMethodId : paymentMethodId // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class PaymentReset implements PaymentEvent {
  const PaymentReset();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentReset);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PaymentEvent.reset()';
}


}




// dart format on
