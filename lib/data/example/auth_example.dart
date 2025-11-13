import '../datasource/auth_remote_datasource.dart';
import '../model/login_request_model.dart';

/// Contoh penggunaan AuthRemoteDatasource
class AuthExample {
  final AuthRemoteDatasource _authDatasource = AuthRemoteDatasource();

  /// Contoh method untuk login
  Future<void> loginExample() async {
    // Buat request model
    final loginRequest = LoginRequestModel(
      email: 'user@example.com',
      password: 'password',
    );

    // Panggil login
    final result = await _authDatasource.login(loginRequest);

    // Handle result dengan Either
    result.fold(
      (error) {
        // Left - terjadi error
        print('Login gagal: $error');
        // Handle error (show snackbar, dialog, dll)
      },
      (authResponse) {
        // Right - berhasil
        print('Login berhasil!');
        print('User: ${authResponse.user.name}');
        print('Email: ${authResponse.user.email}');
        print('Token: ${authResponse.token}');

        // Simpan token untuk request selanjutnya
        // Contoh: SharedPreferences, Secure Storage, dll
      },
    );
  }

  /// Alternative pattern menggunakan if/else
  Future<void> loginExampleAlternative() async {
    final loginRequest = LoginRequestModel(
      email: 'user@example.com',
      password: 'password',
    );

    final result = await _authDatasource.login(loginRequest);

    if (result.isRight()) {
      // Berhasil
      final authResponse = result.getOrElse(
        () => throw Exception('Unexpected'),
      );
      print('Login berhasil!');
      print('User: ${authResponse.user.name}');
      print('Token: ${authResponse.token}');
    } else {
      // Error
      final error = result.fold((l) => l, (r) => '');
      print('Login gagal: $error');
    }
  }

  /// Jangan lupa dispose ketika tidak digunakan
  void dispose() {
    _authDatasource.dispose();
  }
}
