import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;

import '../../core/constants/config.dart';
import '../model/expense_model.dart';

class ExpenseRemoteDatasource {
  ExpenseRemoteDatasource({http.Client? client})
      : _client = client ?? http.Client();

  final http.Client _client;

  Future<Either<String, ExpenseResponseModel>> createExpense({
    required String token,
    required int outletId,
    required ExpenseRequestModel request,
  }) async {
    try {
      final uri = Uri.parse('${Config.apiUrl}/outlets/$outletId/expenses');
      final requestBody = request.toJson();

      final response = await _client.post(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(requestBody),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = jsonDecode(response.body);
        return Right(ExpenseResponseModel.fromJson(responseData));
      } else {
        final errorData = jsonDecode(response.body);
        final errorMessage = errorData['message'] ?? 'Terjadi kesalahan';
        return Left(errorMessage);
      }
    } catch (e) {
      return Left('Gagal membuat pengeluaran: ${e.toString()}');
    }
  }

  void dispose() {
    _client.close();
  }
}