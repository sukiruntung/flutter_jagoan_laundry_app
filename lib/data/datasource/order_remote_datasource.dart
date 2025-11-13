import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;

import '../../core/constants/config.dart';
import '../model/order_request_model.dart';
import '../model/order_response_model.dart';

class OrderRemoteDatasource {
  OrderRemoteDatasource({http.Client? client})
    : _client = client ?? http.Client();

  final http.Client _client;

  Future<Either<String, OrderResponse>> createOrder({
    required String token,
    required int outletId,
    required OrderRequestModel request,
  }) async {
    try {
      final uri = Uri.parse('${Config.apiUrl}/outlets/$outletId/orders');
      final requestBody = request.toJson();

      // Debug logging
      print('=== ORDER API REQUEST ===');
      print('URL: $uri');
      print('Request Body: ${jsonEncode(requestBody)}');
      print('========================');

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
        return Right(OrderResponse.fromJson(responseData));
      } else {
        final errorData = jsonDecode(response.body);
        final errorMessage = errorData['message'] ?? 'Terjadi kesalahan';
        return Left(errorMessage);
      }
    } catch (e) {
      return Left('Gagal membuat pesanan: ${e.toString()}');
    }
  }

  Future<Either<String, OrderResponse>> updateOrderStatus({
    required String token,
    required int outletId,
    required int orderId,
    required String status,
  }) async {
    try {
      final uri = Uri.parse('${Config.apiUrl}/outlets/$outletId/orders/$orderId/status');
      final requestBody = {'to': status};

      // Debug logging
      print('=== ORDER STATUS UPDATE REQUEST ===');
      print('URL: $uri');
      print('Request Body: ${jsonEncode(requestBody)}');
      print('===================================');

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
        return Right(OrderResponse.fromJson(responseData));
      } else {
        final errorData = jsonDecode(response.body);
        final errorMessage = errorData['message'] ?? 'Terjadi kesalahan';
        return Left(errorMessage);
      }
    } catch (e) {
      return Left('Gagal mengubah status pesanan: ${e.toString()}');
    }
  }

  void dispose() {
    _client.close();
  }
}