import 'package:dartz/dartz.dart';

import '../datasource/expense_remote_datasource.dart';
import '../model/expense_model.dart';

class ExpenseService {
  ExpenseService({ExpenseRemoteDatasource? remoteDatasource})
      : _remoteDatasource = remoteDatasource ?? ExpenseRemoteDatasource();

  final ExpenseRemoteDatasource _remoteDatasource;

  Future<Either<String, ExpenseResponseModel>> createExpense({
    required String token,
    required int outletId,
    required ExpenseRequestModel request,
  }) {
    return _remoteDatasource.createExpense(
      token: token,
      outletId: outletId,
      request: request,
    );
  }

  void dispose() {
    _remoteDatasource.dispose();
  }
}