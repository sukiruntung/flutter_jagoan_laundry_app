// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'staff_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StaffEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StaffEvent()';
}


}

/// @nodoc
class $StaffEventCopyWith<$Res>  {
$StaffEventCopyWith(StaffEvent _, $Res Function(StaffEvent) __);
}


/// Adds pattern-matching-related methods to [StaffEvent].
extension StaffEventPatterns on StaffEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StaffFetchStaff value)?  fetchStaff,TResult Function( StaffRefresh value)?  refresh,TResult Function( StaffClearError value)?  clearError,TResult Function( StaffReset value)?  reset,TResult Function( StaffInviteStaff value)?  inviteStaff,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StaffFetchStaff() when fetchStaff != null:
return fetchStaff(_that);case StaffRefresh() when refresh != null:
return refresh(_that);case StaffClearError() when clearError != null:
return clearError(_that);case StaffReset() when reset != null:
return reset(_that);case StaffInviteStaff() when inviteStaff != null:
return inviteStaff(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StaffFetchStaff value)  fetchStaff,required TResult Function( StaffRefresh value)  refresh,required TResult Function( StaffClearError value)  clearError,required TResult Function( StaffReset value)  reset,required TResult Function( StaffInviteStaff value)  inviteStaff,}){
final _that = this;
switch (_that) {
case StaffFetchStaff():
return fetchStaff(_that);case StaffRefresh():
return refresh(_that);case StaffClearError():
return clearError(_that);case StaffReset():
return reset(_that);case StaffInviteStaff():
return inviteStaff(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StaffFetchStaff value)?  fetchStaff,TResult? Function( StaffRefresh value)?  refresh,TResult? Function( StaffClearError value)?  clearError,TResult? Function( StaffReset value)?  reset,TResult? Function( StaffInviteStaff value)?  inviteStaff,}){
final _that = this;
switch (_that) {
case StaffFetchStaff() when fetchStaff != null:
return fetchStaff(_that);case StaffRefresh() when refresh != null:
return refresh(_that);case StaffClearError() when clearError != null:
return clearError(_that);case StaffReset() when reset != null:
return reset(_that);case StaffInviteStaff() when inviteStaff != null:
return inviteStaff(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String token,  int outletId,  bool showLoading)?  fetchStaff,TResult Function( String token,  int outletId)?  refresh,TResult Function()?  clearError,TResult Function()?  reset,TResult Function( String token,  int outletId,  AddStaffRequestModel request)?  inviteStaff,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StaffFetchStaff() when fetchStaff != null:
return fetchStaff(_that.token,_that.outletId,_that.showLoading);case StaffRefresh() when refresh != null:
return refresh(_that.token,_that.outletId);case StaffClearError() when clearError != null:
return clearError();case StaffReset() when reset != null:
return reset();case StaffInviteStaff() when inviteStaff != null:
return inviteStaff(_that.token,_that.outletId,_that.request);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String token,  int outletId,  bool showLoading)  fetchStaff,required TResult Function( String token,  int outletId)  refresh,required TResult Function()  clearError,required TResult Function()  reset,required TResult Function( String token,  int outletId,  AddStaffRequestModel request)  inviteStaff,}) {final _that = this;
switch (_that) {
case StaffFetchStaff():
return fetchStaff(_that.token,_that.outletId,_that.showLoading);case StaffRefresh():
return refresh(_that.token,_that.outletId);case StaffClearError():
return clearError();case StaffReset():
return reset();case StaffInviteStaff():
return inviteStaff(_that.token,_that.outletId,_that.request);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String token,  int outletId,  bool showLoading)?  fetchStaff,TResult? Function( String token,  int outletId)?  refresh,TResult? Function()?  clearError,TResult? Function()?  reset,TResult? Function( String token,  int outletId,  AddStaffRequestModel request)?  inviteStaff,}) {final _that = this;
switch (_that) {
case StaffFetchStaff() when fetchStaff != null:
return fetchStaff(_that.token,_that.outletId,_that.showLoading);case StaffRefresh() when refresh != null:
return refresh(_that.token,_that.outletId);case StaffClearError() when clearError != null:
return clearError();case StaffReset() when reset != null:
return reset();case StaffInviteStaff() when inviteStaff != null:
return inviteStaff(_that.token,_that.outletId,_that.request);case _:
  return null;

}
}

}

/// @nodoc


class StaffFetchStaff implements StaffEvent {
  const StaffFetchStaff({required this.token, required this.outletId, this.showLoading = true});
  

 final  String token;
 final  int outletId;
@JsonKey() final  bool showLoading;

/// Create a copy of StaffEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffFetchStaffCopyWith<StaffFetchStaff> get copyWith => _$StaffFetchStaffCopyWithImpl<StaffFetchStaff>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffFetchStaff&&(identical(other.token, token) || other.token == token)&&(identical(other.outletId, outletId) || other.outletId == outletId)&&(identical(other.showLoading, showLoading) || other.showLoading == showLoading));
}


