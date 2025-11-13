// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'outlet_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OutletState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OutletState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OutletState()';
}


}

/// @nodoc
class $OutletStateCopyWith<$Res>  {
$OutletStateCopyWith(OutletState _, $Res Function(OutletState) __);
}


/// Adds pattern-matching-related methods to [OutletState].
extension OutletStatePatterns on OutletState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( OutletInitial value)?  initial,TResult Function( OutletLoading value)?  loading,TResult Function( OutletSuccess value)?  success,TResult Function( OutletFailed value)?  failed,TResult Function( OutletListLoading value)?  listLoading,TResult Function( OutletListSuccess value)?  listSuccess,required TResult orElse(),}){
final _that = this;
switch (_that) {
case OutletInitial() when initial != null:
return initial(_that);case OutletLoading() when loading != null:
return loading(_that);case OutletSuccess() when success != null:
return success(_that);case OutletFailed() when failed != null:
return failed(_that);case OutletListLoading() when listLoading != null:
return listLoading(_that);case OutletListSuccess() when listSuccess != null:
return listSuccess(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( OutletInitial value)  initial,required TResult Function( OutletLoading value)  loading,required TResult Function( OutletSuccess value)  success,required TResult Function( OutletFailed value)  failed,required TResult Function( OutletListLoading value)  listLoading,required TResult Function( OutletListSuccess value)  listSuccess,}){
final _that = this;
switch (_that) {
case OutletInitial():
return initial(_that);case OutletLoading():
return loading(_that);case OutletSuccess():
return success(_that);case OutletFailed():
return failed(_that);case OutletListLoading():
return listLoading(_that);case OutletListSuccess():
return listSuccess(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( OutletInitial value)?  initial,TResult? Function( OutletLoading value)?  loading,TResult? Function( OutletSuccess value)?  success,TResult? Function( OutletFailed value)?  failed,TResult? Function( OutletListLoading value)?  listLoading,TResult? Function( OutletListSuccess value)?  listSuccess,}){
final _that = this;
switch (_that) {
case OutletInitial() when initial != null:
return initial(_that);case OutletLoading() when loading != null:
return loading(_that);case OutletSuccess() when success != null:
return success(_that);case OutletFailed() when failed != null:
return failed(_that);case OutletListLoading() when listLoading != null:
return listLoading(_that);case OutletListSuccess() when listSuccess != null:
return listSuccess(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( OutletStatusModel outletStatus)?  success,TResult Function( String message)?  failed,TResult Function()?  listLoading,TResult Function( List<OutletModel> outlets,  OutletModel? activeOutlet,  String? message,  bool navigateToHome)?  listSuccess,required TResult orElse(),}) {final _that = this;
switch (_that) {
case OutletInitial() when initial != null:
return initial();case OutletLoading() when loading != null:
return loading();case OutletSuccess() when success != null:
return success(_that.outletStatus);case OutletFailed() when failed != null:
return failed(_that.message);case OutletListLoading() when listLoading != null:
return listLoading();case OutletListSuccess() when listSuccess != null:
return listSuccess(_that.outlets,_that.activeOutlet,_that.message,_that.navigateToHome);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( OutletStatusModel outletStatus)  success,required TResult Function( String message)  failed,required TResult Function()  listLoading,required TResult Function( List<OutletModel> outlets,  OutletModel? activeOutlet,  String? message,  bool navigateToHome)  listSuccess,}) {final _that = this;
switch (_that) {
case OutletInitial():
return initial();case OutletLoading():
return loading();case OutletSuccess():
return success(_that.outletStatus);case OutletFailed():
return failed(_that.message);case OutletListLoading():
return listLoading();case OutletListSuccess():
return listSuccess(_that.outlets,_that.activeOutlet,_that.message,_that.navigateToHome);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( OutletStatusModel outletStatus)?  success,TResult? Function( String message)?  failed,TResult? Function()?  listLoading,TResult? Function( List<OutletModel> outlets,  OutletModel? activeOutlet,  String? message,  bool navigateToHome)?  listSuccess,}) {final _that = this;
switch (_that) {
case OutletInitial() when initial != null:
return initial();case OutletLoading() when loading != null:
return loading();case OutletSuccess() when success != null:
return success(_that.outletStatus);case OutletFailed() when failed != null:
return failed(_that.message);case OutletListLoading() when listLoading != null:
return listLoading();case OutletListSuccess() when listSuccess != null:
return listSuccess(_that.outlets,_that.activeOutlet,_that.message,_that.navigateToHome);case _:
  return null;

}
}

}

/// @nodoc


class OutletInitial implements OutletState {
  const OutletInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OutletInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OutletState.initial()';
}


}




/// @nodoc


class OutletLoading implements OutletState {
  const OutletLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OutletLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OutletState.loading()';
}


}




/// @nodoc


class OutletSuccess implements OutletState {
  const OutletSuccess(this.outletStatus);
  

