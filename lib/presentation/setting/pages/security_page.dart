import 'package:flutter/material.dart';
import 'package:flutter_jagoan_laundry_app/core/constants/colors.dart';
import 'package:flutter_jagoan_laundry_app/core/components/custom_appbar.dart';

class SecurityPage extends StatefulWidget {
  const SecurityPage({super.key});

  @override
  State<SecurityPage> createState() => _SecurityPageState();
}

class _SecurityPageState extends State<SecurityPage> {
  bool _enableBiometric = false;
  bool _enablePinLock = true;
  bool _enableTwoFactor = false;
  bool _autoLogout = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F7),
      appBar: const CustomAppBar(title: 'Keamanan'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Password Section
          _buildSectionCard(
            title: 'Kata Sandi',
            children: [
              _buildSecurityItem(
                icon: Icons.lock_outline,
                title: 'Ubah Kata Sandi',
                subtitle: 'Perbarui kata sandi akun Anda',
                onTap: () => _showChangePasswordDialog(),
              ),
              const Divider(height: 1),
              _buildSecurityItem(
                icon: Icons.history,
                title: 'Riwayat Login',
                subtitle: 'Lihat aktivitas login terbaru',
                onTap: () => _showLoginHistory(),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Biometric & Security
          _buildSectionCard(
            title: 'Autentikasi',
            children: [
              _buildSwitchItem(
                icon: Icons.fingerprint,
                title: 'Autentikasi Biometrik',
                subtitle: 'Gunakan sidik jari atau Face ID',
                value: _enableBiometric,
                onChanged: (value) {
                  setState(() {
                    _enableBiometric = value;
                  });
                },
              ),
              const Divider(height: 1),
              _buildSwitchItem(
                icon: Icons.pin,
                title: 'Kunci PIN',
                subtitle: 'Aktifkan kunci PIN 6 digit',
                value: _enablePinLock,
                onChanged: (value) {
                  setState(() {
                    _enablePinLock = value;
                  });
                },
              ),
              const Divider(height: 1),
              _buildSwitchItem(
                icon: Icons.security,
                title: 'Verifikasi 2 Langkah',
                subtitle: 'Keamanan tambahan dengan SMS',
                value: _enableTwoFactor,
                onChanged: (value) {
                  setState(() {
                    _enableTwoFactor = value;
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Session Management
          _buildSectionCard(
            title: 'Sesi',
            children: [
              _buildSwitchItem(
                icon: Icons.timer_outlined,
                title: 'Logout Otomatis',
                subtitle: 'Keluar otomatis setelah 30 menit',
                value: _autoLogout,
                onChanged: (value) {
                  setState(() {
                    _autoLogout = value;
                  });
                },
              ),
              const Divider(height: 1),
              _buildSecurityItem(
                icon: Icons.devices_other,
                title: 'Perangkat Terdaftar',
                subtitle: 'Kelola perangkat yang terhubung',
                onTap: () => _showDeviceManagement(),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Emergency Options
          _buildSectionCard(
            title: 'Darurat',
            children: [
              _buildSecurityItem(
                icon: Icons.logout,
                title: 'Keluar dari Semua Perangkat',
                subtitle: 'Keluar dari semua sesi aktif',
                onTap: () => _showLogoutAllDialog(),
                textColor: Colors.orange,
              ),
              const Divider(height: 1),
              _buildSecurityItem(
                icon: Icons.block,
                title: 'Nonaktifkan Akun',
                subtitle: 'Nonaktifkan akun sementara',
                onTap: () => _showDeactivateDialog(),
                textColor: Colors.red,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required List<Widget> children,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textBlack,
              ),
            ),
          ),
          ...children,
        ],
      ),
    );
  }

  Widget _buildSecurityItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    Color? textColor,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: (textColor ?? AppColors.primary).withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: textColor ?? AppColors.primary, size: 20),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: textColor ?? AppColors.textBlack,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(fontSize: 12, color: AppColors.grey),
      ),
      trailing: Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.grey),
      onTap: onTap,
    );
  }

  Widget _buildSwitchItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: AppColors.primary, size: 20),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: AppColors.textBlack,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(fontSize: 12, color: AppColors.grey),
      ),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: AppColors.primary,
      ),
    );
  }

  void _showChangePasswordDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Ubah Kata Sandi'),
        content: const Text('Fitur ubah kata sandi akan segera tersedia.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showLoginHistory() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        minChildSize: 0.5,
        maxChildSize: 0.9,
        expand: false,
        builder: (context, scrollController) => Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Text(
                'Riwayat Login',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  itemCount: 5,
                  itemBuilder: (context, index) => ListTile(
                    leading: CircleAvatar(
                      backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                      child: Icon(
                        Icons.phone_android,
                        color: AppColors.primary,
                        size: 20,
                      ),
                    ),
                    title: Text('Android Device ${index + 1}'),
                    subtitle: Text(
                      '${DateTime.now().subtract(Duration(days: index)).toString().split(' ')[0]} - Jakarta',
                    ),
                    trailing: index == 0
                        ? Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.green.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              'Aktif',
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.green,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          )
                        : null,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDeviceManagement() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Fitur kelola perangkat akan segera tersedia'),
      ),
    );
  }

  void _showLogoutAllDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Keluar dari Semua Perangkat'),
        content: const Text(
          'Apakah Anda yakin ingin keluar dari semua perangkat? Anda harus login ulang di semua perangkat.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Berhasil keluar dari semua perangkat'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text('Keluar', style: TextStyle(color: Colors.orange)),
          ),
        ],
      ),
    );
  }

  void _showDeactivateDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Nonaktifkan Akun'),
        content: const Text(
          'Apakah Anda yakin ingin menonaktifkan akun? Akun akan dinonaktifkan sementara dan dapat diaktifkan kembali.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Akun berhasil dinonaktifkan'),
                  backgroundColor: Colors.red,
                ),
              );
            },
            child: const Text(
              'Nonaktifkan',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}
