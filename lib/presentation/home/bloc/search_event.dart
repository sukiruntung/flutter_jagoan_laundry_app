import 'package:freezed_annotation/freezed_annotation.dart';

part 'search_event.freezed.dart';

@freezed
class SearchEvent with _$SearchEvent {
  const factory SearchEvent.search({
    required int outletId,
    required String query,
    @Default(1) int page,
    @Default(true) bool showLoading,
    @Default(true) bool reset,
  }) = SearchFetch;

  const factory SearchEvent.reset() = SearchReset;
}