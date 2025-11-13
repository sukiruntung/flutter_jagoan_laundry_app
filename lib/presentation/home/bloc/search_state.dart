import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../data/model/order_response_model.dart';

part 'search_state.freezed.dart';

@freezed
abstract class SearchState with _$SearchState {
  const factory SearchState({
    @Default(false) bool isLoading,
    @Default(<Order>[]) List<Order> orders,
    Links? links,
    Meta? meta,
    String? message,
    String? error,
    @Default(false) bool hasMore,
    @Default('') String query,
  }) = _SearchState;

  const SearchState._();
}