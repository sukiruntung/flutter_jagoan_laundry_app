import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:dartz/dartz.dart';
import '../../core/constants/config.dart';
import '../model/service_model.dart';

class ServiceRemoteDatasource {
  final http.Client _client;

  ServiceRemoteDatasource({http.Client? client})
      : _client = client ?? http.Client();

  /// Get services by outlet ID with optional search query
  Future<Either<String, List<ServiceModel>>> getServices(
    String token,
    int outletId, {
    String? searchQuery,
  }) async {
    try {
      final queryParams = searchQuery?.isNotEmpty == true ? '?q=$searchQuery' : '';
      final url = Uri.parse('${Config.apiUrl}/outlets/$outletId/services$queryParams');

      // Debug: Print get services request
      print('ServiceRemoteDatasource - Get Services');
      print('URL: $url');
      print('Token: $token');

      final response = await _client.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      // Debug: Print response
      print('Get Services Response Status: ${response.statusCode}');
      if (response.statusCode != 200) {
        print('Get Services Response Body: ${response.body}');
      }

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        final data = responseBody['data'];

        if (data == null) {
          return const Right(<ServiceModel>[]);
        }

        if (data is! List) {
          return const Left('Invalid response structure: data should be a list');
        }

        final services = data
            .map((dynamic item) =>
                ServiceModel.fromJson(item as Map<String, dynamic>))
            .toList()
            .cast<ServiceModel>();

        return Right(services);
      }

      final Map<String, dynamic>? errorBody = response.body.isNotEmpty
          ? jsonDecode(response.body)
          : null;

      String errorMessage = 'Failed to fetch services';

      switch (response.statusCode) {
        case 401:
          errorMessage = 'Unauthorized. Please login again.';
          break;
        case 403:
          errorMessage = 'Access forbidden. Please check your permissions.';
          break;
        case 404:
          errorMessage = 'Services endpoint not found.';
          break;
        case 422:
          errorMessage = errorBody?['message'] ?? 'Validation error.';
          break;
        case 500:
          errorMessage = 'Server error. Please try again later.';
          break;
        default:
          errorMessage =
              'Failed to fetch services with status: ${response.statusCode}';
      }

      return Left(errorMessage);
    } catch (e) {
      return Left('Network error: Failed to fetch services - ${e.toString()}');
    }
  }

  /// Create a new service
  Future<Either<String, ServiceModel>> createService(
    String token,
    int outletId, {
    required String name,
    required bool isActive,
  }) async {
    try {
      final url = Uri.parse('${Config.apiUrl}/outlets/$outletId/services');

      final requestBody = {
        'name': name,
        'is_active': isActive,
      };

      // Debug: Print request details
      print('ServiceRemoteDatasource - Create Service');
      print('URL: $url');
      print('Token: $token');
      print('Request Body: $requestBody');

      final response = await _client.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(requestBody),
      );

      // Debug: Print response details
      print('Response Status: ${response.statusCode}');
      print('Response Body: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        final data = responseBody['data'];

        if (data == null) {
          return const Left('Invalid response: no data received');
        }

        final service = ServiceModel.fromJson(data as Map<String, dynamic>);
        return Right(service);
      }

      final Map<String, dynamic>? errorBody = response.body.isNotEmpty
          ? jsonDecode(response.body)
          : null;

      String errorMessage = 'Failed to create service';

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
              'Failed to create service with status: ${response.statusCode}';
      }

      return Left(errorMessage);
    } catch (e) {
      return Left('Network error: Failed to create service - ${e.toString()}');
    }
  }

  /// Create a new service variant
  Future<Either<String, Map<String, dynamic>>> createServiceVariant(
    String token,
    int outletId,
    int serviceId, {
    required String name,
    required String unit,
    required double pricePerUnit,
    required int tatDurationHours,
    String note = '-',
    bool isActive = true,
  }) async {
    try {
      final url = Uri.parse('${Config.apiUrl}/outlets/$outletId/services/$serviceId/variants');

      final requestBody = {
        'service_id': serviceId,
        'unit': unit,
        'name': name,
        'price_per_unit': pricePerUnit,
        'tat_duration_hours': tatDurationHours,
        'note': note,
        'is_active': isActive,
      };

      // Debug: Print request details
      print('ServiceRemoteDatasource - Create Service Variant');
      print('URL: $url');
      print('Request Body: $requestBody');

      final response = await _client.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(requestBody),
      );

      // Debug: Print response details
      print('Response Status: ${response.statusCode}');
      print('Response Body: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        final data = responseBody['data'];

        if (data == null) {
          return const Left('Invalid response: no data received');
        }

        return Right(data as Map<String, dynamic>);
      }

      final Map<String, dynamic>? errorBody = response.body.isNotEmpty
          ? jsonDecode(response.body)
          : null;

      String errorMessage = 'Failed to create service variant';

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
              'Failed to create service variant with status: ${response.statusCode}';
      }

      return Left(errorMessage);
    } catch (e) {
      return Left('Network error: Failed to create service variant - ${e.toString()}');
    }
  }

  /// Update an existing service
  Future<Either<String, ServiceModel>> updateService(
    String token,
    int outletId,
    int serviceId, {
    required String name,
    required bool isActive,
  }) async {
    try {
      final url = Uri.parse('${Config.apiUrl}/outlets/$outletId/services/$serviceId');

      final response = await _client.put(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'name': name,
          'is_active': isActive,
        }),
      );

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        if (responseData['success'] == true && responseData['data'] != null) {
          return Right(ServiceModel.fromJson(responseData['data']));
        } else {
          return Left(responseData['message'] ?? 'Failed to update service');
        }
      }

      String errorMessage;
      switch (response.statusCode) {
        case 404:
          errorMessage = 'Service not found';
          break;
        case 422:
          final errorData = jsonDecode(response.body);
          errorMessage = errorData['message'] ?? 'Validation error';
          break;
        case 500:
          errorMessage = 'Server error. Please try again later.';
          break;
        default:
          errorMessage = 'Failed to update service with status: ${response.statusCode}';
      }

      return Left(errorMessage);
    } catch (e) {
      return Left('Network error: Failed to update service - ${e.toString()}');
    }
  }

  /// Update a service variant
  Future<Either<String, Map<String, dynamic>>> updateServiceVariant(
    String token,
    int outletId,
    int variantId, {
    required int serviceId,
    required String name,
    required String unit,
    required double pricePerUnit,
    required int tatDurationHours,
    String note = '-',
    bool isActive = true,
  }) async {
    try {
      final url = Uri.parse('${Config.apiUrl}/outlets/$outletId/service-variants/$variantId');

      final requestBody = {
        'service_id': serviceId,
        'unit': unit,
        'name': name,
        'price_per_unit': pricePerUnit,
        'tat_duration_hours': tatDurationHours,
        'note': note,
        'is_active': isActive,
      };

      print('ServiceRemoteDatasource - Update Service Variant');
      print('URL: $url');
      print('Request Body: $requestBody');

      final response = await _client.put(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(requestBody),
      );

      print('Response Status: ${response.statusCode}');
      print('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        final data = responseBody['data'];

        if (data == null) {
          return const Left('Invalid response: no data received');
        }

        return Right(data as Map<String, dynamic>);
      }

      final Map<String, dynamic>? errorBody = response.body.isNotEmpty
          ? jsonDecode(response.body)
          : null;

      String errorMessage = 'Failed to update service variant';

      switch (response.statusCode) {
        case 401:
          errorMessage = 'Unauthorized. Please login again.';
          break;
        case 403:
          errorMessage = 'Access forbidden. Please check your permissions.';
          break;
        case 404:
          errorMessage = 'Service variant not found.';
          break;
        case 422:
          errorMessage = errorBody?['message'] ?? 'Validation error.';
          break;
        case 500:
          errorMessage = 'Server error. Please try again later.';
          break;
        default:
          errorMessage =
              'Failed to update service variant with status: ${response.statusCode}';
      }

      return Left(errorMessage);
    } catch (e) {
      return Left('Network error: Failed to update service variant - ${e.toString()}');
    }
  }

  /// Delete a service
  Future<Either<String, bool>> deleteService(
    String token,
    int outletId,
    int serviceId,
  ) async {
    try {
      final url = Uri.parse('${Config.apiUrl}/outlets/$outletId/services/$serviceId');

      final response = await _client.delete(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        return Right(responseData['success'] == true);
      }

      String errorMessage;
      switch (response.statusCode) {
        case 404:
          errorMessage = 'Service not found';
          break;
        case 422:
          final errorData = jsonDecode(response.body);
          errorMessage = errorData['message'] ?? 'Cannot delete service';
          break;
        case 500:
          errorMessage = 'Server error. Please try again later.';
          break;
        default:
          errorMessage = 'Failed to delete service with status: ${response.statusCode}';
      }

      return Left(errorMessage);
    } catch (e) {
      return Left('Network error: Failed to delete service - ${e.toString()}');
    }
  }

  /// Dispose HTTP client
  void dispose() {
    _client.close();
  }
}