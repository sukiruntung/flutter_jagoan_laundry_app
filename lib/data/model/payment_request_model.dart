class PaymentRequestModel {
  final int paymentMethodId;
  final int amount;

  PaymentRequestModel({
    required this.paymentMethodId,
    required this.amount,
  });

  Map<String, dynamic> toJson() => {
        'payment_method_id': paymentMethodId,
        'amount': amount,
      };
}