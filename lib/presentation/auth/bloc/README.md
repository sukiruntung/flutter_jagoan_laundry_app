# LoginBloc Documentation

## 📝 Deskripsi

LoginBloc menggunakan flutter_bloc dan freezed untuk mengelola state authentication dengan pattern yang clean dan type-safe.

## 🚀 Fitur

- ✅ **Login dengan email/password**
- ✅ **Auto-login check** untuk splash screen
- ✅ **Logout functionality**
- ✅ **Type-safe states** dengan freezed
- ✅ **Loading states** untuk UI feedback
- ✅ **Error handling** yang comprehensive

## 📁 Struktur File

```
lib/presentation/auth/bloc/
├── login_bloc.dart           # Main bloc logic
├── login_event.dart          # Events definition dengan freezed
├── login_state.dart          # States definition dengan freezed
├── login_event.freezed.dart  # Generated freezed file
├── login_state.freezed.dart  # Generated freezed file
└── bloc.dart                 # Barrel file untuk exports
```

## 🎯 Events

```dart
@freezed
class LoginEvent with _$LoginEvent {
  // Login dengan email dan password
  const factory LoginEvent.loginRequested({
    required String email,
    required String password,
  }) = LoginRequested;

  // Check auto-login (untuk splash screen)
  const factory LoginEvent.autoLoginRequested() = AutoLoginRequested;

  // Logout user
  const factory LoginEvent.logoutRequested() = LogoutRequested;
}
```

## 📊 States

```dart
@freezed
class LoginState with _$LoginState {
  const factory LoginState.initial() = LoginInitial;
  const factory LoginState.loading() = LoginLoading;
  const factory LoginState.success(AuthResponseModel authResponse) = LoginSuccess;
  const factory LoginState.failed(String message) = LoginFailed;
  const factory LoginState.authenticated(AuthResponseModel authResponse) = LoginAuthenticated;
  const factory LoginState.unauthenticated() = LoginUnauthenticated;
}
```

## 💻 Penggunaan

### 1. Setup di main.dart

```dart
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<LoginBloc>(
          create: (context) => LoginBloc(),
        ),
        // Add more blocs here
      ],
      child: MaterialApp(
        home: const SplashScreen(),
      ),
    );
  }
}
```

### 2. Login Screen

```dart
class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<LoginBloc, LoginState>(
        listener: (context, state) {
          state.when(
            success: (authResponse) {
              // Navigate to home
              Navigator.pushReplacementNamed(context, '/home');
            },
            failed: (message) {
              // Show error
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(message)),
              );
            },
            orElse: () {},
          );
        },
        builder: (context, state) {
          return Column(
            children: [
              TextField(
                controller: _emailController,
                decoration: InputDecoration(labelText: 'Email'),
              ),
              TextField(
                controller: _passwordController,
                decoration: InputDecoration(labelText: 'Password'),
                obscureText: true,
              ),
              ElevatedButton(
                onPressed: state.maybeWhen(
                  loading: () => null, // Disable saat loading
                  orElse: () => _onLoginPressed,
                ),
                child: state.when(
                  loading: () => CircularProgressIndicator(),
                  orElse: () => Text('Login'),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _onLoginPressed() {
    context.read<LoginBloc>().add(
      LoginEvent.loginRequested(
        email: _emailController.text,
        password: _passwordController.text,
      ),
    );
  }
}
```

### 3. Splash Screen dengan Auto-Login

```dart
class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Trigger auto login check
    context.read<LoginBloc>().add(
      const LoginEvent.autoLoginRequested(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginBloc, LoginState>(
      listener: (context, state) {
        state.when(
          authenticated: (authResponse) {
            // Navigate to home
            Navigator.pushReplacementNamed(context, '/home');
          },
          unauthenticated: () {
            // Navigate to login
            Navigator.pushReplacementNamed(context, '/login');
          },
          orElse: () {},
        );
      },
      child: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FlutterLogo(size: 100),
              SizedBox(height: 24),
              CircularProgressIndicator(),
              SizedBox(height: 16),
              Text('Checking authentication...'),
            ],
          ),
        ),
      ),
    );
  }
}
```

### 4. Logout Implementation

```dart
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          BlocConsumer<LoginBloc, LoginState>(
            listener: (context, state) {
              state.when(
                unauthenticated: () {
                  // Navigate to login
                  Navigator.pushNamedAndRemoveUntil(
                    context, '/login', (route) => false,
                  );
                },
                orElse: () {},
              );
            },
            builder: (context, state) {
              return IconButton(
                onPressed: () {
                  context.read<LoginBloc>().add(
                    const LoginEvent.logoutRequested(),
                  );
                },
                icon: state.maybeWhen(
                  loading: () => CircularProgressIndicator(),
                  orElse: () => Icon(Icons.logout),
                ),
              );
            },
          ),
        ],
      ),
      body: Center(child: Text('Welcome to Home!')),
    );
  }
}
```

## 🔄 State Flow

```
1. Login Flow:
   Initial → Loading → Success/Failed

2. Auto-Login Flow:
   Initial → Loading → Authenticated/Unauthenticated

3. Logout Flow:
   Any State → Loading → Unauthenticated/Failed
```

## 🔧 Generate Freezed Files

Setelah membuat atau mengubah event/state, jalankan:

```bash
flutter packages pub run build_runner build --delete-conflicting-outputs
```

## 🧪 Testing

```dart
void main() {
  group('LoginBloc', () {
    late LoginBloc loginBloc;
    late MockAuthService mockAuthService;

    setUp(() {
      mockAuthService = MockAuthService();
      loginBloc = LoginBloc(authService: mockAuthService);
    });

    blocTest<LoginBloc, LoginState>(
      'emits [loading, success] when login succeeds',
      build: () => loginBloc,
      act: (bloc) => bloc.add(
        LoginEvent.loginRequested(
          email: 'test@example.com',
          password: 'password',
        ),
      ),
      expect: () => [
        LoginState.loading(),
        LoginState.success(mockAuthResponse),
      ],
    );
  });
}
```

## 🎯 Best Practices

1. **Always handle loading states** untuk user feedback
2. **Use state.when() atau state.maybeWhen()** untuk pattern matching
3. **Dispose controllers** di StatefulWidget
4. **Separate listener dan builder** di BlocConsumer
5. **Use const factories** untuk events yang tidak berubah

## 🚨 Error Handling

LoginBloc menangani berbagai error:

- **Network errors**: Connection timeout, no internet
- **API errors**: Invalid credentials, server errors
- **Validation errors**: Empty fields, invalid format
- **Storage errors**: Failed to save/retrieve auth data
