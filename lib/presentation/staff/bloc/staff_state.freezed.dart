// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'staff_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StaffState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StaffState()';
}


}

/// @nodoc
class $StaffStateCopyWith<$Res>  {
$StaffStateCopyWith(StaffState _, $Res Function(StaffState) __);
}


/// Adds pattern-matching-related methods to [StaffState].
extension StaffStatePatterns on StaffState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StaffInitial value)?  initial,TResult Function( StaffLoading value)?  loading,TResult Function( StaffSuccess value)?  success,TResult Function( StaffFailed value)?  failed,TResult Function( StaffInviting value)?  inviting,TResult Function( StaffInviteSuccess value)?  inviteSuccess,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StaffInitial() when initial != null:
return initial(_that);case StaffLoading() when loading != null:
return loading(_that);case StaffSuccess() when success != null:
return success(_that);case StaffFailed() when failed != null:
return failed(_that);case StaffInviting() when inviting != null:
return inviting(_that);case StaffInviteSuccess() when inviteSuccess != null:
return inviteSuccess(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StaffInitial value)  initial,required TResult Function( StaffLoading value)  loading,required TResult Function( StaffSuccess value)  success,required TResult Function( StaffFailed value)  failed,required TResult Function( StaffInviting value)  inviting,required TResult Function( StaffInviteSuccess value)  inviteSuccess,}){
final _that = this;
switch (_that) {
case StaffInitial():
return initial(_that);case StaffLoading():
return loading(_that);case StaffSuccess():
return success(_that);case StaffFailed():
return failed(_that);case StaffInviting():
return inviting(_that);case StaffInviteSuccess():
return inviteSuccess(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StaffInitial value)?  initial,TResult? Function( StaffLoading value)?  loading,TResult? Function( StaffSuccess value)?  success,TResult? Function( StaffFailed value)?  failed,TResult? Function( StaffInviting value)?  inviting,TResult? Function( StaffInviteSuccess value)?  inviteSuccess,}){
final _that = this;
switch (_that) {
case StaffInitial() when initial != null:
return initial(_that);case StaffLoading() when loading != null:
return loading(_that);case StaffSuccess() when success != null:
return success(_that);case StaffFailed() when failed != null:
return failed(_that);case StaffInviting() when inviting != null:
return inviting(_that);case StaffInviteSuccess() when inviteSuccess != null:
return inviteSuccess(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( StaffData staffData,  String? message)?  success,TResult Function( String message)?  failed,TResult Function()?  inviting,TResult Function( AddStaffResponseModel response,  String? message)?  inviteSuccess,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StaffInitial() when initial != null:
return initial();case StaffLoading() when loading != null:
return loading();case StaffSuccess() when success != null:
return success(_that.staffData,_that.message);case StaffFailed() when failed != null:
return failed(_that.message);case StaffInviting() when inviting != null:
return inviting();case StaffInviteSuccess() when inviteSuccess != null:
return inviteSuccess(_that.response,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( StaffData staffData,  String? message)  success,required TResult Function( String message)  failed,required TResult Function()  inviting,required TResult Function( AddStaffResponseModel response,  String? message)  inviteSuccess,}) {final _that = this;
switch (_that) {
case StaffInitial():
return initial();case StaffLoading():
return loading();case StaffSuccess():
return success(_that.staffData,_that.message);case StaffFailed():
return failed(_that.message);case StaffInviting():
return inviting();case StaffInviteSuccess():
return inviteSuccess(_that.response,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( StaffData staffData,  String? message)?  success,TResult? Function( String message)?  failed,TResult? Function()?  inviting,TResult? Function( AddStaffResponseModel response,  String? message)?  inviteSuccess,}) {final _that = this;
switch (_that) {
case StaffInitial() when initial != null:
return initial();case StaffLoading() when loading != null:
return loading();case StaffSuccess() when success != null:
return success(_that.staffData,_that.message);case StaffFailed() when failed != null:
return failed(_that.message);case StaffInviting() when inviting != null:
return inviting();case StaffInviteSuccess() when inviteSuccess != null:
return inviteSuccess(_that.response,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class StaffInitial implements StaffState {
  const StaffInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StaffState.initial()';
}


}




/// @nodoc


class StaffLoading implements StaffState {
  const StaffLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StaffState.loading()';
}


}




/// @nodoc


class StaffSuccess implements StaffState {
  const StaffSuccess({required this.staffData, this.message});
  

 final  StaffData staffData;
 final  String? message;

/// Create a copy of StaffState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffSuccessCopyWith<StaffSuccess> get copyWith => _$StaffSuccessCopyWithImpl<StaffSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffSuccess&&(identical(other.staffData, staffData) || other.staffData == staffData)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,staffData,message);

@override
String toString() {
  return 'StaffState.success(staffData: $staffData, message: $message)';
}


}

/// @nodoc
abstract mixin class $StaffSuccessCopyWith<$Res> implements $StaffStateCopyWith<$Res> {
  factory $StaffSuccessCopyWith(StaffSuccess value, $Res Function(StaffSuccess) _then) = _$StaffSuccessCopyWithImpl;
@useResult
$Res call({
 StaffData staffData, String? message
});




}
/// @nodoc
class _$StaffSuccessCopyWithImpl<$Res>
    implements $StaffSuccessCopyWith<$Res> {
  _$StaffSuccessCopyWithImpl(this._self, this._then);

  final StaffSuccess _self;
  final $Res Function(StaffSuccess) _then;

/// Create a copy of StaffState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? staffData = null,Object? message = freezed,}) {
  return _then(StaffSuccess(
staffData: null == staffData ? _self.staffData : staffData // ignore: cast_nullable_to_non_nullable
as StaffData,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class StaffFailed implements StaffState {
  const StaffFailed(this.message);
  

 final  String message;

/// Create a copy of StaffState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffFailedCopyWith<StaffFailed> get copyWith => _$StaffFailedCopyWithImpl<StaffFailed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffFailed&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'StaffState.failed(message: $message)';
}


}

/// @nodoc
abstract mixin class $StaffFailedCopyWith<$Res> implements $StaffStateCopyWith<$Res> {
  factory $StaffFailedCopyWith(StaffFailed value, $Res Function(StaffFailed) _then) = _$StaffFailedCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$StaffFailedCopyWithImpl<$Res>
    implements $StaffFailedCopyWith<$Res> {
  _$StaffFailedCopyWithImpl(this._self, this._then);

  final StaffFailed _self;
  final $Res Function(StaffFailed) _then;

/// Create a copy of StaffState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(StaffFailed(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class StaffInviting implements StaffState {
  const StaffInviting();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffInviting);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StaffState.inviting()';
}


}




/// @nodoc


class StaffInviteSuccess implements StaffState {
  const StaffInviteSuccess({required this.response, this.message});
  

 final  AddStaffResponseModel response;
 final  String? message;

/// Create a copy of StaffState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffInviteSuccessCopyWith<StaffInviteSuccess> get copyWith => _$StaffInviteSuccessCopyWithImpl<StaffInviteSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffInviteSuccess&&(identical(other.response, response) || other.response == response)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,response,message);

@override
String toString() {
  return 'StaffState.inviteSuccess(response: $response, message: $message)';
}


}

/// @nodoc
abstract mixin class $StaffInviteSuccessCopyWith<$Res> implements $StaffStateCopyWith<$Res> {
  factory $StaffInviteSuccessCopyWith(StaffInviteSuccess value, $Res Function(StaffInviteSuccess) _then) = _$StaffInviteSuccessCopyWithImpl;
@useResult
$Res call({
 AddStaffResponseModel response, String? message
});




}
/// @nodoc
class _$StaffInviteSuccessCopyWithImpl<$Res>
    implements $StaffInviteSuccessCopyWith<$Res> {
  _$StaffInviteSuccessCopyWithImpl(this._self, this._then);

  final StaffInviteSuccess _self;
  final $Res Function(StaffInviteSuccess) _then;

/// Create a copy of StaffState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? response = null,Object? message = freezed,}) {
  return _then(StaffInviteSuccess(
response: null == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as AddStaffResponseModel,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
