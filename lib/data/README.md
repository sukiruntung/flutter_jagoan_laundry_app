# Auth System Documentation

## 📝 Deskripsi

Sistem authentication lengkap dengan remote API dan local storage menggunakan SharedPreferences, Dartz Either, dan HTTP client.

## 🚀 Fitur

- ✅ **Remote Authentication** via API
- ✅ **Local Storage** dengan SharedPreferences
- ✅ **Auto-login** dan session management
- ✅ **Type-safe error handling** dengan Either
- ✅ **Token management** untuk API authorization
- ✅ **Login status validation**

## 📁 Struktur File

```
lib/data/
├── datasource/
│   ├── auth_remote_datasource.dart  # API calls
│   └── auth_local_datasource.dart   # Local storage
├── service/
│   └── auth_service.dart            # Combined service layer
├── model/
│   ├── user_model.dart
│   ├── auth_response_model.dart
│   └── login_request_model.dart
└── example/
    ├── auth_local_example.dart
    └── auth_service_example.dart
```

## 🛠️ Dependencies

```yaml
dependencies:
  shared_preferences: ^2.5.3
  dartz: ^0.10.1
  http: ^1.5.0
```

## 💻 Penggunaan Utama

### 1. AuthService (Recommended)

```dart
final authService = AuthService();

// Login
final result = await authService.login(LoginRequestModel(
  email: 'user@example.com',
  password: 'password',
));

result.fold(
  (error) => print('Login failed: $error'),
  (authResponse) => print('Login success: ${authResponse.user.name}'),
);

// Check login status
final isLoggedIn = await authService.isLoggedIn();

// Auto-login check
final autoLoginResult = await authService.autoLogin();
autoLoginResult.fold(
  (error) => navigateToLogin(),
  (authData) => navigateToHome(),
);

// Logout
await authService.logout();
```

### 2. App Initialization Flow

```dart
class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final AuthService _authService = AuthService();

  @override
  void initState() {
    super.initState();
    _checkAutoLogin();
  }

  Future<void> _checkAutoLogin() async {
    final result = await _authService.autoLogin();

    result.fold(
      (error) {
        // Redirect to login
        Navigator.pushReplacementNamed(context, '/login');
      },
      (authData) {
        // Redirect to home
        Navigator.pushReplacementNamed(context, '/home');
      },
    );
  }
}
```

### 3. Login Screen Integration

```dart
class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final AuthService _authService = AuthService();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  Future<void> _login() async {
    final loginRequest = LoginRequestModel(
      email: _emailController.text,
      password: _passwordController.text,
    );

    final result = await _authService.login(loginRequest);

    result.fold(
      (error) {
        // Show error message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Login failed: $error')),
        );
      },
      (authResponse) {
        // Navigate to home
        Navigator.pushReplacementNamed(context, '/home');
      },
    );
  }
}
```

### 4. API Authorization Headers

```dart
class ApiClient {
  final AuthService _authService = AuthService();

  Future<Map<String, String>> _getHeaders() async {
    final token = await _authService.getAuthToken();

    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  Future<Response> get(String endpoint) async {
    final headers = await _getHeaders();
    return http.get(Uri.parse('$baseUrl$endpoint'), headers: headers);
  }
}
```

### 5. Navigation Guard

```dart
class AuthGuard {
  static final AuthService _authService = AuthService();

  static Future<bool> canActivate() async {
    return await _authService.isLoggedIn();
  }

  static Future<void> checkAuth(BuildContext context) async {
    final isLoggedIn = await canActivate();

    if (!isLoggedIn) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        '/login',
        (route) => false,
      );
    }
  }
}
```

## 🔧 Local Storage Functions

### AuthLocalDatasource

```dart
final authLocal = AuthLocalDatasource();

// Save complete auth data
await authLocal.saveAuthData(authResponse);

// Check login status
final isLoggedIn = await authLocal.isLoggedIn();

// Get saved user
final userResult = await authLocal.getUser();

// Get saved token
final tokenResult = await authLocal.getToken();

// Clear all data (logout)
await authLocal.clearAuthData();

// Quick token check
final hasToken = await authLocal.hasToken();

// Get token for headers
final token = await authLocal.getTokenDirect();
```

## 🔄 Data Flow

1. **Login**: Remote API → Save to Local Storage → Set login status
2. **Auto-login**: Check local storage → Validate token → Navigate
3. **API Calls**: Get token from local → Add to headers
4. **Logout**: Clear local storage → Update login status

## ❌ Error Handling

Semua function menggunakan `Either<String, T>` untuk error handling:

- **Left**: Error message (String)
- **Right**: Success result (T)

## 📱 Flutter Integration Patterns

### State Management (Bloc/Cubit)

```dart
class AuthCubit extends Cubit<AuthState> {
  final AuthService _authService = AuthService();

  Future<void> login(String email, String password) async {
    emit(AuthLoading());

    final result = await _authService.login(LoginRequestModel(
      email: email,
      password: password,
    ));

    result.fold(
      (error) => emit(AuthError(error)),
      (authResponse) => emit(AuthSuccess(authResponse)),
    );
  }

  Future<void> checkAutoLogin() async {
    final result = await _authService.autoLogin();

    result.fold(
      (error) => emit(AuthUnauthenticated()),
      (authData) => emit(AuthAuthenticated(authData)),
    );
  }
}
```

## 🧪 Testing

```dart
// Mock untuk testing
final mockRemote = MockAuthRemoteDatasource();
final mockLocal = MockAuthLocalDatasource();
final authService = AuthService(
  remoteDatasource: mockRemote,
  localDatasource: mockLocal,
);
```

## 🔒 Security Notes

- Token disimpan di SharedPreferences (untuk demo)
- Untuk production, gunakan Flutter Secure Storage
- Implementasi token refresh jika diperlukan
- Validate token expiry
