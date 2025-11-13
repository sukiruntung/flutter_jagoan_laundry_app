import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/bloc.dart';

class LogoutExample extends StatelessWidget {
  const LogoutExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          BlocConsumer<LoginBloc, LoginState>(
            listener: (context, state) {
              state.when(
                initial: () {},
                loading: () {},
                success: (_) {},
                failed: (message) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Logout failed: $message'),
                      backgroundColor: Colors.red,
                    ),
                  );
                },
                authenticated: (_) {},
                unauthenticated: () {
                  // Logout successful, navigate to login
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/login',
                    (route) => false,
                  );
                },
              );
            },
            builder: (context, state) {
              return IconButton(
                onPressed: state.maybeWhen(
                  loading: () => null, // Disable when loading
                  orElse: () => () {
                    _showLogoutDialog(context);
                  },
                ),
                icon: state.when(
                  loading: () => const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                  initial: () => const Icon(Icons.logout),
                  success: (_) => const Icon(Icons.logout),
                  failed: (_) => const Icon(Icons.logout),
                  authenticated: (_) => const Icon(Icons.logout),
                  unauthenticated: () => const Icon(Icons.logout),
                ),
              );
            },
          ),
        ],
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.home, size: 100, color: Colors.blue),
            SizedBox(height: 24),
            Text(
              'Welcome to Home!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text(
              'You are logged in successfully.',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Logout'),
          content: const Text('Are you sure you want to logout?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                // Trigger logout
                context.read<LoginBloc>().add(
                  const LoginEvent.logoutRequested(),
                );
              },
              child: const Text('Logout'),
            ),
          ],
        );
      },
    );
  }
}
