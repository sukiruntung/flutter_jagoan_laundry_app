import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:dartz/dartz.dart';
import '../../core/constants/config.dart';
import '../model/add_outlet_request_model.dart';
import '../model/outlet_model.dart';
import '../model/outlet_status_model.dart';

class OutletRemoteDatasource {
  final http.Client _client;

  OutletRemoteDatasource({http.Client? client})
    : _client = client ?? http.Client();

  /// Check outlet status by user token
  Future<Either<String, OutletStatusModel>> checkOutletStatus(
    String token,
  ) async {
    try {
      final url = Uri.parse('${Config.apiUrl}/outlets/check-status');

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

        // Validasi struktur response
        if (responseBody['data'] == null) {
          return const Left('Invalid response structure: missing data field');
        }

        final outletStatus = OutletStatusModel.fromJson(responseBody['data']);
        return Right(outletStatus);
      } else {
        // Handle different error status codes
        final Map<String, dynamic>? errorBody = response.body.isNotEmpty
            ? jsonDecode(response.body)
            : null;

        String errorMessage = 'Failed to check outlet status';

        switch (response.statusCode) {
          case 401:
            errorMessage = 'Unauthorized. Please login again.';
            break;
          case 403:
            errorMessage = 'Access forbidden. Please check your permissions.';
            break;
          case 404:
            errorMessage = 'Outlet status endpoint not found.';
            break;
          case 422:
            errorMessage = errorBody?['message'] ?? 'Validation error.';
            break;
          case 500:
            errorMessage = 'Server error. Please try again later.';
            break;
          default:
            errorMessage =
                'Failed to check outlet status with status: ${response.statusCode}';
        }

        return Left(errorMessage);
      }
    } catch (e) {
      return Left(
        'Network error: Failed to connect to server - ${e.toString()}',
      );
    }
  }

  /// Get all outlets for the current user
  Future<Either<String, List<OutletModel>>> getOutlets(String token) async {
    try {
      final url = Uri.parse('${Config.apiUrl}/outlets');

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
          return const Right(<OutletModel>[]);
        }

        if (data is! List) {
          return const Left('Invalid response structure: data should be a list');
        }

        final outlets = data
            .map((dynamic item) =>
                OutletModel.fromJson(item as Map<String, dynamic>))
            .toList()
            .cast<OutletModel>();

        return Right(outlets);
      }

      final Map<String, dynamic>? errorBody = response.body.isNotEmpty
          ? jsonDecode(response.body)
          : null;

      String errorMessage = 'Failed to fetch outlets';

      switch (response.statusCode) {
        case 401:
          errorMessage = 'Unauthorized. Please login again.';
          break;
        case 403:
          errorMessage = 'Access forbidden. Please check your permissions.';
          break;
        case 404:
          errorMessage = 'Outlets endpoint not found.';
          break;
        case 422:
          errorMessage = errorBody?['message'] ?? 'Validation error.';
          break;
        case 500:
          errorMessage = 'Server error. Please try again later.';
          break;
        default:
          errorMessage =
              'Failed to fetch outlets with status: ${response.statusCode}';
      }

      return Left(errorMessage);
    } catch (e) {
      return Left('Network error: Failed to fetch outlets - ${e.toString()}');
    }
  }

  /// Create a new outlet
  Future<Either<String, OutletModel>> addOutlet(
    String token,
    AddOutletRequestModel request,
  ) async {
    try {
      final url = Uri.parse('${Config.apiUrl}/outlets');

      final response = await _client.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(request.toJson()),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        final data = responseBody['data'];

        if (data == null || data is! Map<String, dynamic>) {
          return const Left(
            'Invalid response structure: data should be an object',
          );
        }

        final outlet = OutletModel.fromJson(data);
        return Right(outlet);
      }

      final Map<String, dynamic>? errorBody = response.body.isNotEmpty
          ? jsonDecode(response.body)
          : null;

      String errorMessage = 'Failed to create outlet';

      switch (response.statusCode) {
        case 401:
          errorMessage = 'Unauthorized. Please login again.';
          break;
        case 403:
          errorMessage = 'Access forbidden. Please check your permissions.';
          break;
        case 404:
          errorMessage = 'Outlet endpoint not found.';
          break;
        case 422:
          errorMessage = errorBody?['message'] ?? 'Validation error.';
          break;
        case 500:
          errorMessage = 'Server error. Please try again later.';
          break;
        default:
          errorMessage =
              'Failed to create outlet with status: ${response.statusCode}';
      }

      return Left(errorMessage);
    } catch (e) {
      return Left('Network error: Failed to create outlet - ${e.toString()}');
    }
  }

  /// Dispose HTTP client
  void dispose() {
    _client.close();
  }
}
