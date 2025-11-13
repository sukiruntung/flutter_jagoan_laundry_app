import 'package:dartz/dartz.dart';
import '../datasource/payment_method_remote_datasource.dart';
import '../model/payment_method_model.dart';
import '../model/add_payment_method_request_model.dart';

class PaymentMethodService {
  final PaymentMethodRemoteDatasource _remoteDatasource;

  PaymentMethodService({PaymentMethodRemoteDatasource? remoteDatasource})
      : _remoteDatasource = remoteDatasource ?? PaymentMethodRemoteDatasource();

  /// Get payment methods for a specific outlet
  Future<Either<String, List<PaymentMethodModel>>> getPaymentMethods(
    String token,
    int outletId,
  ) async {
    return await _remoteDatasource.getPaymentMethods(token, outletId);
  }

  /// Create a new payment method
  Future<Either<String, PaymentMethodModel>> createPaymentMethod(
    String token,
    int outletId,
    AddPaymentMethodRequestModel request,
  ) async {
    return await _remoteDatasource.createPaymentMethod(
      token,
      outletId,
      request,
    );
  }

  /// Update an existing payment method
  Future<Either<String, PaymentMethodModel>> updatePaymentMethod(
    String token,
    int outletId,
    int paymentMethodId,
    AddPaymentMethodRequestModel request,
  ) async {
    return await _remoteDatasource.updatePaymentMethod(
      token,
      outletId,
      paymentMethodId,
      request,
    );
  }

  /// Delete a payment method
  Future<Either<String, bool>> deletePaymentMethod(
    String token,
    int outletId,
    int paymentMethodId,
  ) async {
    return await _remoteDatasource.deletePaymentMethod(
      token,
      outletId,
      paymentMethodId,
    );
  }

  /// Dispose resources
  void dispose() {
    _remoteDatasource.dispose();
  }
}