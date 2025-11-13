import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_jagoan_laundry_app/core/components/buttons.dart';
import 'package:flutter_jagoan_laundry_app/core/components/spaces.dart';
import 'package:flutter_jagoan_laundry_app/core/constants/colors.dart';
import 'package:flutter_jagoan_laundry_app/core/extensions/build_context_ext.dart';
import '../bloc/register_bloc.dart';
import '../bloc/register_event.dart';
import '../bloc/register_state.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.textBlack),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'Daftar Akun',
          style: TextStyle(
            color: AppColors.textBlack,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: true,
      ),
      body: BlocListener<RegisterBloc, RegisterState>(
        listener: (context, state) {
          state.when(
            initial: () {},
            loading: () {},
            success: (authResponse) {
              context.showSnackBar(
                'Akun berhasil dibuat! Silakan login dengan akun Anda.',
                AppColors.primary,
              );
              // Navigate to login page after successful registration
              Navigator.pushReplacementNamed(context, '/login');
            },
            failed: (message) {
              context.showSnackBar(message, Colors.red);
            },
          );
        },
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: ListView(
              children: [
                const Text(
                  'Yuk buat akun baru dan kelola outlet laundry kamu lebih mudah.',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textBlack,
                  ),
                ),

                SpaceHeight(32),

                _buildTextField(
                  controller: _nameController,
                  label: 'Nama Lengkap',
                  hint: 'Owner LXX',
                  icon: Icons.person_outline,
                ),

                SpaceHeight(16),

                _buildTextField(
                  controller: _emailController,
                  label: 'Email',
                  hint: 'owner@lxx.com',
                  keyboardType: TextInputType.emailAddress,
                  icon: Icons.alternate_email,
                ),

                SpaceHeight(16),

                _buildTextField(
                  controller: _passwordController,
                  label: 'Password',
                  hint: 'password',
                  isObscured: !_isPasswordVisible,
                  icon: Icons.lock_outline,
                  onToggleVisibility: () {
                    setState(() {
                      _isPasswordVisible = !_isPasswordVisible;
                    });
                  },
                ),

                SpaceHeight(16),

                _buildTextField(
                  controller: _confirmPasswordController,
                  label: 'Konfirmasi Password',
                  hint: 'password',
                  isObscured: !_isConfirmPasswordVisible,
                  icon: Icons.lock_reset,
                  onToggleVisibility: () {
                    setState(() {
                      _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
                    });
                  },
                ),

                SpaceHeight(32),

                SizedBox(
                  width: context.deviceWidth,
                  height: 48,
                  child: BlocBuilder<RegisterBloc, RegisterState>(
                    builder: (context, state) {
                      return Button.filled(
                        label: state.maybeWhen(
                          loading: () => 'Memproses...',
                          orElse: () => 'Buat Akun',
                        ),
                        onPressed: state.maybeWhen(
                          loading: () => () {},
                          orElse: () => _handleRegister,
                        ),
                      );
                    },
                  ),
                ),

                SpaceHeight(16),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Sudah punya akun?',
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacementNamed(context, '/login');
                      },
                      child: const Text(
                        'Masuk di sini',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    IconData? icon,
    TextInputType keyboardType = TextInputType.text,
    bool isObscured = false,
    VoidCallback? onToggleVisibility,
  }) {
    final hasText = controller.text.isNotEmpty;
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: isObscured,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: icon != null ? Icon(icon, color: Colors.grey) : null,
        labelStyle: TextStyle(
          color: hasText ? AppColors.primary : Colors.grey,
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
        suffixIcon: onToggleVisibility != null
            ? IconButton(
                onPressed: onToggleVisibility,
                icon: Icon(
                  isObscured ? Icons.visibility_off : Icons.visibility,
                  color: Colors.grey,
                ),
              )
            : null,
      ),
      onChanged: (_) => setState(() {}),
    );
  }

  void _handleRegister() {
    // Validation
    if (_nameController.text.trim().isEmpty) {
      context.showSnackBar('Nama lengkap harus diisi', Colors.red);
      return;
    }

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

    if (_passwordController.text != _confirmPasswordController.text) {
      context.showSnackBar('Konfirmasi password tidak sama', Colors.red);
      return;
    }

    // Trigger register event
    context.read<RegisterBloc>().add(
      RegisterEvent.registerRequested(
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        password: _passwordController.text,
        passwordConfirmation: _confirmPasswordController.text,
      ),
    );
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }
}
