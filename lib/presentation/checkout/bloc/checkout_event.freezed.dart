// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checkout_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CheckoutEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CheckoutEvent()';
}


}

/// @nodoc
class $CheckoutEventCopyWith<$Res>  {
$CheckoutEventCopyWith(CheckoutEvent _, $Res Function(CheckoutEvent) __);
}


/// Adds pattern-matching-related methods to [CheckoutEvent].
extension CheckoutEventPatterns on CheckoutEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CheckoutReset value)?  reset,TResult Function( CheckoutSelectCustomer value)?  selectCustomer,TResult Function( CheckoutAddServiceItem value)?  addServiceItem,TResult Function( CheckoutRemoveServiceItem value)?  removeServiceItem,TResult Function( CheckoutUpdateServiceItemQuantity value)?  updateServiceItemQuantity,TResult Function( CheckoutSelectPerfume value)?  selectPerfume,TResult Function( CheckoutSelectDiscount value)?  selectDiscount,TResult Function( CheckoutUpdateNotes value)?  updateNotes,TResult Function( CheckoutSubmitOrder value)?  submitOrder,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CheckoutReset() when reset != null:
return reset(_that);case CheckoutSelectCustomer() when selectCustomer != null:
return selectCustomer(_that);case CheckoutAddServiceItem() when addServiceItem != null:
return addServiceItem(_that);case CheckoutRemoveServiceItem() when removeServiceItem != null:
return removeServiceItem(_that);case CheckoutUpdateServiceItemQuantity() when updateServiceItemQuantity != null:
return updateServiceItemQuantity(_that);case CheckoutSelectPerfume() when selectPerfume != null:
return selectPerfume(_that);case CheckoutSelectDiscount() when selectDiscount != null:
return selectDiscount(_that);case CheckoutUpdateNotes() when updateNotes != null:
return updateNotes(_that);case CheckoutSubmitOrder() when submitOrder != null:
return submitOrder(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CheckoutReset value)  reset,required TResult Function( CheckoutSelectCustomer value)  selectCustomer,required TResult Function( CheckoutAddServiceItem value)  addServiceItem,required TResult Function( CheckoutRemoveServiceItem value)  removeServiceItem,required TResult Function( CheckoutUpdateServiceItemQuantity value)  updateServiceItemQuantity,required TResult Function( CheckoutSelectPerfume value)  selectPerfume,required TResult Function( CheckoutSelectDiscount value)  selectDiscount,required TResult Function( CheckoutUpdateNotes value)  updateNotes,required TResult Function( CheckoutSubmitOrder value)  submitOrder,}){
final _that = this;
switch (_that) {
case CheckoutReset():
return reset(_that);case CheckoutSelectCustomer():
return selectCustomer(_that);case CheckoutAddServiceItem():
return addServiceItem(_that);case CheckoutRemoveServiceItem():
return removeServiceItem(_that);case CheckoutUpdateServiceItemQuantity():
return updateServiceItemQuantity(_that);case CheckoutSelectPerfume():
return selectPerfume(_that);case CheckoutSelectDiscount():
return selectDiscount(_that);case CheckoutUpdateNotes():
return updateNotes(_that);case CheckoutSubmitOrder():
return submitOrder(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CheckoutReset value)?  reset,TResult? Function( CheckoutSelectCustomer value)?  selectCustomer,TResult? Function( CheckoutAddServiceItem value)?  addServiceItem,TResult? Function( CheckoutRemoveServiceItem value)?  removeServiceItem,TResult? Function( CheckoutUpdateServiceItemQuantity value)?  updateServiceItemQuantity,TResult? Function( CheckoutSelectPerfume value)?  selectPerfume,TResult? Function( CheckoutSelectDiscount value)?  selectDiscount,TResult? Function( CheckoutUpdateNotes value)?  updateNotes,TResult? Function( CheckoutSubmitOrder value)?  submitOrder,}){
final _that = this;
switch (_that) {
case CheckoutReset() when reset != null:
return reset(_that);case CheckoutSelectCustomer() when selectCustomer != null:
return selectCustomer(_that);case CheckoutAddServiceItem() when addServiceItem != null:
return addServiceItem(_that);case CheckoutRemoveServiceItem() when removeServiceItem != null:
return removeServiceItem(_that);case CheckoutUpdateServiceItemQuantity() when updateServiceItemQuantity != null:
return updateServiceItemQuantity(_that);case CheckoutSelectPerfume() when selectPerfume != null:
return selectPerfume(_that);case CheckoutSelectDiscount() when selectDiscount != null:
return selectDiscount(_that);case CheckoutUpdateNotes() when updateNotes != null:
return updateNotes(_that);case CheckoutSubmitOrder() when submitOrder != null:
return submitOrder(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  reset,TResult Function( Customer? customer)?  selectCustomer,TResult Function( int serviceId,  ServiceVariant serviceVariant,  double quantity)?  addServiceItem,TResult Function( int index)?  removeServiceItem,TResult Function( int index,  double quantity)?  updateServiceItemQuantity,TResult Function( PerfumeModel? perfume)?  selectPerfume,TResult Function( DiscountModel? discount)?  selectDiscount,TResult Function( String notes)?  updateNotes,TResult Function( int outletId)?  submitOrder,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CheckoutReset() when reset != null:
return reset();case CheckoutSelectCustomer() when selectCustomer != null:
return selectCustomer(_that.customer);case CheckoutAddServiceItem() when addServiceItem != null:
return addServiceItem(_that.serviceId,_that.serviceVariant,_that.quantity);case CheckoutRemoveServiceItem() when removeServiceItem != null:
return removeServiceItem(_that.index);case CheckoutUpdateServiceItemQuantity() when updateServiceItemQuantity != null:
return updateServiceItemQuantity(_that.index,_that.quantity);case CheckoutSelectPerfume() when selectPerfume != null:
return selectPerfume(_that.perfume);case CheckoutSelectDiscount() when selectDiscount != null:
return selectDiscount(_that.discount);case CheckoutUpdateNotes() when updateNotes != null:
return updateNotes(_that.notes);case CheckoutSubmitOrder() when submitOrder != null:
return submitOrder(_that.outletId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  reset,required TResult Function( Customer? customer)  selectCustomer,required TResult Function( int serviceId,  ServiceVariant serviceVariant,  double quantity)  addServiceItem,required TResult Function( int index)  removeServiceItem,required TResult Function( int index,  double quantity)  updateServiceItemQuantity,required TResult Function( PerfumeModel? perfume)  selectPerfume,required TResult Function( DiscountModel? discount)  selectDiscount,required TResult Function( String notes)  updateNotes,required TResult Function( int outletId)  submitOrder,}) {final _that = this;
switch (_that) {
case CheckoutReset():
return reset();case CheckoutSelectCustomer():
return selectCustomer(_that.customer);case CheckoutAddServiceItem():
return addServiceItem(_that.serviceId,_that.serviceVariant,_that.quantity);case CheckoutRemoveServiceItem():
return removeServiceItem(_that.index);case CheckoutUpdateServiceItemQuantity():
return updateServiceItemQuantity(_that.index,_that.quantity);case CheckoutSelectPerfume():
return selectPerfume(_that.perfume);case CheckoutSelectDiscount():
return selectDiscount(_that.discount);case CheckoutUpdateNotes():
return updateNotes(_that.notes);case CheckoutSubmitOrder():
return submitOrder(_that.outletId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  reset,TResult? Function( Customer? customer)?  selectCustomer,TResult? Function( int serviceId,  ServiceVariant serviceVariant,  double quantity)?  addServiceItem,TResult? Function( int index)?  removeServiceItem,TResult? Function( int index,  double quantity)?  updateServiceItemQuantity,TResult? Function( PerfumeModel? perfume)?  selectPerfume,TResult? Function( DiscountModel? discount)?  selectDiscount,TResult? Function( String notes)?  updateNotes,TResult? Function( int outletId)?  submitOrder,}) {final _that = this;
switch (_that) {
case CheckoutReset() when reset != null:
return reset();case CheckoutSelectCustomer() when selectCustomer != null:
return selectCustomer(_that.customer);case CheckoutAddServiceItem() when addServiceItem != null:
return addServiceItem(_that.serviceId,_that.serviceVariant,_that.quantity);case CheckoutRemoveServiceItem() when removeServiceItem != null:
return removeServiceItem(_that.index);case CheckoutUpdateServiceItemQuantity() when updateServiceItemQuantity != null:
return updateServiceItemQuantity(_that.index,_that.quantity);case CheckoutSelectPerfume() when selectPerfume != null:
return selectPerfume(_that.perfume);case CheckoutSelectDiscount() when selectDiscount != null:
return selectDiscount(_that.discount);case CheckoutUpdateNotes() when updateNotes != null:
return updateNotes(_that.notes);case CheckoutSubmitOrder() when submitOrder != null:
return submitOrder(_that.outletId);case _:
  return null;

}
}

}

/// @nodoc


class CheckoutReset implements CheckoutEvent {
  const CheckoutReset();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutReset);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CheckoutEvent.reset()';
}


}




