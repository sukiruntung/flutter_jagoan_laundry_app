import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../data/model/order_response_model.dart';

part 'order_list_state.freezed.dart';

@freezed
abstract class OrderListState with _$OrderListState {
  const factory OrderListState({
    @Default(false) bool isLoading,
    @Default(<Order>[]) List<Order> orders,
    Links? links,
    Meta? meta,
    String? message,
    String? error,
    @Default(false) bool hasMore,
  }) = _OrderListState;

  const OrderListState._();
}