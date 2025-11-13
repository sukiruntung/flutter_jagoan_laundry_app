import 'package:dartz/dartz.dart';

import '../datasource/order_list_remote_datasource.dart';
import '../model/order_response_model.dart';

class OrderListService {
  OrderListService({OrderListRemoteDatasource? remoteDatasource})
    : _remoteDatasource = remoteDatasource ?? OrderListRemoteDatasource();

  final OrderListRemoteDatasource _remoteDatasource;

  Future<Either<String, OrdersListResponse>> getOrderList({
    required String token,
    required int outletId,
    String? tab,
    int? page,
  }) {
    return _remoteDatasource.getOrderList(
      token: token,
      outletId: outletId,
      tab: tab,
      page: page,
    );
  }

  Future<Either<String, OrdersListResponse>> searchOrders({
    required String token,
    required int outletId,
    required String query,
    int? page,
  }) {
    return _remoteDatasource.searchOrders(
      token: token,
      outletId: outletId,
      query: query,
      page: page,
    );
  }

  void dispose() {
    _remoteDatasource.dispose();
  }
}