import '../../../data/model/payment_method_model.dart';

abstract class PaymentMethodState {
  const PaymentMethodState();
}

class PaymentMethodInitial extends PaymentMethodState {
  const PaymentMethodInitial();
}

class PaymentMethodLoading extends PaymentMethodState {
  const PaymentMethodLoading();
}

class PaymentMethodSuccess extends PaymentMethodState {
  final List<PaymentMethodModel> paymentMethods;
  final String? message;

  const PaymentMethodSuccess({
    required this.paymentMethods,
    this.message,
  });
}

class PaymentMethodFailed extends PaymentMethodState {
  final String message;

  const PaymentMethodFailed({
    required this.message,
  });
}

class PaymentMethodOperationLoading extends PaymentMethodState {
  const PaymentMethodOperationLoading();
}

class PaymentMethodOperationSuccess extends PaymentMethodState {
  final PaymentMethodModel? paymentMethod;
  final String message;

  const PaymentMethodOperationSuccess({
    this.paymentMethod,
    required this.message,
  });
}

class PaymentMethodOperationFailed extends PaymentMethodState {
  final String message;

  const PaymentMethodOperationFailed({
    required this.message,
  });
}