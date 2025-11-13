import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:dartz/dartz.dart';
import '../../core/constants/config.dart';
import '../model/perfume_model.dart';

class PerfumeRemoteDatasource {
  final http.Client _client;

  PerfumeRemoteDatasource({http.Client? client})
      : _client = client ?? http.Client();

  /// Get perfumes by outlet ID
  Future<Either<String, List<PerfumeModel>>> getPerfumes(
    String token,
    int outletId,
  ) async {
    try {
      final url = Uri.parse('${Config.apiUrl}/outlets/$outletId/perfumes');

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
          return const Right(<PerfumeModel>[]);
        }

        if (data is! List) {
          return const Left('Invalid response structure: data should be a list');
        }

        final perfumes = data
            .map((dynamic item) =>
                PerfumeModel.fromJson(item as Map<String, dynamic>))
            .toList()
            .cast<PerfumeModel>();

        return Right(perfumes);
      }

      final Map<String, dynamic>? errorBody = response.body.isNotEmpty
          ? jsonDecode(response.body)
          : null;

      String errorMessage = 'Failed to fetch perfumes';

      switch (response.statusCode) {
        case 401:
          errorMessage = 'Unauthorized. Please login again.';
          break;
        case 403:
          errorMessage = 'Access forbidden. Please check your permissions.';
          break;
        case 404:
          errorMessage = 'Perfumes endpoint not found.';
          break;
        case 422:
          errorMessage = errorBody?['message'] ?? 'Validation error.';
          break;
        case 500:
          errorMessage = 'Server error. Please try again later.';
          break;
        default:
          errorMessage =
              'Failed to fetch perfumes with status: ${response.statusCode}';
      }

      return Left(errorMessage);
    } catch (e) {
      return Left('Network error: Failed to fetch perfumes - ${e.toString()}');
    }
  }

  /// Create a new perfume
  Future<Either<String, PerfumeModel>> createPerfume(
    String token,
    int outletId, {
    required String name,
    String? note,
    required bool isActive,
  }) async {
    try {
      final url = Uri.parse('${Config.apiUrl}/outlets/$outletId/perfumes');

      final requestBody = {
        'name': name,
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

        final perfume = PerfumeModel.fromJson(data as Map<String, dynamic>);
        return Right(perfume);
      }

      final Map<String, dynamic>? errorBody = response.body.isNotEmpty
          ? jsonDecode(response.body)
          : null;

      String errorMessage = 'Failed to create perfume';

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
              'Failed to create perfume with status: ${response.statusCode}';
      }

      return Left(errorMessage);
    } catch (e) {
      return Left('Network error: Failed to create perfume - ${e.toString()}');
    }
  }

  /// Update an existing perfume
  Future<Either<String, PerfumeModel>> updatePerfume(
    String token,
    int outletId,
    int perfumeId, {
    required String name,
    String? note,
    required bool isActive,
  }) async {
    try {
      final url = Uri.parse('${Config.apiUrl}/outlets/$outletId/perfumes/$perfumeId');

      final requestBody = {
        'name': name,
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

        final perfume = PerfumeModel.fromJson(data as Map<String, dynamic>);
        return Right(perfume);
      }

      final Map<String, dynamic>? errorBody = response.body.isNotEmpty
          ? jsonDecode(response.body)
          : null;

      String errorMessage = 'Failed to update perfume';

      switch (response.statusCode) {
        case 401:
          errorMessage = 'Unauthorized. Please login again.';
          break;
        case 403:
          errorMessage = 'Access forbidden. Please check your permissions.';
          break;
        case 404:
          errorMessage = 'Perfume not found.';
          break;
        case 422:
          errorMessage = errorBody?['message'] ?? 'Validation error.';
          break;
        case 500:
          errorMessage = 'Server error. Please try again later.';
          break;
        default:
          errorMessage =
              'Failed to update perfume with status: ${response.statusCode}';
      }

      return Left(errorMessage);
    } catch (e) {
      return Left('Network error: Failed to update perfume - ${e.toString()}');
    }
  }

  /// Delete a perfume
  Future<Either<String, bool>> deletePerfume(
    String token,
    int outletId,
    int perfumeId,
  ) async {
    try {
      final url = Uri.parse('${Config.apiUrl}/outlets/$outletId/perfumes/$perfumeId');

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

      String errorMessage = 'Failed to delete perfume';

      switch (response.statusCode) {
        case 401:
          errorMessage = 'Unauthorized. Please login again.';
          break;
        case 403:
          errorMessage = 'Access forbidden. Please check your permissions.';
          break;
        case 404:
          errorMessage = 'Perfume not found.';
          break;
        case 422:
          errorMessage = errorBody?['message'] ?? 'Validation error.';
          break;
        case 500:
          errorMessage = 'Server error. Please try again later.';
          break;
        default:
          errorMessage =
              'Failed to delete perfume with status: ${response.statusCode}';
      }

      return Left(errorMessage);
    } catch (e) {
      return Left('Network error: Failed to delete perfume - ${e.toString()}');
    }
  }

  /// Dispose HTTP client
  void dispose() {
    _client.close();
  }
}