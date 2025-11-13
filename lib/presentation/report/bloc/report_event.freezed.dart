// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'report_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReportEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReportEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReportEvent()';
}


}

/// @nodoc
class $ReportEventCopyWith<$Res>  {
$ReportEventCopyWith(ReportEvent _, $Res Function(ReportEvent) __);
}


/// Adds pattern-matching-related methods to [ReportEvent].
extension ReportEventPatterns on ReportEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ReportFetchDailyReport value)?  fetchDailyReport,TResult Function( ReportReset value)?  reset,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ReportFetchDailyReport() when fetchDailyReport != null:
return fetchDailyReport(_that);case ReportReset() when reset != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ReportFetchDailyReport value)  fetchDailyReport,required TResult Function( ReportReset value)  reset,}){
final _that = this;
switch (_that) {
case ReportFetchDailyReport():
return fetchDailyReport(_that);case ReportReset():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ReportFetchDailyReport value)?  fetchDailyReport,TResult? Function( ReportReset value)?  reset,}){
final _that = this;
switch (_that) {
case ReportFetchDailyReport() when fetchDailyReport != null:
return fetchDailyReport(_that);case ReportReset() when reset != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int outletId)?  fetchDailyReport,TResult Function()?  reset,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ReportFetchDailyReport() when fetchDailyReport != null:
return fetchDailyReport(_that.outletId);case ReportReset() when reset != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int outletId)  fetchDailyReport,required TResult Function()  reset,}) {final _that = this;
switch (_that) {
case ReportFetchDailyReport():
return fetchDailyReport(_that.outletId);case ReportReset():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int outletId)?  fetchDailyReport,TResult? Function()?  reset,}) {final _that = this;
switch (_that) {
case ReportFetchDailyReport() when fetchDailyReport != null:
return fetchDailyReport(_that.outletId);case ReportReset() when reset != null:
return reset();case _:
  return null;

}
}

}

/// @nodoc


class ReportFetchDailyReport implements ReportEvent {
  const ReportFetchDailyReport({required this.outletId});
  

 final  int outletId;

/// Create a copy of ReportEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReportFetchDailyReportCopyWith<ReportFetchDailyReport> get copyWith => _$ReportFetchDailyReportCopyWithImpl<ReportFetchDailyReport>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReportFetchDailyReport&&(identical(other.outletId, outletId) || other.outletId == outletId));
}


@override
int get hashCode => Object.hash(runtimeType,outletId);

@override
String toString() {
  return 'ReportEvent.fetchDailyReport(outletId: $outletId)';
}


}

/// @nodoc
abstract mixin class $ReportFetchDailyReportCopyWith<$Res> implements $ReportEventCopyWith<$Res> {
  factory $ReportFetchDailyReportCopyWith(ReportFetchDailyReport value, $Res Function(ReportFetchDailyReport) _then) = _$ReportFetchDailyReportCopyWithImpl;
@useResult
$Res call({
 int outletId
});




}
/// @nodoc
class _$ReportFetchDailyReportCopyWithImpl<$Res>
    implements $ReportFetchDailyReportCopyWith<$Res> {
  _$ReportFetchDailyReportCopyWithImpl(this._self, this._then);

  final ReportFetchDailyReport _self;
  final $Res Function(ReportFetchDailyReport) _then;

/// Create a copy of ReportEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? outletId = null,}) {
  return _then(ReportFetchDailyReport(
outletId: null == outletId ? _self.outletId : outletId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class ReportReset implements ReportEvent {
  const ReportReset();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReportReset);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReportEvent.reset()';
}


}




// dart format on