/// @nodoc


class CheckoutSelectCustomer implements CheckoutEvent {
  const CheckoutSelectCustomer(this.customer);
  

 final  Customer? customer;

/// Create a copy of CheckoutEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckoutSelectCustomerCopyWith<CheckoutSelectCustomer> get copyWith => _$CheckoutSelectCustomerCopyWithImpl<CheckoutSelectCustomer>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutSelectCustomer&&(identical(other.customer, customer) || other.customer == customer));
}


@override
int get hashCode => Object.hash(runtimeType,customer);

@override
String toString() {
  return 'CheckoutEvent.selectCustomer(customer: $customer)';
}


}

/// @nodoc
abstract mixin class $CheckoutSelectCustomerCopyWith<$Res> implements $CheckoutEventCopyWith<$Res> {
  factory $CheckoutSelectCustomerCopyWith(CheckoutSelectCustomer value, $Res Function(CheckoutSelectCustomer) _then) = _$CheckoutSelectCustomerCopyWithImpl;
@useResult
$Res call({
 Customer? customer
});




}
/// @nodoc
class _$CheckoutSelectCustomerCopyWithImpl<$Res>
    implements $CheckoutSelectCustomerCopyWith<$Res> {
  _$CheckoutSelectCustomerCopyWithImpl(this._self, this._then);

  final CheckoutSelectCustomer _self;
  final $Res Function(CheckoutSelectCustomer) _then;

/// Create a copy of CheckoutEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? customer = freezed,}) {
  return _then(CheckoutSelectCustomer(
freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as Customer?,
  ));
}


}

