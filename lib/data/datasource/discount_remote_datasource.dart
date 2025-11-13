import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:dartz/dartz.dart';
import '../../core/constants/config.dart';
import '../model/discount_model.dart';

class DiscountRemoteDatasource {
  final http.Client _client;

  DiscountRemoteDatasource({http.Client? client})
      : _client = client ?? http.Client();

  /// Get discounts by outlet ID
  Future<Either<String, List<DiscountModel>>> getDiscounts(
    String token,
    int outletId,
  ) async {
    try {
      final url = Uri.parse('${Config.apiUrl}/outlets/$outletId/discounts');

      final response = await _client.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        final data = responseBody['data'];

        if (data == null) {
          return const Right(<DiscountModel>[]);
        }

        if (data is! List) {
          return const Left('Invalid response structure: data should be a list');
        }

        final discounts = data
            .map((dynamic item) =>
                DiscountModel.fromJson(item as Map<String, dynamic>))
            .toList()
            .cast<DiscountModel>();

        return Right(discounts);
      }

      final Map<String, dynamic>? errorBody = response.body.isNotEmpty
          ? jsonDecode(response.body)
          : null;

      String errorMessage = 'Failed to fetch discounts';

      switch (response.statusCode) {
        case 401:
          errorMessage = 'Unauthorized. Please login again.';
          break;
        case 403:
          errorMessage = 'Access forbidden. Please check your permissions.';
          break;
        case 404:
          errorMessage = 'Discounts endpoint not found.';
          break;
        case 422:
          errorMessage = errorBody?['message'] ?? 'Validation error.';
          break;
        case 500:
          errorMessage = 'Server error. Please try again later.';
          break;
        default:
          errorMessage =
              'Failed to fetch discounts with status: ${response.statusCode}';
      }

      return Left(errorMessage);
    } catch (e) {
      return Left('Network error: Failed to fetch discounts - ${e.toString()}');
    }
  }

  /// Create a new discount
  Future<Either<String, DiscountModel>> createDiscount(
    String token,
    int outletId, {
    required String name,
    required String type,
    required dynamic value,
    String? note,
    required bool isActive,
  }) async {
    try {
      final url = Uri.parse('${Config.apiUrl}/outlets/$outletId/discounts');

      final requestBody = {
        'name': name,
        'type': type,
        'value': value,
        'is_active': isActive,
      };

      if (note != null && note.isNotEmpty) {
        requestBody['note'] = note;
      }

      final response = await _client.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(requestBody),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        final data = responseBody['data'];

        if (data == null) {
          return const Left('Invalid response: no data received');
        }

        final discount = DiscountModel.fromJson(data as Map<String, dynamic>);
        return Right(discount);
      }

      final Map<String, dynamic>? errorBody = response.body.isNotEmpty
          ? jsonDecode(response.body)
          : null;

      String errorMessage = 'Failed to create discount';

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
              'Failed to create discount with status: ${response.statusCode}';
      }

      return Left(errorMessage);
    } catch (e) {
      return Left('Network error: Failed to create discount - ${e.toString()}');
    }
  }

  /// Update an existing discount
  Future<Either<String, DiscountModel>> updateDiscount(
    String token,
    int outletId,
    int discountId, {
    required String name,
    required String type,
    required dynamic value,
    String? note,
    required bool isActive,
  }) async {
    try {
      final url = Uri.parse('${Config.apiUrl}/outlets/$outletId/discounts/$discountId');

      final requestBody = {
        'name': name,
        'type': type,
        'value': value,
        'is_active': isActive,
      };

      if (note != null && note.isNotEmpty) {
        requestBody['note'] = note;
      }

      final response = await _client.put(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(requestBody),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        final data = responseBody['data'];

        if (data == null) {
          return const Left('Invalid response: no data received');
        }

        final discount = DiscountModel.fromJson(data as Map<String, dynamic>);
        return Right(discount);
      }

      final Map<String, dynamic>? errorBody = response.body.isNotEmpty
          ? jsonDecode(response.body)
          : null;

      String errorMessage = 'Failed to update discount';

      switch (response.statusCode) {
        case 401:
          errorMessage = 'Unauthorized. Please login again.';
          break;
        case 403:
          errorMessage = 'Access forbidden. Please check your permissions.';
          break;
        case 404:
          errorMessage = 'Discount not found.';
          break;
        case 422:
          errorMessage = errorBody?['message'] ?? 'Validation error.';
          break;
        case 500:
          errorMessage = 'Server error. Please try again later.';
          break;
        default:
          errorMessage =
              'Failed to update discount with status: ${response.statusCode}';
      }

      return Left(errorMessage);
    } catch (e) {
      return Left('Network error: Failed to update discount - ${e.toString()}');
    }
  }

  /// Delete a discount
  Future<Either<String, bool>> deleteDiscount(
    String token,
    int outletId,
    int discountId,
  ) async {
    try {
      final url = Uri.parse('${Config.apiUrl}/outlets/$outletId/discounts/$discountId');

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

      String errorMessage = 'Failed to delete discount';

      switch (response.statusCode) {
        case 401:
          errorMessage = 'Unauthorized. Please login again.';
          break;
        case 403:
          errorMessage = 'Access forbidden. Please check your permissions.';
          break;
        case 404:
          errorMessage = 'Discount not found.';
          break;
        case 422:
          errorMessage = errorBody?['message'] ?? 'Validation error.';
          break;
        case 500:
          errorMessage = 'Server error. Please try again later.';
          break;
        default:
          errorMessage =
              'Failed to delete discount with status: ${response.statusCode}';
      }

      return Left(errorMessage);
    } catch (e) {
      return Left('Network error: Failed to delete discount - ${e.toString()}');
    }
  }

  /// Dispose HTTP client
  void dispose() {
    _client.close();
  }
}