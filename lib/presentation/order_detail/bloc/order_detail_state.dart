import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../data/model/order_response_model.dart';

part 'order_detail_state.freezed.dart';

@freezed
abstract class OrderDetailState with _$OrderDetailState {
  const factory OrderDetailState({
    Order? order,
    @Default(false) bool isLoading,
    @Default(false) bool isUpdatingStatus,
    String? error,
    String? message,
  }) = _OrderDetailState;

  const OrderDetailState._();
}