// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SearchEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SearchEvent()';
}


}

/// @nodoc
class $SearchEventCopyWith<$Res>  {
$SearchEventCopyWith(SearchEvent _, $Res Function(SearchEvent) __);
}


/// Adds pattern-matching-related methods to [SearchEvent].
extension SearchEventPatterns on SearchEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SearchFetch value)?  search,TResult Function( SearchReset value)?  reset,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SearchFetch() when search != null:
return search(_that);case SearchReset() when reset != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SearchFetch value)  search,required TResult Function( SearchReset value)  reset,}){
final _that = this;
switch (_that) {
case SearchFetch():
return search(_that);case SearchReset():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SearchFetch value)?  search,TResult? Function( SearchReset value)?  reset,}){
final _that = this;
switch (_that) {
case SearchFetch() when search != null:
return search(_that);case SearchReset() when reset != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int outletId,  String query,  int page,  bool showLoading,  bool reset)?  search,TResult Function()?  reset,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SearchFetch() when search != null:
return search(_that.outletId,_that.query,_that.page,_that.showLoading,_that.reset);case SearchReset() when reset != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int outletId,  String query,  int page,  bool showLoading,  bool reset)  search,required TResult Function()  reset,}) {final _that = this;
switch (_that) {
case SearchFetch():
return search(_that.outletId,_that.query,_that.page,_that.showLoading,_that.reset);case SearchReset():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int outletId,  String query,  int page,  bool showLoading,  bool reset)?  search,TResult? Function()?  reset,}) {final _that = this;
switch (_that) {
case SearchFetch() when search != null:
return search(_that.outletId,_that.query,_that.page,_that.showLoading,_that.reset);case SearchReset() when reset != null:
return reset();case _:
  return null;

}
}

}

/// @nodoc


class SearchFetch implements SearchEvent {
  const SearchFetch({required this.outletId, required this.query, this.page = 1, this.showLoading = true, this.reset = true});
  

 final  int outletId;
 final  String query;
@JsonKey() final  int page;
@JsonKey() final  bool showLoading;
@JsonKey() final  bool reset;

/// Create a copy of SearchEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchFetchCopyWith<SearchFetch> get copyWith => _$SearchFetchCopyWithImpl<SearchFetch>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchFetch&&(identical(other.outletId, outletId) || other.outletId == outletId)&&(identical(other.query, query) || other.query == query)&&(identical(other.page, page) || other.page == page)&&(identical(other.showLoading, showLoading) || other.showLoading == showLoading)&&(identical(other.reset, reset) || other.reset == reset));
}


@override
int get hashCode => Object.hash(runtimeType,outletId,query,page,showLoading,reset);

@override
String toString() {
  return 'SearchEvent.search(outletId: $outletId, query: $query, page: $page, showLoading: $showLoading, reset: $reset)';
}


}

/// @nodoc
abstract mixin class $SearchFetchCopyWith<$Res> implements $SearchEventCopyWith<$Res> {
  factory $SearchFetchCopyWith(SearchFetch value, $Res Function(SearchFetch) _then) = _$SearchFetchCopyWithImpl;
@useResult
$Res call({
 int outletId, String query, int page, bool showLoading, bool reset
});




}
/// @nodoc
class _$SearchFetchCopyWithImpl<$Res>
    implements $SearchFetchCopyWith<$Res> {
  _$SearchFetchCopyWithImpl(this._self, this._then);

  final SearchFetch _self;
  final $Res Function(SearchFetch) _then;

/// Create a copy of SearchEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? outletId = null,Object? query = null,Object? page = null,Object? showLoading = null,Object? reset = null,}) {
  return _then(SearchFetch(
outletId: null == outletId ? _self.outletId : outletId // ignore: cast_nullable_to_non_nullable
as int,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,showLoading: null == showLoading ? _self.showLoading : showLoading // ignore: cast_nullable_to_non_nullable
as bool,reset: null == reset ? _self.reset : reset // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class SearchReset implements SearchEvent {
  const SearchReset();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchReset);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SearchEvent.reset()';
}


}




// dart format on
