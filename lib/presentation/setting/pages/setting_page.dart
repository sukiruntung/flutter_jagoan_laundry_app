import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_jagoan_laundry_app/data/datasource/auth_local_datasource.dart';
import 'package:flutter_jagoan_laundry_app/presentation/auth/pages/login_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/finance/pages/finance_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/home/pages/search_customer_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/home/pages/search_member_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/outlet/pages/outlet_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/profile/pages/profile_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/services/pages/service_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/setting/model/setting_item_data.dart';
import 'package:flutter_jagoan_laundry_app/presentation/setting/pages/about_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/setting/pages/help_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/setting/pages/printer_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/setting/widgets/setting_card.dart';
import 'package:flutter_jagoan_laundry_app/presentation/staff/pages/staff_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/payment_method/pages/payment_method_page.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  void _go(String route) {
    // Placeholder hook; update with real navigation when data layer ready.
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Navigate to: $route')));
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Konfirmasi Logout'),
        content: const Text('Apakah Anda yakin ingin keluar dari aplikasi?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              //clear AuthLocalStorage
              AuthLocalDatasource().clearAuthData();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
                (route) => false,
              );
            },
            child: const Text('Keluar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = <SettingsItemData>[
      SettingsItemData(
        icon: Icons.person_outline,
        title: 'Profil',
        subtitle: 'Detail Profil',
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ProfilePage()),
          );
        },
      ),
      SettingsItemData(
        icon: Icons.store_mall_directory_outlined,
        title: 'Outlet',
        subtitle: 'Konfigurasi Outlet',
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const OutletPage()),
        ),
      ),
      SettingsItemData(
        icon: Icons.local_laundry_service_outlined,
        title: 'Layanan',
        subtitle: 'Pengaturan Layanan',
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ServicePage()),
          );
        },
      ),
      SettingsItemData(
        icon: Icons.groups_2_outlined,
        title: 'Karyawan',
        subtitle: 'Kelola Karyawan',
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const StaffPage()),
          );
        },
      ),
      SettingsItemData(
        icon: Icons.payment_outlined,
        title: 'Metode Pembayaran',
        subtitle: 'Kelola Pembayaran',
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const PaymentMethodPage()),
          );
        },
      ),
      SettingsItemData(
        icon: Icons.people_alt_outlined,
        title: 'Pelanggan',
        subtitle: 'Data Pelanggan',
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const SearchCustomerPage()),
          );
        },
      ),
      SettingsItemData(
        icon: Icons.insights_outlined,
        title: 'Keuangan',
        subtitle: 'Kelola Keuangan',
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const FinancePage()),
          );
        },
      ),
      SettingsItemData(
        icon: Icons.print_outlined,
        title: 'Printer',
        subtitle: 'Pengaturan Printer',
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const PrinterPage()),
          );
        },
      ),
      SettingsItemData(
        icon: Icons.help_outline,
        title: 'Bantuan',
        subtitle: 'FAQ & Dukungan',
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const HelpPage()),
          );
        },
      ),
      SettingsItemData(
        icon: Icons.info_outline,
        title: 'Tentang Aplikasi',
        subtitle: 'Informasi Aplikasi',
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AboutPage()),
          );
        },
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F7),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: const Text(
          'Setting',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 22),
        ),
        actions: [
          IconButton(
            tooltip: 'Keluar',
            icon: const Icon(Icons.logout_rounded),
            onPressed: _showLogoutDialog,
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final crossAxisCount = constraints.maxWidth > 600 ? 3 : 2;
            final itemCount = items.length;
            final rows = (itemCount / crossAxisCount).ceil();
            final availableHeight = constraints.maxHeight - 100;
            final cardHeight = (availableHeight / rows) - 20;
            const minHeight = 160.0;
            const maxHeight = 200.0;
            final dynamicHeight = cardHeight.clamp(minHeight, maxHeight);

            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                child: GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 24,
                    mainAxisExtent: dynamicHeight,
                  ),
                  itemCount: items.length,
                  itemBuilder: (_, i) => SettingCard(item: items[i]),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