@override
int get hashCode => Object.hash(runtimeType,token,outletId,showLoading);

@override
String toString() {
  return 'StaffEvent.fetchStaff(token: $token, outletId: $outletId, showLoading: $showLoading)';
}


}

/// @nodoc
abstract mixin class $StaffFetchStaffCopyWith<$Res> implements $StaffEventCopyWith<$Res> {
  factory $StaffFetchStaffCopyWith(StaffFetchStaff value, $Res Function(StaffFetchStaff) _then) = _$StaffFetchStaffCopyWithImpl;
@useResult
$Res call({
 String token, int outletId, bool showLoading
});




}
/// @nodoc
class _$StaffFetchStaffCopyWithImpl<$Res>
    implements $StaffFetchStaffCopyWith<$Res> {
  _$StaffFetchStaffCopyWithImpl(this._self, this._then);

  final StaffFetchStaff _self;
  final $Res Function(StaffFetchStaff) _then;

/// Create a copy of StaffEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? token = null,Object? outletId = null,Object? showLoading = null,}) {
  return _then(StaffFetchStaff(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,outletId: null == outletId ? _self.outletId : outletId // ignore: cast_nullable_to_non_nullable
as int,showLoading: null == showLoading ? _self.showLoading : showLoading // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class StaffRefresh implements StaffEvent {
  const StaffRefresh({required this.token, required this.outletId});
  

 final  String token;
 final  int outletId;

/// Create a copy of StaffEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffRefreshCopyWith<StaffRefresh> get copyWith => _$StaffRefreshCopyWithImpl<StaffRefresh>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffRefresh&&(identical(other.token, token) || other.token == token)&&(identical(other.outletId, outletId) || other.outletId == outletId));
}


@override
int get hashCode => Object.hash(runtimeType,token,outletId);

@override
String toString() {
  return 'StaffEvent.refresh(token: $token, outletId: $outletId)';
}


}

/// @nodoc
abstract mixin class $StaffRefreshCopyWith<$Res> implements $StaffEventCopyWith<$Res> {
  factory $StaffRefreshCopyWith(StaffRefresh value, $Res Function(StaffRefresh) _then) = _$StaffRefreshCopyWithImpl;
@useResult
$Res call({
 String token, int outletId
});




}
/// @nodoc
class _$StaffRefreshCopyWithImpl<$Res>
    implements $StaffRefreshCopyWith<$Res> {
  _$StaffRefreshCopyWithImpl(this._self, this._then);

  final StaffRefresh _self;
  final $Res Function(StaffRefresh) _then;

/// Create a copy of StaffEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? token = null,Object? outletId = null,}) {
  return _then(StaffRefresh(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,outletId: null == outletId ? _self.outletId : outletId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class StaffClearError implements StaffEvent {
  const StaffClearError();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffClearError);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StaffEvent.clearError()';
}


}




/// @nodoc


class StaffReset implements StaffEvent {
  const StaffReset();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffReset);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StaffEvent.reset()';
}


}




/// @nodoc


class StaffInviteStaff implements StaffEvent {
  const StaffInviteStaff({required this.token, required this.outletId, required this.request});
  

 final  String token;
 final  int outletId;
 final  AddStaffRequestModel request;

/// Create a copy of StaffEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffInviteStaffCopyWith<StaffInviteStaff> get copyWith => _$StaffInviteStaffCopyWithImpl<StaffInviteStaff>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffInviteStaff&&(identical(other.token, token) || other.token == token)&&(identical(other.outletId, outletId) || other.outletId == outletId)&&(identical(other.request, request) || other.request == request));
}


@override
int get hashCode => Object.hash(runtimeType,token,outletId,request);

@override
String toString() {
  return 'StaffEvent.inviteStaff(token: $token, outletId: $outletId, request: $request)';
}


}

/// @nodoc
abstract mixin class $StaffInviteStaffCopyWith<$Res> implements $StaffEventCopyWith<$Res> {
  factory $StaffInviteStaffCopyWith(StaffInviteStaff value, $Res Function(StaffInviteStaff) _then) = _$StaffInviteStaffCopyWithImpl;
@useResult
$Res call({
 String token, int outletId, AddStaffRequestModel request
});




}
/// @nodoc
class _$StaffInviteStaffCopyWithImpl<$Res>
    implements $StaffInviteStaffCopyWith<$Res> {
  _$StaffInviteStaffCopyWithImpl(this._self, this._then);

  final StaffInviteStaff _self;
  final $Res Function(StaffInviteStaff) _then;

/// Create a copy of StaffEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? token = null,Object? outletId = null,Object? request = null,}) {
  return _then(StaffInviteStaff(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,outletId: null == outletId ? _self.outletId : outletId // ignore: cast_nullable_to_non_nullable
as int,request: null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as AddStaffRequestModel,
  ));
}


}

// dart format on
