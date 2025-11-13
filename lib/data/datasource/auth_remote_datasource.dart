import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:dartz/dartz.dart';
import '../../core/constants/config.dart';
import '../model/auth_response_model.dart';
import '../model/login_request_model.dart';
import '../model/register_request_model.dart';

class AuthRemoteDatasource {
  final http.Client _client;

  AuthRemoteDatasource({http.Client? client})
    : _client = client ?? http.Client();

  /// Login user dengan email dan password
  Future<Either<String, AuthResponseModel>> login(
    LoginRequestModel request,
  ) async {
    try {
      final url = Uri.parse('${Config.apiUrl}/auth/login');

      final response = await _client.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode(request.toJson()),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = jsonDecode(response.body);

        // Validasi struktur response
        if (responseBody['data'] == null) {
          return const Left('Invalid response structure: missing data field');
        }

        final authResponse = AuthResponseModel.fromJson(responseBody['data']);
        return Right(authResponse);
      } else {
        // Handle different error status codes
        final Map<String, dynamic>? errorBody = response.body.isNotEmpty
            ? jsonDecode(response.body)
            : null;

        String errorMessage = 'Login failed';

        switch (response.statusCode) {
          case 400:
            errorMessage = 'Bad request. Please check your input.';
            break;
          case 401:
            errorMessage = 'Invalid email or password.';
            break;
          case 422:
            errorMessage = errorBody?['message'] ?? 'Validation error.';
            break;
          case 500:
            errorMessage = 'Server error. Please try again later.';
            break;
          default:
            errorMessage = 'Login failed with status: ${response.statusCode}';
        }

        return Left(errorMessage);
      }
    } catch (e) {
      return Left(
        'Network error: Failed to connect to server - ${e.toString()}',
      );
    }
  }

  /// Register user dengan name, email, password, dan password confirmation
  Future<Either<String, AuthResponseModel>> register(
    RegisterRequestModel request,
  ) async {
    try {
      final url = Uri.parse('${Config.apiUrl}/auth/register');

      final response = await _client.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode(request.toJson()),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> responseBody = jsonDecode(response.body);

        // Validasi struktur response
        if (responseBody['data'] == null) {
          return const Left('Invalid response structure: missing data field');
        }

        final authResponse = AuthResponseModel.fromJson(responseBody['data']);
        return Right(authResponse);
      } else {
        // Handle different error status codes
        final Map<String, dynamic>? errorBody = response.body.isNotEmpty
            ? jsonDecode(response.body)
            : null;

        String errorMessage = 'Registration failed';

        switch (response.statusCode) {
          case 400:
            errorMessage = 'Bad request. Please check your input.';
            break;
          case 409:
            errorMessage =
                'Email already exists. Please use a different email.';
            break;
          case 422:
            // Handle validation errors
            if (errorBody?['errors'] != null) {
              final errors = errorBody!['errors'] as Map<String, dynamic>;
              final List<String> errorMessages = [];

              errors.forEach((field, messages) {
                if (messages is List) {
                  errorMessages.addAll(messages.cast<String>());
                }
              });

              errorMessage = errorMessages.isNotEmpty
                  ? errorMessages.join(', ')
                  : errorBody['message'] ?? 'Validation error.';
            } else {
              errorMessage = errorBody?['message'] ?? 'Validation error.';
            }
            break;
          case 500:
            errorMessage = 'Server error. Please try again later.';
            break;
          default:
            errorMessage =
                'Registration failed with status: ${response.statusCode}';
        }

        return Left(errorMessage);
      }
    } catch (e) {
      return Left(
        'Network error: Failed to connect to server - ${e.toString()}',
      );
    }
  }

  /// Logout user dan invalidate token di server
  Future<Either<String, bool>> logout(String token) async {
    try {
      final url = Uri.parse('${Config.apiUrl}/auth/logout');

      final response = await _client.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        return const Right(true);
      } else {
        // Meskipun API logout gagal, tetap return success karena yang penting clear local auth
        return const Right(true);
      }
    } catch (e) {
      // Meskipun ada network error, tetap return success karena yang penting clear local auth
      return const Right(true);
    }
  }

  /// Dispose HTTP client
  void dispose() {
    _client.close();
  }
}
