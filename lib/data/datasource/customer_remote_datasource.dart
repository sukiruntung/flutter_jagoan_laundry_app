import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;

import '../../core/constants/config.dart';
import '../model/add_customer_request_model.dart';
import '../model/customer_model.dart';

class CustomerRemoteDatasource {
  CustomerRemoteDatasource({http.Client? client})
    : _client = client ?? http.Client();

  final http.Client _client;

  Future<Either<String, CustomerResponse>> getCustomers({
    required String token,
    required int outletId,
    String? search,
    int? perPage,
    int? page,
    bool? isActive,
  }) async {
    try {
      final queryParameters = <String, String>{};

      if (search != null && search.isNotEmpty) {
        queryParameters['search'] = search;
      }

      if (perPage != null) {
        queryParameters['per_page'] = perPage.toString();
      }

      if (page != null) {
        queryParameters['page'] = page.toString();
      }

      if (isActive != null) {
        queryParameters['is_active'] = isActive.toString();
      }

      final uri = Uri.parse('${Config.apiUrl}/outlets/$outletId/customers')
          .replace(queryParameters: queryParameters.isEmpty ? null : queryParameters);

      final response = await _client.get(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        return Right(CustomerResponse.fromJson(responseBody));
      }

      final Map<String, dynamic>? errorBody = response.body.isNotEmpty
          ? jsonDecode(response.body) as Map<String, dynamic>?
          : null;

      final errorMessage = _mapErrorMessage(response.statusCode, errorBody);
      return Left(errorMessage);
    } catch (e) {
      return Left('Network error: Failed to fetch customers - ${e.toString()}');
    }
  }

  Future<Either<String, Customer>> addCustomer({
    required String token,
    required int outletId,
    required AddCustomerRequestModel request,
  }) async {
    try {
      final uri = Uri.parse('${Config.apiUrl}/outlets/$outletId/customers');

      final response = await _client.post(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(request.toJson()),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        final data = responseBody['data'] as Map<String, dynamic>?;

        if (data == null) {
          return const Left('Invalid response structure: missing data field');
        }

        return Right(Customer.fromJson(data));
      }

      final Map<String, dynamic>? errorBody = response.body.isNotEmpty
          ? jsonDecode(response.body) as Map<String, dynamic>?
          : null;

      final errorMessage = _mapErrorMessage(response.statusCode, errorBody);
      return Left(errorMessage);
    } catch (e) {
      return Left('Network error: Failed to create customer - ${e.toString()}');
    }
  }

  String _mapErrorMessage(int statusCode, Map<String, dynamic>? errorBody) {
    switch (statusCode) {
      case 400:
        return errorBody?['message'] ?? 'Bad request.';
      case 401:
        return 'Unauthorized. Please login again.';
      case 403:
        return 'Access forbidden. Please check your permissions.';
      case 404:
        return 'Resource not found.';
      case 422:
        if (errorBody != null) {
          if (errorBody['message'] is String) {
            return errorBody['message'] as String;
          }
          if (errorBody['errors'] is Map) {
            final errors = errorBody['errors'] as Map;
            if (errors.isNotEmpty) {
              final firstKey = errors.keys.first;
              final firstError = errors[firstKey];
              if (firstError is List && firstError.isNotEmpty) {
                return firstError.first.toString();
              }
            }
          }
        }
        return 'Validation error.';
      case 429:
        return 'Too many requests. Please try again later.';
      case 500:
        return 'Server error. Please try again later.';
      default:
        return 'Request failed with status: $statusCode';
    }
  }

  void dispose() {
    _client.close();
  }
}
