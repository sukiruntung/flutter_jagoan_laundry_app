import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../data/model/order_response_model.dart';

part 'payment_state.freezed.dart';

@freezed
abstract class PaymentState with _$PaymentState {
  const factory PaymentState({
    Order? order,
    @Default(false) bool isLoading,
    String? error,
    String? message,
  }) = _PaymentState;

  const PaymentState._();
}