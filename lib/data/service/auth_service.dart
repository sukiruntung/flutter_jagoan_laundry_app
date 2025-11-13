import 'package:dartz/dartz.dart';
import '../datasource/auth_remote_datasource.dart';
import '../datasource/auth_local_datasource.dart';
import '../datasource/outlet_local_datasource.dart';
import '../model/login_request_model.dart';
import '../model/register_request_model.dart';
import '../model/auth_response_model.dart';
import '../model/user_model.dart';

/// Service layer yang menggabungkan remote dan local datasource
class AuthService {
  final AuthRemoteDatasource _remoteDatasource;
  final AuthLocalDatasource _localDatasource;
  final OutletLocalDatasource _outletLocalDatasource;

  AuthService({
    AuthRemoteDatasource? remoteDatasource,
    AuthLocalDatasource? localDatasource,
    OutletLocalDatasource? outletLocalDatasource,
  }) : _remoteDatasource = remoteDatasource ?? AuthRemoteDatasource(),
       _localDatasource = localDatasource ?? AuthLocalDatasource(),
       _outletLocalDatasource =
           outletLocalDatasource ?? OutletLocalDatasource();

  /// Login dan simpan data ke local storage
  Future<Either<String, AuthResponseModel>> login(
    LoginRequestModel request,
  ) async {
    // 1. Login via remote API
    final loginResult = await _remoteDatasource.login(request);

    return loginResult.fold(
      (error) {
        // Login gagal
        return Left(error);
      },
      (authResponse) async {
        // 2. Login berhasil, simpan ke local storage
        final saveResult = await _localDatasource.saveAuthData(authResponse);

        return saveResult.fold(
          (error) {
            // Gagal simpan ke local (tapi login sukses)
            // Tetap return success tapi dengan warning
            return Right(authResponse);
          },
          (success) {
            // Semua berhasil
            return Right(authResponse);
          },
        );
      },
    );
  }

  /// Register user baru
  Future<Either<String, AuthResponseModel>> register(
    RegisterRequestModel request,
  ) async {
    // Register via remote API (tidak otomatis login)
    final registerResult = await _remoteDatasource.register(request);

    return registerResult.fold(
      (error) {
        // Register gagal
        return Left(error);
      },
      (authResponse) {
        // Register berhasil, return response tanpa menyimpan ke local
        // User harus login manual setelah register
        return Right(authResponse);
      },
    );
  }

  /// Logout dan hapus data dari local storage
  Future<Either<String, bool>> logout() async {
    // 1. Ambil token sebelum clear local data
    final token = await getAuthToken();

    // 2. Kirim API logout tanpa menunggu response (fire and forget)
    if (token != null) {
      // Kirim API logout di background tanpa await
      _remoteDatasource
          .logout(token)
          .then((_) {
            // Tidak perlu handle response karena sudah langsung clear local
          })
          .catchError((_) {
            // Ignore error karena yang penting clear local auth berhasil
          });
    }

    // 3. Clear local auth data dan outlet data
    final authResult = await _localDatasource.clearAuthData();

    // 4. Clear outlet data untuk menghindari masalah outlet ID lama
    await _outletLocalDatasource.clear();

    return authResult;
  }

  /// Check apakah user sudah login
  Future<bool> isLoggedIn() async {
    return await _localDatasource.isLoggedIn();
  }

  /// Get current user data
  Future<Either<String, UserModel>> getCurrentUser() async {
    return await _localDatasource.getUser();
  }

  /// Get current token
  Future<Either<String, String>> getCurrentToken() async {
    return await _localDatasource.getToken();
  }

  /// Get complete auth data
  Future<Either<String, AuthResponseModel>> getCurrentAuthData() async {
    return await _localDatasource.getAuthData();
  }

  /// Get token untuk authorization header (tanpa Either wrapper)
  Future<String?> getAuthToken() async {
    return await _localDatasource.getTokenDirect();
  }

  /// Quick check apakah ada token tersimpan
  Future<bool> hasToken() async {
    return await _localDatasource.hasToken();
  }

  /// Auto-login check untuk app initialization
  Future<Either<String, AuthResponseModel>> autoLogin() async {
    final isLoggedIn = await _localDatasource.isLoggedIn();

    if (!isLoggedIn) {
      return const Left('User not logged in');
    }

    // Get saved auth data
    return await _localDatasource.getAuthData();
  }

  /// Check if onboarding has been shown
  Future<bool> isOnboardingShown() async {
    return await _localDatasource.isOnboardingShown();
  }

  /// Mark onboarding as shown
  Future<Either<String, bool>> setOnboardingShown() async {
    return await _localDatasource.setOnboardingShown();
  }

  /// Dispose resources
  void dispose() {
    _remoteDatasource.dispose();
  }
}
