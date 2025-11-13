import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class WhatsAppLauncher {
  /// Launch WhatsApp with a message to a specific phone number
  ///
  /// [phoneNumber] should be in international format (e.g., 6285228260309)
  /// [message] is the message to be sent
  /// [context] is required for showing error messages
  static Future<bool> sendMessage({
    required String phoneNumber,
    required String message,
    required BuildContext context,
  }) async {
    // Format phone number (ensure it starts with 62 for Indonesia)
    String formattedPhone = _formatPhoneNumber(phoneNumber);

    final encodedMessage = Uri.encodeComponent(message);

    // Try multiple WhatsApp URL schemes for better compatibility
    final whatsappUrls = [
      'whatsapp://send?phone=$formattedPhone&text=$encodedMessage',
      'https://wa.me/$formattedPhone?text=$encodedMessage',
      'https://api.whatsapp.com/send?phone=$formattedPhone&text=$encodedMessage',
    ];

    bool launched = false;
    String? lastError;

    for (String url in whatsappUrls) {
      try {
        final uri = Uri.parse(url);
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
          launched = true;
          break;
        }
      } catch (e) {
        lastError = e.toString();
        continue;
      }
    }

    if (!launched && context.mounted) {
      _showErrorMessage(context, lastError);
    }

    return launched;
  }

  /// Format phone number to Indonesian international format
  static String _formatPhoneNumber(String phoneNumber) {
    String phone = phoneNumber.trim();

    if (phone.startsWith('0')) {
      phone = '62${phone.substring(1)}';
    } else if (phone.startsWith('8')) {
      phone = '62$phone';
    } else if (phone.startsWith('+62')) {
      phone = phone.substring(1);
    } else if (phone.startsWith('62')) {
      // Already in correct format
    } else {
      // Assume it's Indonesian number without country code
      phone = '62$phone';
    }

    return phone;
  }

  /// Show error message to user
  static void _showErrorMessage(BuildContext context, String? error) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          error != null
              ? 'Gagal membuka WhatsApp: $error'
              : 'Aplikasi WhatsApp tidak ditemukan di perangkat Anda.',
        ),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  /// Check if WhatsApp is available on the device
  static Future<bool> isWhatsAppAvailable() async {
    final whatsappUrls = ['whatsapp://send', 'https://wa.me/'];

    for (String url in whatsappUrls) {
      try {
        final uri = Uri.parse(url);
        if (await canLaunchUrl(uri)) {
          return true;
        }
      } catch (e) {
        continue;
      }
    }

    return false;
  }
}
