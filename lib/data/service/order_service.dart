import 'package:dartz/dartz.dart';

import '../datasource/order_remote_datasource.dart';
import '../model/order_request_model.dart';
import '../model/order_response_model.dart';

class OrderService {
  OrderService({OrderRemoteDatasource? remoteDatasource})
    : _remoteDatasource = remoteDatasource ?? OrderRemoteDatasource();

  final OrderRemoteDatasource _remoteDatasource;

  Future<Either<String, OrderResponse>> createOrder({
    required String token,
    required int outletId,
    required OrderRequestModel request,
  }) {
    return _remoteDatasource.createOrder(
      token: token,
      outletId: outletId,
      request: request,
    );
  }

  Future<Either<String, OrderResponse>> updateOrderStatus({
    required String token,
    required int outletId,
    required int orderId,
    required String status,
  }) {
    return _remoteDatasource.updateOrderStatus(
      token: token,
      outletId: outletId,
      orderId: orderId,
      status: status,
    );
  }

  void dispose() {
    _remoteDatasource.dispose();
  }
}