 final  OutletStatusModel outletStatus;

/// Create a copy of OutletState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OutletSuccessCopyWith<OutletSuccess> get copyWith => _$OutletSuccessCopyWithImpl<OutletSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OutletSuccess&&(identical(other.outletStatus, outletStatus) || other.outletStatus == outletStatus));
}


@override
int get hashCode => Object.hash(runtimeType,outletStatus);

@override
String toString() {
  return 'OutletState.success(outletStatus: $outletStatus)';
}


}

/// @nodoc
abstract mixin class $OutletSuccessCopyWith<$Res> implements $OutletStateCopyWith<$Res> {
  factory $OutletSuccessCopyWith(OutletSuccess value, $Res Function(OutletSuccess) _then) = _$OutletSuccessCopyWithImpl;
@useResult
$Res call({
 OutletStatusModel outletStatus
});




}
/// @nodoc
class _$OutletSuccessCopyWithImpl<$Res>
    implements $OutletSuccessCopyWith<$Res> {
  _$OutletSuccessCopyWithImpl(this._self, this._then);

  final OutletSuccess _self;
  final $Res Function(OutletSuccess) _then;

/// Create a copy of OutletState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? outletStatus = null,}) {
  return _then(OutletSuccess(
null == outletStatus ? _self.outletStatus : outletStatus // ignore: cast_nullable_to_non_nullable
as OutletStatusModel,
  ));
}


}

/// @nodoc


class OutletFailed implements OutletState {
  const OutletFailed(this.message);
  

 final  String message;

/// Create a copy of OutletState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OutletFailedCopyWith<OutletFailed> get copyWith => _$OutletFailedCopyWithImpl<OutletFailed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OutletFailed&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'OutletState.failed(message: $message)';
}


}

/// @nodoc
abstract mixin class $OutletFailedCopyWith<$Res> implements $OutletStateCopyWith<$Res> {
  factory $OutletFailedCopyWith(OutletFailed value, $Res Function(OutletFailed) _then) = _$OutletFailedCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$OutletFailedCopyWithImpl<$Res>
    implements $OutletFailedCopyWith<$Res> {
  _$OutletFailedCopyWithImpl(this._self, this._then);

  final OutletFailed _self;
  final $Res Function(OutletFailed) _then;

/// Create a copy of OutletState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(OutletFailed(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class OutletListLoading implements OutletState {
  const OutletListLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OutletListLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OutletState.listLoading()';
}


}




/// @nodoc


class OutletListSuccess implements OutletState {
  const OutletListSuccess({required final  List<OutletModel> outlets, this.activeOutlet, this.message, this.navigateToHome = false}): _outlets = outlets;
  

 final  List<OutletModel> _outlets;
 List<OutletModel> get outlets {
  if (_outlets is EqualUnmodifiableListView) return _outlets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_outlets);
}

 final  OutletModel? activeOutlet;
 final  String? message;
@JsonKey() final  bool navigateToHome;

/// Create a copy of OutletState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OutletListSuccessCopyWith<OutletListSuccess> get copyWith => _$OutletListSuccessCopyWithImpl<OutletListSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OutletListSuccess&&const DeepCollectionEquality().equals(other._outlets, _outlets)&&(identical(other.activeOutlet, activeOutlet) || other.activeOutlet == activeOutlet)&&(identical(other.message, message) || other.message == message)&&(identical(other.navigateToHome, navigateToHome) || other.navigateToHome == navigateToHome));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_outlets),activeOutlet,message,navigateToHome);

@override
String toString() {
  return 'OutletState.listSuccess(outlets: $outlets, activeOutlet: $activeOutlet, message: $message, navigateToHome: $navigateToHome)';
}


}

/// @nodoc
abstract mixin class $OutletListSuccessCopyWith<$Res> implements $OutletStateCopyWith<$Res> {
  factory $OutletListSuccessCopyWith(OutletListSuccess value, $Res Function(OutletListSuccess) _then) = _$OutletListSuccessCopyWithImpl;
@useResult
$Res call({
 List<OutletModel> outlets, OutletModel? activeOutlet, String? message, bool navigateToHome
});




}
/// @nodoc
class _$OutletListSuccessCopyWithImpl<$Res>
    implements $OutletListSuccessCopyWith<$Res> {
  _$OutletListSuccessCopyWithImpl(this._self, this._then);

  final OutletListSuccess _self;
  final $Res Function(OutletListSuccess) _then;

/// Create a copy of OutletState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? outlets = null,Object? activeOutlet = freezed,Object? message = freezed,Object? navigateToHome = null,}) {
  return _then(OutletListSuccess(
outlets: null == outlets ? _self._outlets : outlets // ignore: cast_nullable_to_non_nullable
as List<OutletModel>,activeOutlet: freezed == activeOutlet ? _self.activeOutlet : activeOutlet // ignore: cast_nullable_to_non_nullable
as OutletModel?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,navigateToHome: null == navigateToHome ? _self.navigateToHome : navigateToHome // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
