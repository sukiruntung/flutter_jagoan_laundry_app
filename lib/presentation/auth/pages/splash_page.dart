import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_jagoan_laundry_app/core/constants/colors.dart';
import 'package:flutter_jagoan_laundry_app/presentation/auth/bloc/login_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/auth/bloc/login_event.dart';
import 'package:flutter_jagoan_laundry_app/presentation/auth/bloc/login_state.dart';
import 'package:flutter_jagoan_laundry_app/presentation/outlet/bloc/outlet_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/outlet/bloc/outlet_event.dart';
import 'package:flutter_jagoan_laundry_app/presentation/outlet/bloc/outlet_state.dart';
import 'package:flutter_jagoan_laundry_app/data/service/auth_service.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  final AuthService _authService = AuthService();
  bool _hasNavigated = false;

  @override
  void initState() {
    super.initState();
    _initializeApp();
    _setupTimeout();
  }

  void _setupTimeout() {
    // Fallback timeout to prevent infinite loading
    Future.delayed(const Duration(seconds: 10), () {
      if (mounted && !_hasNavigated) {
        print('Timeout reached, forcing navigation to login');
        _navigateToLogin();
      }
    });
  }

  void _navigateToLogin() {
    if (!_hasNavigated && mounted) {
      _hasNavigated = true;
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  void _navigateToHome() {
    if (!_hasNavigated && mounted) {
      _hasNavigated = true;
      Navigator.pushReplacementNamed(context, '/home');
    }
  }

  void _navigateToNoOutlet() {
    if (!_hasNavigated && mounted) {
      _hasNavigated = true;
      Navigator.pushReplacementNamed(context, '/no-outlet');
    }
  }

  void _navigateToOnboarding() {
    if (!_hasNavigated && mounted) {
      _hasNavigated = true;
      Navigator.pushReplacementNamed(context, '/onboarding');
    }
  }

  Future<void> _initializeApp() async {
    try {
      print('Initializing app...');
      // Minimum splash duration
      await Future.delayed(const Duration(seconds: 2));

      // Check if onboarding has been shown
      final isOnboardingShown = await _authService.isOnboardingShown();
      print('Onboarding shown: $isOnboardingShown');

      if (!isOnboardingShown) {
        // First time opening app, show onboarding
        print('First time user, navigating to onboarding');
        _navigateToOnboarding();
        return;
      }

      // Onboarding sudah pernah ditampilkan, check auto-login
      print('Attempting auto-login...');
      if (mounted) {
        context.read<LoginBloc>().add(const LoginEvent.autoLoginRequested());
      }
    } catch (e) {
      print('Error in _initializeApp: $e');
      _navigateToLogin();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: MultiBlocListener(
        listeners: [
          BlocListener<LoginBloc, LoginState>(
            listener: (context, state) {
              print('LoginBloc state: $state');
              state.when(
                initial: () {},
                loading: () {},
                success: (_) {},
                failed: (message) {
                  print('Auto-login failed: $message');
                  // Auto-login failed, go to login page
                  _navigateToLogin();
                },
                authenticated: (authResponse) {
                  print('Auto-login success, fetching fresh outlets...');
                  // Auto-login success, clear cache dan fetch fresh outlets
                  context.read<OutletBloc>().add(const OutletEvent.reset());
                  context.read<OutletBloc>().add(
                    OutletEvent.fetchOutlets(token: authResponse.token),
                  );
                },
                unauthenticated: () {
                  print('No saved login data, go to login page');
                  // No saved login, go to login page
                  _navigateToLogin();
                },
              );
            },
          ),
          BlocListener<OutletBloc, OutletState>(
            listener: (context, state) {
              state.when(
                initial: () {
                  // Do nothing, still loading
                },
                loading: () {
                  // Do nothing, still loading
                },
                success: (outletStatus) {
                  print(
                    'OutletBloc success: hasOutlets = ${outletStatus.hasOutlets}',
                  );
                  if (outletStatus.hasOutlets) {
                    _navigateToHome();
                  } else {
                    _navigateToNoOutlet();
                  }
                },
                failed: (message) {
                  print('OutletBloc failed: $message');
                  // If outlet check fails, go to login page
                  _navigateToLogin();
                },
                listLoading: () {
                  // Do nothing, still loading
                },
                listSuccess: (outlets, activeOutlet, message, navigateToHome) {
                  print(
                    'OutletBloc listSuccess: outlets count = ${outlets.length}',
                  );
                  // This is for outlet list, not status check
                  // Navigate to home if there are outlets
                  if (outlets.isNotEmpty) {
                    _navigateToHome();
                  } else {
                    _navigateToNoOutlet();
                  }
                },
              );
            },
          ),
        ],
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo or app icon
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      spreadRadius: 2,
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Center(
                  child: Image.asset(
                    'assets/images/jagoanlaundry 3.png',
                    width: 80,
                    height: 80,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              const SizedBox(height: 32),

              const Text(
                'Jagoan Laundry',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),

              const Text(
                'Kelola outlet laundry dengan mudah',
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
              const SizedBox(height: 40),

              // Loading indicator
              const CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2,
              ),
              const SizedBox(height: 16),

              const Text(
                'Memuat aplikasi...',
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _authService.dispose();
    super.dispose();
  }
}
