// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_list_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrderListEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderListEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OrderListEvent()';
}


}

/// @nodoc
class $OrderListEventCopyWith<$Res>  {
$OrderListEventCopyWith(OrderListEvent _, $Res Function(OrderListEvent) __);
}


/// Adds pattern-matching-related methods to [OrderListEvent].
extension OrderListEventPatterns on OrderListEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( OrderListFetch value)?  fetch,TResult Function( OrderListReset value)?  reset,required TResult orElse(),}){
final _that = this;
switch (_that) {
case OrderListFetch() when fetch != null:
return fetch(_that);case OrderListReset() when reset != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( OrderListFetch value)  fetch,required TResult Function( OrderListReset value)  reset,}){
final _that = this;
switch (_that) {
case OrderListFetch():
return fetch(_that);case OrderListReset():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( OrderListFetch value)?  fetch,TResult? Function( OrderListReset value)?  reset,}){
final _that = this;
switch (_that) {
case OrderListFetch() when fetch != null:
return fetch(_that);case OrderListReset() when reset != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int outletId,  String? tab,  int page,  bool showLoading,  bool reset)?  fetch,TResult Function()?  reset,required TResult orElse(),}) {final _that = this;
switch (_that) {
case OrderListFetch() when fetch != null:
return fetch(_that.outletId,_that.tab,_that.page,_that.showLoading,_that.reset);case OrderListReset() when reset != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int outletId,  String? tab,  int page,  bool showLoading,  bool reset)  fetch,required TResult Function()  reset,}) {final _that = this;
switch (_that) {
case OrderListFetch():
return fetch(_that.outletId,_that.tab,_that.page,_that.showLoading,_that.reset);case OrderListReset():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int outletId,  String? tab,  int page,  bool showLoading,  bool reset)?  fetch,TResult? Function()?  reset,}) {final _that = this;
switch (_that) {
case OrderListFetch() when fetch != null:
return fetch(_that.outletId,_that.tab,_that.page,_that.showLoading,_that.reset);case OrderListReset() when reset != null:
return reset();case _:
  return null;

}
}

}

/// @nodoc


class OrderListFetch implements OrderListEvent {
  const OrderListFetch({required this.outletId, this.tab, this.page = 1, this.showLoading = true, this.reset = true});
  

 final  int outletId;
 final  String? tab;
@JsonKey() final  int page;
@JsonKey() final  bool showLoading;
@JsonKey() final  bool reset;

/// Create a copy of OrderListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderListFetchCopyWith<OrderListFetch> get copyWith => _$OrderListFetchCopyWithImpl<OrderListFetch>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderListFetch&&(identical(other.outletId, outletId) || other.outletId == outletId)&&(identical(other.tab, tab) || other.tab == tab)&&(identical(other.page, page) || other.page == page)&&(identical(other.showLoading, showLoading) || other.showLoading == showLoading)&&(identical(other.reset, reset) || other.reset == reset));
}


@override
int get hashCode => Object.hash(runtimeType,outletId,tab,page,showLoading,reset);

@override
String toString() {
  return 'OrderListEvent.fetch(outletId: $outletId, tab: $tab, page: $page, showLoading: $showLoading, reset: $reset)';
}


}

/// @nodoc
abstract mixin class $OrderListFetchCopyWith<$Res> implements $OrderListEventCopyWith<$Res> {
  factory $OrderListFetchCopyWith(OrderListFetch value, $Res Function(OrderListFetch) _then) = _$OrderListFetchCopyWithImpl;
@useResult
$Res call({
 int outletId, String? tab, int page, bool showLoading, bool reset
});




}
/// @nodoc
class _$OrderListFetchCopyWithImpl<$Res>
    implements $OrderListFetchCopyWith<$Res> {
  _$OrderListFetchCopyWithImpl(this._self, this._then);

  final OrderListFetch _self;
  final $Res Function(OrderListFetch) _then;

/// Create a copy of OrderListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? outletId = null,Object? tab = freezed,Object? page = null,Object? showLoading = null,Object? reset = null,}) {
  return _then(OrderListFetch(
outletId: null == outletId ? _self.outletId : outletId // ignore: cast_nullable_to_non_nullable
as int,tab: freezed == tab ? _self.tab : tab // ignore: cast_nullable_to_non_nullable
as String?,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,showLoading: null == showLoading ? _self.showLoading : showLoading // ignore: cast_nullable_to_non_nullable
as bool,reset: null == reset ? _self.reset : reset // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class OrderListReset implements OrderListEvent {
  const OrderListReset();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderListReset);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OrderListEvent.reset()';
}


}




// dart format on
