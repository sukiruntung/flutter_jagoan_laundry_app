import '../../../data/model/add_payment_method_request_model.dart';

abstract class PaymentMethodEvent {
  const PaymentMethodEvent();
}

class PaymentMethodFetch extends PaymentMethodEvent {
  final String token;
  final int outletId;

  const PaymentMethodFetch({
    required this.token,
    required this.outletId,
  });
}

class PaymentMethodCreate extends PaymentMethodEvent {
  final String token;
  final int outletId;
  final AddPaymentMethodRequestModel request;

  const PaymentMethodCreate({
    required this.token,
    required this.outletId,
    required this.request,
  });
}

class PaymentMethodUpdate extends PaymentMethodEvent {
  final String token;
  final int outletId;
  final int paymentMethodId;
  final AddPaymentMethodRequestModel request;

  const PaymentMethodUpdate({
    required this.token,
    required this.outletId,
    required this.paymentMethodId,
    required this.request,
  });
}

class PaymentMethodDelete extends PaymentMethodEvent {
  final String token;
  final int outletId;
  final int paymentMethodId;

  const PaymentMethodDelete({
    required this.token,
    required this.outletId,
    required this.paymentMethodId,
  });
}

class PaymentMethodReset extends PaymentMethodEvent {
  const PaymentMethodReset();
}