/// @nodoc


class CheckoutAddServiceItem implements CheckoutEvent {
  const CheckoutAddServiceItem({required this.serviceId, required this.serviceVariant, required this.quantity});
  

 final  int serviceId;
 final  ServiceVariant serviceVariant;
 final  double quantity;

/// Create a copy of CheckoutEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckoutAddServiceItemCopyWith<CheckoutAddServiceItem> get copyWith => _$CheckoutAddServiceItemCopyWithImpl<CheckoutAddServiceItem>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutAddServiceItem&&(identical(other.serviceId, serviceId) || other.serviceId == serviceId)&&(identical(other.serviceVariant, serviceVariant) || other.serviceVariant == serviceVariant)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}


@override
int get hashCode => Object.hash(runtimeType,serviceId,serviceVariant,quantity);

@override
String toString() {
  return 'CheckoutEvent.addServiceItem(serviceId: $serviceId, serviceVariant: $serviceVariant, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class $CheckoutAddServiceItemCopyWith<$Res> implements $CheckoutEventCopyWith<$Res> {
  factory $CheckoutAddServiceItemCopyWith(CheckoutAddServiceItem value, $Res Function(CheckoutAddServiceItem) _then) = _$CheckoutAddServiceItemCopyWithImpl;
@useResult
$Res call({
 int serviceId, ServiceVariant serviceVariant, double quantity
});




}
/// @nodoc
class _$CheckoutAddServiceItemCopyWithImpl<$Res>
    implements $CheckoutAddServiceItemCopyWith<$Res> {
  _$CheckoutAddServiceItemCopyWithImpl(this._self, this._then);

  final CheckoutAddServiceItem _self;
  final $Res Function(CheckoutAddServiceItem) _then;

/// Create a copy of CheckoutEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? serviceId = null,Object? serviceVariant = null,Object? quantity = null,}) {
  return _then(CheckoutAddServiceItem(
serviceId: null == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as int,serviceVariant: null == serviceVariant ? _self.serviceVariant : serviceVariant // ignore: cast_nullable_to_non_nullable
as ServiceVariant,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc


class CheckoutRemoveServiceItem implements CheckoutEvent {
  const CheckoutRemoveServiceItem(this.index);
  

 final  int index;

/// Create a copy of CheckoutEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckoutRemoveServiceItemCopyWith<CheckoutRemoveServiceItem> get copyWith => _$CheckoutRemoveServiceItemCopyWithImpl<CheckoutRemoveServiceItem>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutRemoveServiceItem&&(identical(other.index, index) || other.index == index));
}


@override
int get hashCode => Object.hash(runtimeType,index);

@override
String toString() {
  return 'CheckoutEvent.removeServiceItem(index: $index)';
}


}

/// @nodoc
abstract mixin class $CheckoutRemoveServiceItemCopyWith<$Res> implements $CheckoutEventCopyWith<$Res> {
  factory $CheckoutRemoveServiceItemCopyWith(CheckoutRemoveServiceItem value, $Res Function(CheckoutRemoveServiceItem) _then) = _$CheckoutRemoveServiceItemCopyWithImpl;
@useResult
$Res call({
 int index
});




}
/// @nodoc
class _$CheckoutRemoveServiceItemCopyWithImpl<$Res>
    implements $CheckoutRemoveServiceItemCopyWith<$Res> {
  _$CheckoutRemoveServiceItemCopyWithImpl(this._self, this._then);

  final CheckoutRemoveServiceItem _self;
  final $Res Function(CheckoutRemoveServiceItem) _then;

/// Create a copy of CheckoutEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? index = null,}) {
  return _then(CheckoutRemoveServiceItem(
null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class CheckoutUpdateServiceItemQuantity implements CheckoutEvent {
  const CheckoutUpdateServiceItemQuantity({required this.index, required this.quantity});
  

 final  int index;
 final  double quantity;

/// Create a copy of CheckoutEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckoutUpdateServiceItemQuantityCopyWith<CheckoutUpdateServiceItemQuantity> get copyWith => _$CheckoutUpdateServiceItemQuantityCopyWithImpl<CheckoutUpdateServiceItemQuantity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutUpdateServiceItemQuantity&&(identical(other.index, index) || other.index == index)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}


@override
int get hashCode => Object.hash(runtimeType,index,quantity);

@override
String toString() {
  return 'CheckoutEvent.updateServiceItemQuantity(index: $index, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class $CheckoutUpdateServiceItemQuantityCopyWith<$Res> implements $CheckoutEventCopyWith<$Res> {
  factory $CheckoutUpdateServiceItemQuantityCopyWith(CheckoutUpdateServiceItemQuantity value, $Res Function(CheckoutUpdateServiceItemQuantity) _then) = _$CheckoutUpdateServiceItemQuantityCopyWithImpl;
@useResult
$Res call({
 int index, double quantity
});




}
/// @nodoc
class _$CheckoutUpdateServiceItemQuantityCopyWithImpl<$Res>
    implements $CheckoutUpdateServiceItemQuantityCopyWith<$Res> {
  _$CheckoutUpdateServiceItemQuantityCopyWithImpl(this._self, this._then);

  final CheckoutUpdateServiceItemQuantity _self;
  final $Res Function(CheckoutUpdateServiceItemQuantity) _then;

/// Create a copy of CheckoutEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? index = null,Object? quantity = null,}) {
  return _then(CheckoutUpdateServiceItemQuantity(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc


class CheckoutSelectPerfume implements CheckoutEvent {
  const CheckoutSelectPerfume(this.perfume);
  

 final  PerfumeModel? perfume;

/// Create a copy of CheckoutEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckoutSelectPerfumeCopyWith<CheckoutSelectPerfume> get copyWith => _$CheckoutSelectPerfumeCopyWithImpl<CheckoutSelectPerfume>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutSelectPerfume&&(identical(other.perfume, perfume) || other.perfume == perfume));
}


@override
int get hashCode => Object.hash(runtimeType,perfume);

@override
String toString() {
  return 'CheckoutEvent.selectPerfume(perfume: $perfume)';
}


}

/// @nodoc
abstract mixin class $CheckoutSelectPerfumeCopyWith<$Res> implements $CheckoutEventCopyWith<$Res> {
  factory $CheckoutSelectPerfumeCopyWith(CheckoutSelectPerfume value, $Res Function(CheckoutSelectPerfume) _then) = _$CheckoutSelectPerfumeCopyWithImpl;
@useResult
$Res call({
 PerfumeModel? perfume
});




}
/// @nodoc
class _$CheckoutSelectPerfumeCopyWithImpl<$Res>
    implements $CheckoutSelectPerfumeCopyWith<$Res> {
  _$CheckoutSelectPerfumeCopyWithImpl(this._self, this._then);

  final CheckoutSelectPerfume _self;
  final $Res Function(CheckoutSelectPerfume) _then;

/// Create a copy of CheckoutEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? perfume = freezed,}) {
  return _then(CheckoutSelectPerfume(
freezed == perfume ? _self.perfume : perfume // ignore: cast_nullable_to_non_nullable
as PerfumeModel?,
  ));
}


}

/// @nodoc


class CheckoutSelectDiscount implements CheckoutEvent {
  const CheckoutSelectDiscount(this.discount);
  

 final  DiscountModel? discount;

/// Create a copy of CheckoutEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckoutSelectDiscountCopyWith<CheckoutSelectDiscount> get copyWith => _$CheckoutSelectDiscountCopyWithImpl<CheckoutSelectDiscount>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutSelectDiscount&&(identical(other.discount, discount) || other.discount == discount));
}


@override
int get hashCode => Object.hash(runtimeType,discount);

@override
String toString() {
  return 'CheckoutEvent.selectDiscount(discount: $discount)';
}


}

/// @nodoc
abstract mixin class $CheckoutSelectDiscountCopyWith<$Res> implements $CheckoutEventCopyWith<$Res> {
  factory $CheckoutSelectDiscountCopyWith(CheckoutSelectDiscount value, $Res Function(CheckoutSelectDiscount) _then) = _$CheckoutSelectDiscountCopyWithImpl;
@useResult
$Res call({
 DiscountModel? discount
});




}
/// @nodoc
class _$CheckoutSelectDiscountCopyWithImpl<$Res>
    implements $CheckoutSelectDiscountCopyWith<$Res> {
  _$CheckoutSelectDiscountCopyWithImpl(this._self, this._then);

  final CheckoutSelectDiscount _self;
  final $Res Function(CheckoutSelectDiscount) _then;

/// Create a copy of CheckoutEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? discount = freezed,}) {
  return _then(CheckoutSelectDiscount(
freezed == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as DiscountModel?,
  ));
}


}

/// @nodoc


class CheckoutUpdateNotes implements CheckoutEvent {
  const CheckoutUpdateNotes(this.notes);
  

 final  String notes;

/// Create a copy of CheckoutEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckoutUpdateNotesCopyWith<CheckoutUpdateNotes> get copyWith => _$CheckoutUpdateNotesCopyWithImpl<CheckoutUpdateNotes>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutUpdateNotes&&(identical(other.notes, notes) || other.notes == notes));
}


@override
int get hashCode => Object.hash(runtimeType,notes);

@override
String toString() {
  return 'CheckoutEvent.updateNotes(notes: $notes)';
}


}

/// @nodoc
abstract mixin class $CheckoutUpdateNotesCopyWith<$Res> implements $CheckoutEventCopyWith<$Res> {
  factory $CheckoutUpdateNotesCopyWith(CheckoutUpdateNotes value, $Res Function(CheckoutUpdateNotes) _then) = _$CheckoutUpdateNotesCopyWithImpl;
@useResult
$Res call({
 String notes
});




}
/// @nodoc
class _$CheckoutUpdateNotesCopyWithImpl<$Res>
    implements $CheckoutUpdateNotesCopyWith<$Res> {
  _$CheckoutUpdateNotesCopyWithImpl(this._self, this._then);

  final CheckoutUpdateNotes _self;
  final $Res Function(CheckoutUpdateNotes) _then;

/// Create a copy of CheckoutEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? notes = null,}) {
  return _then(CheckoutUpdateNotes(
null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CheckoutSubmitOrder implements CheckoutEvent {
  const CheckoutSubmitOrder(this.outletId);
  

 final  int outletId;

/// Create a copy of CheckoutEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckoutSubmitOrderCopyWith<CheckoutSubmitOrder> get copyWith => _$CheckoutSubmitOrderCopyWithImpl<CheckoutSubmitOrder>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutSubmitOrder&&(identical(other.outletId, outletId) || other.outletId == outletId));
}


@override
int get hashCode => Object.hash(runtimeType,outletId);

@override
String toString() {
  return 'CheckoutEvent.submitOrder(outletId: $outletId)';
}


}

/// @nodoc
abstract mixin class $CheckoutSubmitOrderCopyWith<$Res> implements $CheckoutEventCopyWith<$Res> {
  factory $CheckoutSubmitOrderCopyWith(CheckoutSubmitOrder value, $Res Function(CheckoutSubmitOrder) _then) = _$CheckoutSubmitOrderCopyWithImpl;
@useResult
$Res call({
 int outletId
});




}
/// @nodoc
class _$CheckoutSubmitOrderCopyWithImpl<$Res>
    implements $CheckoutSubmitOrderCopyWith<$Res> {
  _$CheckoutSubmitOrderCopyWithImpl(this._self, this._then);

  final CheckoutSubmitOrder _self;
  final $Res Function(CheckoutSubmitOrder) _then;

/// Create a copy of CheckoutEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? outletId = null,}) {
  return _then(CheckoutSubmitOrder(
null == outletId ? _self.outletId : outletId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
