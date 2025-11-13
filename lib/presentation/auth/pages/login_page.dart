import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_jagoan_laundry_app/core/assets/assets.gen.dart';
import 'package:flutter_jagoan_laundry_app/core/components/buttons.dart';
import 'package:flutter_jagoan_laundry_app/core/components/spaces.dart';
import 'package:flutter_jagoan_laundry_app/core/constants/colors.dart';
import 'package:flutter_jagoan_laundry_app/core/extensions/build_context_ext.dart';
import 'package:flutter_jagoan_laundry_app/presentation/auth/pages/register_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/outlet/bloc/outlet_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/outlet/bloc/outlet_event.dart';
import 'package:flutter_jagoan_laundry_app/presentation/outlet/bloc/outlet_state.dart';
import '../bloc/login_bloc.dart';
import '../bloc/login_event.dart';
import '../bloc/login_state.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          'Masuk',
          style: TextStyle(
            color: AppColors.textBlack,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: true,
      ),
      body: MultiBlocListener(
        listeners: [
          BlocListener<LoginBloc, LoginState>(
            listener: (context, state) {
              state.when(
                initial: () {},
                loading: () {},
                success: (authResponse) {
                  context.showSnackBar(
                    'Login berhasil! Selamat datang ${authResponse.user.name}',
                    AppColors.primary,
                  );
                  // Clear outlet cache dan fetch fresh outlets after successful login
                  context.read<OutletBloc>().add(const OutletEvent.reset());
                  context.read<OutletBloc>().add(
                    OutletEvent.fetchOutlets(token: authResponse.token),
                  );
                },
                failed: (message) {
                  context.showSnackBar(message, Colors.red);
                },
                authenticated: (authResponse) {
                  // Auto-login success, clear cache dan fetch fresh outlets
                  context.read<OutletBloc>().add(const OutletEvent.reset());
                  context.read<OutletBloc>().add(
                    OutletEvent.fetchOutlets(token: authResponse.token),
                  );
                },
                unauthenticated: () {
                  // Stay on login page
                },
              );
            },
          ),
          BlocListener<OutletBloc, OutletState>(
            listener: (context, state) {
              state.maybeWhen(
                success: (outletStatus) {
                  // Legacy checkStatus response handling
                  if (outletStatus.hasOutlets) {
                    Navigator.pushReplacementNamed(context, '/home');
                  } else {
                    Navigator.pushReplacementNamed(context, '/no-outlet');
                  }
                },
                listSuccess: (outlets, activeOutlet, message, navigateToHome) {
                  // Fresh outlets fetched, navigate based on outlets availability
                  if (outlets.isNotEmpty) {
                    Navigator.pushReplacementNamed(context, '/home');
                  } else {
                    Navigator.pushReplacementNamed(context, '/no-outlet');
                  }
                },
                failed: (message) {
                  context.showSnackBar(
                    'Gagal memeriksa status outlet: $message',
                    Colors.orange,
                  );
                  Navigator.pushReplacementNamed(context, '/home');
                },
                orElse: () {},
              );
            },
          ),
        ],
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: ListView(
              children: [
                const SizedBox(height: 40),
                Center(
                  child: Image.asset(
                    Assets.images.jagoanlaundry3.path,
                    height: 110,
                  ),
                ),
                SpaceHeight(72),
                _buildEmailField(),
                const SizedBox(height: 14),
                _buildPasswordField(),

                SpaceHeight(24),
                SizedBox(
                  width: context.deviceWidth,
                  height: 48,
                  child: BlocBuilder<LoginBloc, LoginState>(
                    builder: (context, state) {
                      return Button.filled(
                        label: state.maybeWhen(
                          loading: () => 'Memproses...',
                          orElse: () => 'Masuk',
                        ),
                        onPressed: state.maybeWhen(
                          loading: () => () {},
                          orElse: () => _handleLogin,
                        ),
                      );
                    },
                  ),
                ),
                SpaceHeight(14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Belum punya akun?',
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                    TextButton(
                      onPressed: () => context.push(const RegisterPage()),
                      child: const Text(
                        'Daftar di sini',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: const TextStyle(color: Colors.grey, fontSize: 14),
                    children: [
                      const TextSpan(text: 'Untuk melanjutkan, setujui '),
                      TextSpan(
                        text: 'Ketentuan Layanan',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const TextSpan(text: ' dan '),
                      TextSpan(
                        text: 'Kebijakan Privasi',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const TextSpan(text: '.'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmailField() {
    return TextField(
      controller: _emailController,
      keyboardType: TextInputType.emailAddress,
      decoration: InputDecoration(
        labelText: 'Email',
        hintText: 'owner@lxx.com',
        labelStyle: TextStyle(
          color: _emailController.text.isNotEmpty
              ? AppColors.primary
              : Colors.grey,
          fontSize: 14,
        ),
        hintStyle: const TextStyle(color: Colors.grey, fontSize: 16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary),
        ),
        filled: true,
        fillColor: Colors.grey.shade50,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        prefixIcon: const Icon(Icons.alternate_email, color: Colors.grey),
      ),
      onChanged: (_) => setState(() {}),
    );
  }

  Widget _buildPasswordField() {
    return TextField(
      controller: _passwordController,
      obscureText: !_isPasswordVisible,
      decoration: InputDecoration(
        labelText: 'Password',
        hintText: 'password',
        labelStyle: TextStyle(
          color: _passwordController.text.isNotEmpty
              ? AppColors.primary
              : Colors.grey,
          fontSize: 14,
        ),
        hintStyle: const TextStyle(color: Colors.grey, fontSize: 16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary),
        ),
        filled: true,
        fillColor: Colors.grey.shade50,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        prefixIcon: const Icon(Icons.lock_outline, color: Colors.grey),
        suffixIcon: IconButton(
          icon: Icon(
            _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
            color: Colors.grey,
          ),
          onPressed: () {
            setState(() {
              _isPasswordVisible = !_isPasswordVisible;
            });
          },
        ),
      ),
      onChanged: (_) => setState(() {}),
    );
  }

  void _handleLogin() {
    // Validation
    if (_emailController.text.trim().isEmpty) {
      context.showSnackBar('Email harus diisi', Colors.red);
      return;
    }

    if (!_isValidEmail(_emailController.text.trim())) {
      context.showSnackBar('Format email tidak valid', Colors.red);
      return;
    }

    if (_passwordController.text.isEmpty) {
      context.showSnackBar('Password harus diisi', Colors.red);
      return;
    }

    if (_passwordController.text.length < 6) {
      context.showSnackBar('Password minimal 6 karakter', Colors.red);
      return;
    }

    // Trigger login event
    context.read<LoginBloc>().add(
      LoginEvent.loginRequested(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      ),
    );
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
