import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:dartz/dartz.dart';
import '../../core/constants/config.dart';
import '../model/payment_method_model.dart';
import '../model/add_payment_method_request_model.dart';

class PaymentMethodRemoteDatasource {
  final http.Client _client;

  PaymentMethodRemoteDatasource({http.Client? client})
      : _client = client ?? http.Client();

  /// Get payment methods by outlet ID
  Future<Either<String, List<PaymentMethodModel>>> getPaymentMethods(
    String token,
    int outletId,
  ) async {
    try {
      final url = Uri.parse('${Config.apiUrl}/outlets/$outletId/payment-methods');

      print('PaymentMethod API URL: $url');
      print('PaymentMethod Token: ${token.substring(0, 10)}...');
      print('PaymentMethod OutletId: $outletId');

      final response = await _client.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      print('PaymentMethod Response Status: ${response.statusCode}');
      print('PaymentMethod Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        final data = responseBody['data'];

        if (data == null) {
          return const Right(<PaymentMethodModel>[]);
        }

        if (data is! List) {
          return const Left('Invalid response structure: data should be a list');
        }

        final paymentMethods = data
            .map((dynamic item) =>
                PaymentMethodModel.fromJson(item as Map<String, dynamic>))
            .toList()
            .cast<PaymentMethodModel>();

        return Right(paymentMethods);
      }

      final Map<String, dynamic>? errorBody = response.body.isNotEmpty
          ? jsonDecode(response.body)
          : null;

      String errorMessage = 'Failed to fetch payment methods';

      switch (response.statusCode) {
        case 401:
          errorMessage = 'Unauthorized. Please login again.';
          break;
        case 403:
          errorMessage = 'Access forbidden. Please check your permissions.';
          break;
        case 404:
          errorMessage = 'Payment methods endpoint not found.';
          break;
        case 422:
          errorMessage = errorBody?['message'] ?? 'Validation error.';
          break;
        case 500:
          errorMessage = 'Server error. Please try again later.';
          break;
        default:
          errorMessage =
              'Failed to fetch payment methods with status: ${response.statusCode}';
      }

      return Left(errorMessage);
    } catch (e) {
      return Left('Network error: Failed to fetch payment methods - ${e.toString()}');
    }
  }

  /// Create a new payment method
  Future<Either<String, PaymentMethodModel>> createPaymentMethod(
    String token,
    int outletId,
    AddPaymentMethodRequestModel request,
  ) async {
    try {
      final url = Uri.parse('${Config.apiUrl}/outlets/$outletId/payment-methods');

      print('Create PaymentMethod API URL: $url');
      print('Create PaymentMethod Token: ${token.substring(0, 10)}...');
      print('Create PaymentMethod OutletId: $outletId');
      print('Create PaymentMethod Request: ${jsonEncode(request.toJson())}');

      final response = await _client.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(request.toJson()),
      );

      print('Create PaymentMethod Response Status: ${response.statusCode}');
      print('Create PaymentMethod Response Body: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        final data = responseBody['data'];

        if (data == null) {
          return const Left('Invalid response: no data received');
        }

        final paymentMethod = PaymentMethodModel.fromJson(data as Map<String, dynamic>);
        return Right(paymentMethod);
      }

      final Map<String, dynamic>? errorBody = response.body.isNotEmpty
          ? jsonDecode(response.body)
          : null;

      String errorMessage = 'Failed to create payment method';

      switch (response.statusCode) {
        case 401:
          errorMessage = 'Unauthorized. Please login again.';
          break;
        case 403:
          errorMessage = 'Access forbidden. Please check your permissions.';
          break;
        case 422:
          errorMessage = errorBody?['message'] ?? 'Validation error.';
          break;
        case 500:
          errorMessage = 'Server error. Please try again later.';
          break;
        default:
          errorMessage =
              'Failed to create payment method with status: ${response.statusCode}';
      }

      return Left(errorMessage);
    } catch (e) {
      return Left('Network error: Failed to create payment method - ${e.toString()}');
    }
  }

  /// Update an existing payment method
  Future<Either<String, PaymentMethodModel>> updatePaymentMethod(
    String token,
    int outletId,
    int paymentMethodId,
    AddPaymentMethodRequestModel request,
  ) async {
    try {
      final url = Uri.parse('${Config.apiUrl}/outlets/$outletId/payment-methods/$paymentMethodId');

      final response = await _client.put(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(request.toJson()),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        final data = responseBody['data'];

        if (data == null) {
          return const Left('Invalid response: no data received');
        }

        final paymentMethod = PaymentMethodModel.fromJson(data as Map<String, dynamic>);
        return Right(paymentMethod);
      }

      final Map<String, dynamic>? errorBody = response.body.isNotEmpty
          ? jsonDecode(response.body)
          : null;

      String errorMessage = 'Failed to update payment method';

      switch (response.statusCode) {
        case 401:
          errorMessage = 'Unauthorized. Please login again.';
          break;
        case 403:
          errorMessage = 'Access forbidden. Please check your permissions.';
          break;
        case 404:
          errorMessage = 'Payment method not found.';
          break;
        case 422:
          errorMessage = errorBody?['message'] ?? 'Validation error.';
          break;
        case 500:
          errorMessage = 'Server error. Please try again later.';
          break;
        default:
          errorMessage =
              'Failed to update payment method with status: ${response.statusCode}';
      }

      return Left(errorMessage);
    } catch (e) {
      return Left('Network error: Failed to update payment method - ${e.toString()}');
    }
  }

  /// Delete a payment method
  Future<Either<String, bool>> deletePaymentMethod(
    String token,
    int outletId,
    int paymentMethodId,
  ) async {
    try {
      final url = Uri.parse('${Config.apiUrl}/outlets/$outletId/payment-methods/$paymentMethodId');

      final response = await _client.delete(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        return const Right(true);
      }

      final Map<String, dynamic>? errorBody = response.body.isNotEmpty
          ? jsonDecode(response.body)
          : null;

      String errorMessage = 'Failed to delete payment method';

      switch (response.statusCode) {
        case 401:
          errorMessage = 'Unauthorized. Please login again.';
          break;
        case 403:
          errorMessage = 'Access forbidden. Please check your permissions.';
          break;
        case 404:
          errorMessage = 'Payment method not found.';
          break;
        case 422:
          errorMessage = errorBody?['message'] ?? 'Validation error.';
          break;
        case 500:
          errorMessage = 'Server error. Please try again later.';
          break;
        default:
          errorMessage =
              'Failed to delete payment method with status: ${response.statusCode}';
      }

      return Left(errorMessage);
    } catch (e) {
      return Left('Network error: Failed to delete payment method - ${e.toString()}');
    }
  }

  /// Dispose HTTP client
  void dispose() {
    _client.close();
  }
}