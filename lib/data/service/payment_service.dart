import 'package:dartz/dartz.dart';

import '../datasource/payment_remote_datasource.dart';
import '../model/order_response_model.dart';
import '../model/payment_request_model.dart';

class PaymentService {
  PaymentService({PaymentRemoteDatasource? remoteDatasource})
      : _remoteDatasource = remoteDatasource ?? PaymentRemoteDatasource();

  final PaymentRemoteDatasource _remoteDatasource;

  Future<Either<String, OrderResponse>> payOrder({
    required String token,
    required int outletId,
    required int orderId,
    required PaymentRequestModel request,
  }) {
    return _remoteDatasource.payOrder(
      token: token,
      outletId: outletId,
      orderId: orderId,
      request: request,
    );
  }

  void dispose() {
    _remoteDatasource.dispose();
  }
}