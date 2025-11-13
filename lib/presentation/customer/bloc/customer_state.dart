import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../data/model/customer_model.dart';

part 'customer_state.freezed.dart';

@freezed
abstract class CustomerState with _$CustomerState {
  const factory CustomerState({
    @Default(false) bool isLoading,
    @Default(false) bool isSubmitting,
    @Default(<Customer>[]) List<Customer> customers,
    CustomerPagination? pagination,
    String? message,
    String? error,
    @Default(false) bool isSearching,
    @Default(false) bool hasMore,
  }) = _CustomerState;

  const CustomerState._();
}
