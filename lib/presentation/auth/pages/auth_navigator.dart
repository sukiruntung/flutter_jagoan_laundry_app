import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/auth/pages/onboarding_old_page.dart';
// import 'package:flutter_jagoan_laundry_app/presentation/auth/pages/onboarding_old_page.dart';
import '../bloc/bloc.dart';
import 'onboarding_page.dart';
import 'login_page.dart';
import '../../home/pages/main_page.dart';

/// Complete navigation example menggunakan LoginBloc
class AuthNavigator extends StatelessWidget {
  const AuthNavigator({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginBloc, LoginState>(
      builder: (context, state) {
        return state.when(
          initial: () => const OnboardingOldPage(),
          loading: () => const LoadingScreen(),
          success: (authResponse) {
            // Login berhasil, navigate ke home
            WidgetsBinding.instance.addPostFrameCallback((_) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const MainPage()),
              );
            });
            return const LoadingScreen();
          },
          failed: (message) {
            // Login gagal, tetap di login screen
            return const LoginPage();
          },
          authenticated: (authResponse) {
            // Sudah authenticated, langsung ke home
            return const MainPage();
          },
          unauthenticated: () {
            // Belum authenticated, ke login screen
            return const LoginPage();
          },
        );
      },
    );
  }
}

class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Please wait...'),
          ],
        ),
      ),
    );
  }
}

/// App wrapper yang menginisialisasi LoginBloc
class AuthApp extends StatelessWidget {
  const AuthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginBloc()
        ..add(
          const LoginEvent.autoLoginRequested(),
        ), // Auto check saat app start
      child: MaterialApp(title: 'Jagoan Laundry', home: const AuthNavigator()),
    );
  }
}
