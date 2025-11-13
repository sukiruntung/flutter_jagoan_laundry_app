import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;

import '../../core/constants/config.dart';
import '../model/order_response_model.dart';

class OrderListRemoteDatasource {
  OrderListRemoteDatasource({http.Client? client})
    : _client = client ?? http.Client();

  final http.Client _client;

  Future<Either<String, OrdersListResponse>> getOrderList({
    required String token,
    required int outletId,
    String? tab,
    int? page,
  }) async {
    try {
      // Build query parameters
      final queryParams = <String, String>{};
      if (tab != null) queryParams['tab'] = tab;
      if (page != null) queryParams['page'] = page.toString();

      final uri = Uri.parse(
        '${Config.apiUrl}/outlets/$outletId/orders?tab=ALL',
      ).replace(queryParameters: queryParams);

      final response = await _client.get(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        return Right(OrdersListResponse.fromJson(responseData));
      } else {
        final errorData = jsonDecode(response.body);
        final errorMessage = errorData['message'] ?? 'Terjadi kesalahan';
        return Left(errorMessage);
      }
    } catch (e) {
      return Left('Gagal mengambil daftar pesanan: ${e.toString()}');
    }
  }

  Future<Either<String, OrdersListResponse>> searchOrders({
    required String token,
    required int outletId,
    required String query,
    int? page,
  }) async {
    try {
      // Build query parameters
      final queryParams = <String, String>{'q': query};
      if (page != null) queryParams['page'] = page.toString();

      final uri = Uri.parse(
        '${Config.apiUrl}/outlets/$outletId/orders/search',
      ).replace(queryParameters: queryParams);

      print('SearchOrders API URL: $uri'); // Debug log
      print('SearchOrders Query: $query, OutletId: $outletId'); // Debug log

      final response = await _client.get(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      print(
        'SearchOrders Response Status: ${response.statusCode}',
      ); // Debug log

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        print('SearchOrders Response Data: $responseData'); // Debug log
        return Right(OrdersListResponse.fromJson(responseData));
      } else {
        final errorData = jsonDecode(response.body);
        final errorMessage = errorData['message'] ?? 'Terjadi kesalahan';
        print('SearchOrders Error: $errorMessage'); // Debug log
        return Left(errorMessage);
      }
    } catch (e) {
      print('SearchOrders Exception: $e'); // Debug log
      return Left('Gagal mencari pesanan: ${e.toString()}');
    }
  }

  void dispose() {
    _client.close();
  }
}
