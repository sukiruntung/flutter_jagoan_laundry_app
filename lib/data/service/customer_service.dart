import 'package:dartz/dartz.dart';

import '../datasource/customer_remote_datasource.dart';
import '../model/add_customer_request_model.dart';
import '../model/customer_model.dart';

class CustomerService {
  CustomerService({CustomerRemoteDatasource? remoteDatasource})
    : _remoteDatasource = remoteDatasource ?? CustomerRemoteDatasource();

  final CustomerRemoteDatasource _remoteDatasource;

  Future<Either<String, CustomerResponse>> fetchCustomers({
    required String token,
    required int outletId,
    String? search,
    int? perPage,
    int? page,
    bool? isActive,
  }) {
    return _remoteDatasource.getCustomers(
      token: token,
      outletId: outletId,
      search: search,
      perPage: perPage,
      page: page,
      isActive: isActive,
    );
  }

  Future<Either<String, Customer>> addCustomer({
    required String token,
    required int outletId,
    required AddCustomerRequestModel request,
  }) {
    return _remoteDatasource.addCustomer(
      token: token,
      outletId: outletId,
      request: request,
    );
  }

  void dispose() {
    _remoteDatasource.dispose();
  }
}
