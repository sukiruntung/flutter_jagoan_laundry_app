import '../service/auth_service.dart';
import '../model/login_request_model.dart';

/// Contoh penggunaan AuthService
class AuthServiceExample {
  final AuthService _authService = AuthService();

  /// Contoh app initialization (splash screen logic)
  Future<String> initializeApp() async {
    // Check auto-login
    final autoLoginResult = await _authService.autoLogin();

    return autoLoginResult.fold(
      (error) {
        // User belum login atau data rusak
        return 'LOGIN_REQUIRED'; // Navigate to login screen
      },
      (authData) {
        // User sudah login
        print('Auto-login success: Welcome ${authData.user.name}!');
        return 'HOME'; // Navigate to home screen
      },
    );
  }

  /// Contoh login flow
  Future<String> loginFlow(String email, String password) async {
    final loginRequest = LoginRequestModel(email: email, password: password);

    final result = await _authService.login(loginRequest);

    return result.fold(
      (error) {
        // Login gagal
        return 'LOGIN_FAILED: $error';
      },
      (authResponse) {
        // Login berhasil dan data tersimpan
        print('Login success! Welcome ${authResponse.user.name}');
        return 'LOGIN_SUCCESS';
      },
    );
  }

  /// Contoh logout flow
  Future<String> logoutFlow() async {
    final result = await _authService.logout();

    return result.fold(
      (error) {
        return 'LOGOUT_FAILED: $error';
      },
      (success) {
        return 'LOGOUT_SUCCESS';
      },
    );
  }

  /// Contoh check login status (untuk navigation guard)
  Future<bool> canAccessProtectedRoute() async {
    return await _authService.isLoggedIn();
  }

  /// Contoh get user info untuk profile screen
  Future<String> getUserInfo() async {
    final userResult = await _authService.getCurrentUser();

    return userResult.fold(
      (error) {
        return 'Error: $error';
      },
      (user) {
        return 'Name: ${user.name}\nEmail: ${user.email}\nID: ${user.id}';
      },
    );
  }

  /// Contoh get token untuk API calls
  Future<Map<String, String>> getAuthHeaders() async {
    final token = await _authService.getAuthToken();

    if (token != null) {
      return {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };
    } else {
      return {'Content-Type': 'application/json', 'Accept': 'application/json'};
    }
  }

  /// Contoh usage untuk middleware/interceptor
  Future<bool> validateAuthForRequest() async {
    // Quick check
    final hasToken = await _authService.hasToken();

    if (!hasToken) {
      print('No token found, redirecting to login');
      return false;
    }

    // Additional validation
    final isLoggedIn = await _authService.isLoggedIn();

    if (!isLoggedIn) {
      print('User not logged in, redirecting to login');
      return false;
    }

    return true;
  }

  /// Complete example untuk Widget/Screen
  Future<Map<String, dynamic>> getScreenData() async {
    final isLoggedIn = await _authService.isLoggedIn();

    if (!isLoggedIn) {
      return {
        'isLoggedIn': false,
        'shouldRedirect': true,
        'redirectTo': 'LOGIN',
      };
    }

    final authDataResult = await _authService.getCurrentAuthData();

    return authDataResult.fold(
      (error) {
        return {
          'isLoggedIn': false,
          'shouldRedirect': true,
          'redirectTo': 'LOGIN',
          'error': error,
        };
      },
      (authData) {
        return {
          'isLoggedIn': true,
          'shouldRedirect': false,
          'user': authData.user,
          'token': authData.token,
        };
      },
    );
  }

  /// Dispose resources
  void dispose() {
    _authService.dispose();
  }
}
