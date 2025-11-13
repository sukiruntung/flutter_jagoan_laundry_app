import 'package:flutter/material.dart';
import 'package:flutter_jagoan_laundry_app/core/constants/colors.dart';
import 'package:flutter_jagoan_laundry_app/core/components/custom_appbar.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F7),
      appBar: const CustomAppBar(title: 'Tentang Aplikasi'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // App Logo & Info
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(16),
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
              children: [
                // App Logo
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Icon(
                    Icons.local_laundry_service,
                    size: 40,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 16),

                // App Name
                Text(
                  'Jagoan Laundry',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textBlack,
                  ),
                ),
                const SizedBox(height: 4),

                // Version
                Text(
                  'Versi 1.0.0',
                  style: TextStyle(fontSize: 14, color: AppColors.grey),
                ),
                const SizedBox(height: 8),

                // Tagline
                Text(
                  'Solusi Manajemen Laundry Terdepan',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Description
          _buildInfoCard(
            title: 'Tentang Aplikasi',
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Jagoan Laundry adalah aplikasi manajemen laundry yang dirancang khusus untuk membantu pemilik usaha laundry dalam mengelola bisnis mereka dengan lebih efisien dan modern.',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.grey,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Fitur Utama:',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textBlack,
                  ),
                ),
                const SizedBox(height: 8),
                ...[
                  '• Manajemen pesanan laundry',
                  '• Tracking status real-time',
                  '• Laporan keuangan lengkap',
                  '• Multi-outlet support',
                  '• Integrasi printer thermal',
                  '• Backup data otomatis',
                ].map(
                  (feature) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(
                      feature,
                      style: TextStyle(fontSize: 13, color: AppColors.grey),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Developer Info
          _buildInfoCard(
            title: 'Developer',
            content: Column(
              children: [
                _buildDeveloperItem(
                  name: 'PT. Jagoan Digital Indonesia',
                  role: 'Software Development Company',
                  icon: Icons.business,
                ),
                const SizedBox(height: 12),
                _buildDeveloperItem(
                  name: 'Tim Flutter Indonesia',
                  role: 'Mobile App Development Team',
                  icon: Icons.groups,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Contact Info
          _buildInfoCard(
            title: 'Kontak Developer',
            content: Column(
              children: [
                _buildContactItem(
                  icon: Icons.email,
                  label: 'Email',
                  value: 'developer@jagoanlaundry.com',
                  color: Colors.blue,
                ),
                const SizedBox(height: 12),
                _buildContactItem(
                  icon: Icons.language,
                  label: 'Website',
                  value: 'www.jagoanlaundry.com',
                  color: AppColors.primary,
                ),
                const SizedBox(height: 12),
                _buildContactItem(
                  icon: Icons.phone,
                  label: 'Support',
                  value: '+62 21 1234 5678',
                  color: Colors.green,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Version & Build Info
          _buildInfoCard(
            title: 'Informasi Versi',
            content: Column(
              children: [
                _buildVersionItem('Versi Aplikasi', '1.0.0'),
                _buildVersionItem('Build Number', '100001'),
                _buildVersionItem('Flutter Version', '3.24.0'),
                _buildVersionItem('Platform', 'Android & iOS'),
                _buildVersionItem('Tanggal Rilis', '10 September 2025'),
                _buildVersionItem('Update Terakhir', '10 September 2025'),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Legal Info
          _buildInfoCard(
            title: 'Legal',
            content: Column(
              children: [
                _buildLegalItem(
                  title: 'Syarat & Ketentuan',
                  onTap: () => _showLegalDialog(context, 'Syarat & Ketentuan'),
                ),
                const Divider(height: 24),
                _buildLegalItem(
                  title: 'Kebijakan Privasi',
                  onTap: () => _showLegalDialog(context, 'Kebijakan Privasi'),
                ),
                const Divider(height: 24),
                _buildLegalItem(
                  title: 'Lisensi Open Source',
                  onTap: () => _showLegalDialog(context, 'Lisensi Open Source'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Copyright
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Icon(Icons.copyright, color: AppColors.primary, size: 20),
                const SizedBox(height: 8),
                Text(
                  '© 2025 PT. Jagoan Digital Indonesia',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'All rights reserved',
                  style: TextStyle(fontSize: 11, color: AppColors.grey),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildInfoCard({required String title, required Widget content}) {
    return Container(
      padding: const EdgeInsets.all(16),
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
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.textBlack,
            ),
          ),
          const SizedBox(height: 12),
          content,
        ],
      ),
    );
  }

  Widget _buildDeveloperItem({
    required String name,
    required String role,
    required IconData icon,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: AppColors.primary, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textBlack,
                ),
              ),
              Text(role, style: TextStyle(fontSize: 12, color: AppColors.grey)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildContactItem({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(fontSize: 12, color: AppColors.grey),
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildVersionItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 13, color: AppColors.grey)),
          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: AppColors.textBlack,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegalItem({required String title, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColors.textBlack,
            ),
          ),
          Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.grey),
        ],
      ),
    );
  }

  static void _showLegalDialog(BuildContext context, String title) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: SingleChildScrollView(
          child: Text(
            _getLegalContent(title),
            style: const TextStyle(fontSize: 13),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  static String _getLegalContent(String type) {
    switch (type) {
      case 'Syarat & Ketentuan':
        return '''1. Penggunaan Aplikasi
Dengan menggunakan aplikasi Jagoan Laundry, Anda menyetujui untuk mematuhi semua syarat dan ketentuan yang berlaku.

2. Akun Pengguna
- Anda bertanggung jawab untuk menjaga keamanan akun Anda
- Dilarang berbagi informasi login dengan pihak lain
- Segera laporkan jika terjadi penyalahgunaan akun

3. Data dan Privasi
- Data pelanggan harus dijaga kerahasiaannya
- Backup data secara berkala untuk menghindari kehilangan
- Kami tidak bertanggung jawab atas kehilangan data akibat kelalaian pengguna

4. Pembaruan Aplikasi
- Aplikasi akan diperbarui secara berkala
- Fitur dapat berubah tanpa pemberitahuan sebelumnya
- Dukungan untuk versi lama dapat dihentikan

5. Batasan Tanggung Jawab
PT. Jagoan Digital Indonesia tidak bertanggung jawab atas kerugian yang timbul akibat penggunaan aplikasi ini.''';

      case 'Kebijakan Privasi':
        return '''1. Pengumpulan Data
Kami mengumpulkan data yang diperlukan untuk pengoperasian aplikasi, termasuk:
- Informasi profil pengguna
- Data transaksi laundry
- Log aktivitas aplikasi

2. Penggunaan Data
Data yang dikumpulkan digunakan untuk:
- Menyediakan layanan aplikasi
- Meningkatkan kualitas aplikasi
- Analisis penggunaan fitur

3. Perlindungan Data
- Data dienkripsi dan disimpan dengan aman
- Akses data dibatasi sesuai kebutuhan
- Backup data dilakukan secara rutin

4. Berbagi Data
Kami tidak akan membagikan data personal Anda dengan pihak ketiga tanpa persetujuan, kecuali diwajibkan oleh hukum.

5. Hak Pengguna
Anda memiliki hak untuk:
- Mengakses data personal Anda
- Meminta penghapusan data
- Mengubah pengaturan privasi''';

      case 'Lisensi Open Source':
        return '''Aplikasi ini menggunakan beberapa library open source:

1. Flutter Framework
- Lisensi: BSD 3-Clause
- Copyright: Google Inc.

2. Dart Language
- Lisensi: BSD 3-Clause
- Copyright: Google Inc.

3. Third-party Packages:
- bloc: MIT License
- http: BSD 3-Clause
- shared_preferences: BSD 3-Clause
- sqflite: MIT License
- path_provider: BSD 3-Clause

Untuk lisensi lengkap masing-masing package, silakan kunjungi pub.dev atau repository GitHub yang bersangkutan.

Kami berterima kasih kepada komunitas open source yang telah berkontribusi dalam pengembangan aplikasi ini.''';

      default:
        return 'Konten tidak tersedia.';
    }
  }
}
