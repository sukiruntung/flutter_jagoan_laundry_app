import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_event.freezed.dart';

@freezed
class PaymentEvent with _$PaymentEvent {
  const factory PaymentEvent.payOrder({
    required int outletId,
    required int orderId,
    required int paymentMethodId,
    required int amount,
  }) = PaymentPayOrder;

  const factory PaymentEvent.reset() = PaymentReset;
}