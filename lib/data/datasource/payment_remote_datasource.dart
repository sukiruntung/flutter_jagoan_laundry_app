import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;

import '../../core/constants/config.dart';
import '../model/order_response_model.dart';
import '../model/payment_request_model.dart';

class PaymentRemoteDatasource {
  PaymentRemoteDatasource({http.Client? client})
      : _client = client ?? http.Client();

  final http.Client _client;

  Future<Either<String, OrderResponse>> payOrder({
    required String token,
    required int outletId,
    required int orderId,
    required PaymentRequestModel request,
  }) async {
    try {
      final uri = Uri.parse('${Config.apiUrl}/outlets/$outletId/orders/$orderId/pay');
      final requestBody = request.toJson();

      // Debug logging
      print('=== PAYMENT API REQUEST ===');
      print('URL: $uri');
      print('Request Body: ${jsonEncode(requestBody)}');
      print('===========================');

      final response = await _client.post(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(requestBody),
      );

      print('=== PAYMENT API RESPONSE ===');
      print('Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');
      print('=============================');

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = jsonDecode(response.body);
        return Right(OrderResponse.fromJson(responseData));
      } else {
        final errorData = jsonDecode(response.body);
        final errorMessage = errorData['message'] ?? 'Terjadi kesalahan';
        return Left(errorMessage);
      }
    } catch (e) {
      print('Payment Error: ${e.toString()}');
      return Left('Gagal memproses pembayaran: ${e.toString()}');
    }
  }

  void dispose() {
    _client.close();
  }
}