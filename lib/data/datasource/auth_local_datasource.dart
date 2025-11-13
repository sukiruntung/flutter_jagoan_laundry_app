import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dartz/dartz.dart';
import '../model/user_model.dart';
import '../model/auth_response_model.dart';

class AuthLocalDatasource {
  // Keys untuk SharedPreferences
  static const String _tokenKey = 'auth_token';
  static const String _userKey = 'auth_user';
  static const String _isLoggedInKey = 'is_logged_in';
  static const String _onboardingShownKey = 'onboarding_shown';

  /// Save token to SharedPreferences
  Future<Either<String, bool>> saveToken(String token) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final result = await prefs.setString(_tokenKey, token);

      if (result) {
        return const Right(true);
      } else {
        return const Left('Failed to save token');
      }
    } catch (e) {
      return Left('Error saving token: ${e.toString()}');
    }
  }

  /// Get token from SharedPreferences
  Future<Either<String, String>> getToken() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString(_tokenKey);

      if (token != null && token.isNotEmpty) {
        return Right(token);
      } else {
        return const Left('Token not found');
      }
    } catch (e) {
      return Left('Error getting token: ${e.toString()}');
    }
  }

  /// Save user data to SharedPreferences
  Future<Either<String, bool>> saveUser(UserModel user) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userJson = jsonEncode(user.toJson());
      final result = await prefs.setString(_userKey, userJson);

      if (result) {
        return const Right(true);
      } else {
        return const Left('Failed to save user data');
      }
    } catch (e) {
      return Left('Error saving user data: ${e.toString()}');
    }
  }

  /// Get user data from SharedPreferences
  Future<Either<String, UserModel>> getUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userString = prefs.getString(_userKey);

      if (userString != null && userString.isNotEmpty) {
        final userJson = jsonDecode(userString) as Map<String, dynamic>;
        final user = UserModel.fromJson(userJson);
        return Right(user);
      } else {
        return const Left('User data not found');
      }
    } catch (e) {
      return Left('Error getting user data: ${e.toString()}');
    }
  }

  /// Save complete auth response (token + user)
  Future<Either<String, bool>> saveAuthData(
    AuthResponseModel authResponse,
  ) async {
    try {
      // Save token
      final tokenResult = await saveToken(authResponse.token);
      if (tokenResult.isLeft()) {
        return tokenResult;
      }

      // Save user
      final userResult = await saveUser(authResponse.user);
      if (userResult.isLeft()) {
        return userResult;
      }

      // Set logged in status
      final loginStatusResult = await setLoggedIn(true);
      if (loginStatusResult.isLeft()) {
        return loginStatusResult;
      }

      return const Right(true);
    } catch (e) {
      return Left('Error saving auth data: ${e.toString()}');
    }
  }

  /// Set logged in status
  Future<Either<String, bool>> setLoggedIn(bool isLoggedIn) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final result = await prefs.setBool(_isLoggedInKey, isLoggedIn);

      if (result) {
        return const Right(true);
      } else {
        return const Left('Failed to save login status');
      }
    } catch (e) {
      return Left('Error saving login status: ${e.toString()}');
    }
  }

  /// Check if user is logged in
  Future<bool> isLoggedIn() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final isLoggedIn = prefs.getBool(_isLoggedInKey) ?? false;

      // Additional validation: check if token exists
      if (isLoggedIn) {
        final tokenResult = await getToken();
        return tokenResult.isRight();
      }

      return false;
    } catch (e) {
      return false;
    }
  }

  /// Get complete auth data (token + user)
  Future<Either<String, AuthResponseModel>> getAuthData() async {
    try {
      final tokenResult = await getToken();
      final userResult = await getUser();

      if (tokenResult.isLeft()) {
        return Left(tokenResult.fold((l) => l, (r) => ''));
      }

      if (userResult.isLeft()) {
        return Left(userResult.fold((l) => l, (r) => ''));
      }

      final token = tokenResult.getOrElse(() => '');
      final user = userResult.getOrElse(
        () => throw Exception('User not found'),
      );

      final authResponse = AuthResponseModel(user: user, token: token);

      return Right(authResponse);
    } catch (e) {
      return Left('Error getting auth data: ${e.toString()}');
    }
  }

  /// Clear all auth data (logout)
  Future<Either<String, bool>> clearAuthData() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Remove all auth-related data
      await prefs.remove(_tokenKey);
      await prefs.remove(_userKey);
      await prefs.setBool(_isLoggedInKey, false);

      return const Right(true);
    } catch (e) {
      return Left('Error clearing auth data: ${e.toString()}');
    }
  }

  /// Check if token exists (without validation)
  Future<bool> hasToken() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString(_tokenKey);
      return token != null && token.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  /// Get token without Either wrapper (untuk header authorization)
  Future<String?> getTokenDirect() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(_tokenKey);
    } catch (e) {
      return null;
    }
  }

  /// Save onboarding shown status
  Future<Either<String, bool>> setOnboardingShown() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final result = await prefs.setBool(_onboardingShownKey, true);

      if (result) {
        return const Right(true);
      } else {
        return const Left('Failed to save onboarding status');
      }
    } catch (e) {
      return Left('Error saving onboarding status: ${e.toString()}');
    }
  }

  /// Check if onboarding has been shown
  Future<bool> isOnboardingShown() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool(_onboardingShownKey) ?? false;
    } catch (e) {
      return false;
    }
  }
}
