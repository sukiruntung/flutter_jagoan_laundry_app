import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;

import '../../core/constants/config.dart';
import '../model/consumer_report_model.dart';

class ConsumerReportRemoteDatasource {
  ConsumerReportRemoteDatasource({http.Client? client})
    : _client = client ?? http.Client();

  final http.Client _client;

  Future<Either<String, ConsumerReportResponse>> getConsumerReport({
    required String token,
    required int outletId,
    String? search,
    String? status,
    String? dateFrom,
    String? dateTo,
  }) async {
    try {
      final queryParameters = <String, String>{};

      if (search != null && search.isNotEmpty) {
        queryParameters['search'] = search;
      }

      if (status != null && status.isNotEmpty) {
        queryParameters['status'] = status;
      }

      if (dateFrom != null && dateFrom.isNotEmpty) {
        queryParameters['date_from'] = dateFrom;
      }

      if (dateTo != null && dateTo.isNotEmpty) {
        queryParameters['date_to'] = dateTo;
      }

      final uri = Uri.parse('${Config.apiUrl}/outlets/$outletId/dashboard/customer-search')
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
        return Right(ConsumerReportResponse.fromJson(responseBody));
      }

      final Map<String, dynamic>? errorBody = response.body.isNotEmpty
          ? jsonDecode(response.body) as Map<String, dynamic>?
          : null;

      final errorMessage = _mapErrorMessage(response.statusCode, errorBody);
      return Left(errorMessage);
    } catch (e) {
      return Left('Network error: Failed to fetch consumer report - ${e.toString()}');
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