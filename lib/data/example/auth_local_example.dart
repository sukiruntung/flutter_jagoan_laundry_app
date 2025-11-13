import '../datasource/auth_local_datasource.dart';
import '../datasource/auth_remote_datasource.dart';
import '../model/login_request_model.dart';

/// Contoh penggunaan AuthLocalDatasource
class AuthLocalExample {
  final AuthLocalDatasource _authLocalDatasource = AuthLocalDatasource();
  final AuthRemoteDatasource _authRemoteDatasource = AuthRemoteDatasource();

  /// Contoh login dengan menyimpan data ke local storage
  Future<void> loginAndSave() async {
    // 1. Login via API
    final loginRequest = LoginRequestModel(
      email: 'user@example.com',
      password: 'password',
    );

    final loginResult = await _authRemoteDatasource.login(loginRequest);

    loginResult.fold(
      (error) {
        print('Login failed: $error');
      },
      (authResponse) async {
        print('Login success! Saving to local storage...');

        // 2. Save auth data to local storage
        final saveResult = await _authLocalDatasource.saveAuthData(
          authResponse,
        );

        saveResult.fold(
          (error) {
            print('Failed to save auth data: $error');
          },
          (success) {
            print('Auth data saved successfully!');
            print('User: ${authResponse.user.name}');
            print('Token saved and login status set to true');
          },
        );
      },
    );
  }

  /// Contoh check login status
  Future<void> checkLoginStatus() async {
    final isLoggedIn = await _authLocalDatasource.isLoggedIn();

    if (isLoggedIn) {
      print('User is logged in');

      // Get saved auth data
      final authDataResult = await _authLocalDatasource.getAuthData();
      authDataResult.fold(
        (error) {
          print('Error getting auth data: $error');
        },
        (authData) {
          print('Welcome back, ${authData.user.name}!');
          print('Token: ${authData.token}');
        },
      );
    } else {
      print('User is not logged in');
    }
  }

  /// Contoh logout
  Future<void> logout() async {
    final result = await _authLocalDatasource.clearAuthData();

    result.fold(
      (error) {
        print('Logout failed: $error');
      },
      (success) {
        print('Logout successful! All auth data cleared.');
      },
    );
  }

  /// Contoh get token untuk API calls
  Future<String?> getTokenForApiCall() async {
    return await _authLocalDatasource.getTokenDirect();
  }

  /// Contoh check if has token (quick check)
  Future<bool> hasValidToken() async {
    return await _authLocalDatasource.hasToken();
  }

  /// Contoh complete flow: auto-login check
  Future<void> initializeApp() async {
    print('Initializing app...');

    // Check if user is logged in
    final isLoggedIn = await _authLocalDatasource.isLoggedIn();

    if (isLoggedIn) {
      // User is logged in, get saved data
      final authDataResult = await _authLocalDatasource.getAuthData();

      authDataResult.fold(
        (error) {
          print('Auth data corrupted, redirecting to login: $error');
          // Redirect to login screen
        },
        (authData) {
          print('Auto-login successful! Welcome ${authData.user.name}');
          // Navigate to home screen
        },
      );
    } else {
      print('User not logged in, redirecting to login screen');
      // Navigate to login screen
    }
  }

  /// Dispose resources
  void dispose() {
    _authRemoteDatasource.dispose();
  }
}
