import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_jagoan_laundry_app/core/constants/colors.dart';
import 'package:flutter_jagoan_laundry_app/data/service/auth_service.dart';
import 'package:flutter_jagoan_laundry_app/data/datasource/outlet_local_datasource.dart';
import 'package:flutter_jagoan_laundry_app/data/model/add_staff_model.dart';
import 'package:flutter_jagoan_laundry_app/presentation/staff/bloc/staff_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/staff/bloc/staff_event.dart';
import 'package:flutter_jagoan_laundry_app/presentation/staff/bloc/staff_state.dart';

class AddStaffPage extends StatefulWidget {
  const AddStaffPage({super.key});

  @override
  State<AddStaffPage> createState() => _AddStaffPageState();
}

class _AddStaffPageState extends State<AddStaffPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool obscurePassword = true;
  String? selectedRole = "Karyawan";
  final AuthService _authService = AuthService();
  final OutletLocalDatasource _outletLocalDatasource = OutletLocalDatasource();

  // Biodata Controllers
  final TextEditingController namaController = TextEditingController(text: "");
  final TextEditingController hpController = TextEditingController(text: "");
  final TextEditingController emailController = TextEditingController(text: "");
  final TextEditingController passwordController = TextEditingController(
    text: "",
  );
  final TextEditingController confirmPasswordController = TextEditingController(
    text: "",
  );
  final TextEditingController alamatController = TextEditingController(
    text: "",
  );

  // Permission mapping to match API expectations
  final Map<String, bool> hakAkses = {
    "Membuat Order /Transaksi": true,
    "Membatalkan Order /Transaksi": false,
    "Membuat Pengeluaran": true,
    "Mengelola Layanan / Produk": false,
    "Mengelolan Data Pelanggan": true,
    "Mengelola Data Karyawan": false,
    "Melihat Omset": false,
    "Akses Laporan Transaksi": false,
    "Akses Laporan Keuangan": false,
    "Akses Laporan Pelanggan": false,
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    namaController.dispose();
    hpController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    alamatController.dispose();
    super.dispose();
  }

  // Convert UI permissions to API format
  List<bool> _getPermissionsArray() {
    return [
      hakAkses["Membuat Order /Transaksi"] ?? false,        // create_order
      hakAkses["Membatalkan Order /Transaksi"] ?? false,    // cancel_order
      hakAkses["Membuat Pengeluaran"] ?? false,             // create_expense
      hakAkses["Mengelola Layanan / Produk"] ?? false,      // manage_services
      hakAkses["Mengelolan Data Pelanggan"] ?? false,       // manage_customers
      hakAkses["Mengelola Data Karyawan"] ?? false,         // manage_employees
      hakAkses["Melihat Omset"] ?? false,                   // view_revenue
      hakAkses["Akses Laporan Transaksi"] ?? false,         // view_report_tx
      hakAkses["Akses Laporan Keuangan"] ?? false,          // view_report_finance
      hakAkses["Akses Laporan Pelanggan"] ?? false,         // view_report_customer
    ];
  }

  Future<void> _inviteStaff() async {
    // Validation
    if (namaController.text.trim().isEmpty) {
      _showErrorSnackBar('Nama karyawan harus diisi');
      return;
    }
    if (hpController.text.trim().isEmpty) {
      _showErrorSnackBar('Nomor handphone harus diisi');
      return;
    }
    if (emailController.text.trim().isEmpty) {
      _showErrorSnackBar('Email harus diisi');
      return;
    }
    if (passwordController.text.trim().isEmpty) {
      _showErrorSnackBar('Password harus diisi');
      return;
    }
    if (passwordController.text.length < 6) {
      _showErrorSnackBar('Password minimal 6 karakter');
      return;
    }
    if (passwordController.text != confirmPasswordController.text) {
      _showErrorSnackBar('Konfirmasi password tidak sesuai');
      return;
    }
    if (alamatController.text.trim().isEmpty) {
      _showErrorSnackBar('Alamat harus diisi');
      return;
    }

    try {
      final token = await _authService.getAuthToken();
      final outletId = await _outletLocalDatasource.getActiveOutletId();

      if (token == null || outletId == null) {
        _showErrorSnackBar('Gagal mendapatkan data user atau outlet');
        return;
      }

      final request = AddStaffRequestModel(
        name: namaController.text.trim(),
        phone: hpController.text.trim(),
        email: emailController.text.trim(),
        role: selectedRole?.toLowerCase() ?? 'karyawan',
        password: passwordController.text.trim(),
        passwordConfirmation: confirmPasswordController.text.trim(),
        address: alamatController.text.trim(),
        permissions: _getPermissionsArray(),
      );

      if (!mounted) return;

      context.read<StaffBloc>().add(
        StaffEvent.inviteStaff(
          token: token,
          outletId: outletId,
          request: request,
        ),
      );
    } catch (e) {
      _showErrorSnackBar('Terjadi kesalahan: ${e.toString()}');
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return BlocConsumer<StaffBloc, StaffState>(
      listener: (context, state) {
        if (state.isInviteSuccess) {
          // Just navigate back and let staff_page handle the success message
          Navigator.of(context).pop();
        } else if (state.isFailed) {
          _showErrorSnackBar(state.error ?? 'Terjadi kesalahan');
        }
      },
      builder: (context, state) {
        return Scaffold(
      appBar: AppBar(
        title: const Text("Tambah Karyawan"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(12),
            ),
            child: TabBar(
              controller: _tabController,
              indicator: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(10),
              ),
              indicatorSize: TabBarIndicatorSize.tab,
              dividerColor: Colors.transparent,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.black,
              labelStyle: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
              unselectedLabelStyle: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
              tabs: const [
                Tab(text: "Biodata"),
                Tab(text: "Akses"),
              ],
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Tab Biodata
          _buildBiodataForm(),

          // Tab Akses
          _buildAksesForm(),
        ],
      ),

      // Tombol Simpan
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.1),
              spreadRadius: 1,
              blurRadius: 4,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: ElevatedButton(
          onPressed: state.isInviting ? null : _inviteStaff,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 0,
          ),
          child: state.isInviting
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                )
              : const Text(
                  "Simpan Karyawan",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
        ),
      ),
        );
      },
    );
  }

  // ------------------ BIODATA ------------------
  Widget _buildBiodataForm() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Nama Karyawan
          _buildCustomTextField(
            controller: namaController,
            label: "Nama Karyawan",
            hint: "Masukkan nama lengkap",
            icon: Icons.person_outline,
          ),
          const SizedBox(height: 16),

          // No. Handphone
          _buildCustomTextField(
            controller: hpController,
            label: "No. Handphone",
            hint: "08xxxxxxxxxx",
            icon: Icons.phone_outlined,
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 16),

          // Email
          _buildCustomTextField(
            controller: emailController,
            label: "Email",
            hint: "example@gmail.com",
            icon: Icons.email_outlined,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 16),

          // Password
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withValues(alpha: 0.1),
                  spreadRadius: 1,
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: TextField(
              controller: passwordController,
              obscureText: obscurePassword,
              decoration: InputDecoration(
                labelText: "Password",
                hintText: "Minimal 6 karakter",
                hintStyle: TextStyle(color: Colors.grey[400]),
                prefixIcon: Container(
                  margin: const EdgeInsets.all(12),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.lock_outline,
                    color: AppColors.primary,
                    size: 20,
                  ),
                ),
                suffixIcon: IconButton(
                  icon: Icon(
                    obscurePassword
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    color: Colors.grey[600],
                  ),
                  onPressed: () {
                    setState(() {
                      obscurePassword = !obscurePassword;
                    });
                  },
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                floatingLabelStyle: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Confirm Password
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withValues(alpha: 0.1),
                  spreadRadius: 1,
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: TextField(
              controller: confirmPasswordController,
              obscureText: obscurePassword,
              decoration: InputDecoration(
                labelText: "Konfirmasi Password",
                hintText: "Masukkan ulang password",
                hintStyle: TextStyle(color: Colors.grey[400]),
                prefixIcon: Container(
                  margin: const EdgeInsets.all(12),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.lock_outline,
                    color: AppColors.primary,
                    size: 20,
                  ),
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                floatingLabelStyle: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Role Dropdown
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withValues(alpha: 0.1),
                  spreadRadius: 1,
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: DropdownButtonFormField<String>(
              value: selectedRole,
              decoration: InputDecoration(
                labelText: "Role Karyawan",
                prefixIcon: Container(
                  margin: const EdgeInsets.all(12),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.work_outline,
                    color: AppColors.primary,
                    size: 20,
                  ),
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                floatingLabelStyle: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              items: const [
                DropdownMenuItem(
                  value: "Karyawan",
                  child: Row(
                    children: [
                      Icon(Icons.point_of_sale, size: 18, color: Colors.blue),
                      SizedBox(width: 8),
                      Text("Karyawan"),
                    ],
                  ),
                ),
                DropdownMenuItem(
                  value: "Owner",
                  child: Row(
                    children: [
                      Icon(
                        Icons.admin_panel_settings,
                        size: 18,
                        color: Colors.orange,
                      ),
                      SizedBox(width: 8),
                      Text("Owner"),
                    ],
                  ),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  selectedRole = value;
                });
              },
            ),
          ),
          const SizedBox(height: 16),

          // Alamat
          _buildCustomTextField(
            controller: alamatController,
            label: "Alamat Lengkap",
            hint: "Masukkan alamat lengkap",
            icon: Icons.location_on_outlined,
            maxLines: 3,
          ),
        ],
      ),
    );
  }

  Widget _buildCustomTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    int maxLines = 1,
    TextInputType? keyboardType,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            spreadRadius: 1,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          hintStyle: TextStyle(color: Colors.grey[400]),
          prefixIcon: Container(
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: AppColors.primary, size: 20),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 16,
          ),
          floatingLabelStyle: TextStyle(
            color: AppColors.primary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  // ------------------ AKSES ------------------
  Widget _buildAksesForm() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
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
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.security,
                    color: AppColors.primary,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Pengaturan Hak Akses",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        "Role: $selectedRole",
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Permissions List
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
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
              children: hakAkses.keys
                  .map((key) => _buildPermissionTile(key))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPermissionTile(String permission) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Colors.grey.withValues(alpha: 0.1),
            width: 0.5,
          ),
        ),
      ),
      child: SwitchListTile(
        title: Text(
          permission,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
        subtitle: Text(
          _getPermissionDescription(permission),
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
        secondary: Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: hakAkses[permission] == true
                ? AppColors.primary.withValues(alpha: 0.1)
                : Colors.grey.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Icon(
            _getPermissionIcon(permission),
            color: hakAkses[permission] == true
                ? AppColors.primary
                : Colors.grey,
            size: 16,
          ),
        ),
        value: hakAkses[permission] ?? false,
        onChanged: (value) {
          setState(() {
            hakAkses[permission] = value;
          });
        },
        activeColor: AppColors.primary,
      ),
    );
  }

  String _getPermissionDescription(String permission) {
    switch (permission) {
      case "Membuat Order /Transaksi":
        return "Dapat membuat order/transaksi baru";
      case "Membatalkan Order /Transaksi":
        return "Dapat membatalkan order/transaksi";
      case "Membuat Pengeluaran":
        return "Dapat mencatat pengeluaran";
      case "Cuci":
        return "Akses ke proses pencucian";
      case "Kering":
        return "Akses ke proses pengeringan";
      case "Setrika":
        return "Akses ke proses setrika";
      case "Packing":
        return "Akses ke proses packing";
      case "Mengelola Layanan / Produk":
        return "Dapat mengelola layanan dan produk";
      case "Mengelolan Data Pelanggan":
        return "Dapat mengelola data pelanggan";
      case "Mengelola Data Karyawan":
        return "Dapat mengelola data karyawan";
      case "Akses Laporan Transaksii":
        return "Dapat mengakses laporan transaksi";
      default:
        return "Hak akses khusus";
    }
  }

  IconData _getPermissionIcon(String permission) {
    switch (permission) {
      case "Membuat Order /Transaksi":
        return Icons.add_circle_outline;
      case "Membatalkan Order /Transaksi":
        return Icons.cancel_outlined;
      case "Membuat Pengeluaran":
        return Icons.money_off_outlined;
      case "Cuci":
        return Icons.local_laundry_service_outlined;
      case "Kering":
        return Icons.dry_outlined;
      case "Setrika":
        return Icons.iron_outlined;
      case "Packing":
        return Icons.inventory_2_outlined;
      case "Mengelola Layanan / Produk":
        return Icons.shopping_bag_outlined;
      case "Mengelolan Data Pelanggan":
        return Icons.people_outline;
      case "Mengelola Data Karyawan":
        return Icons.badge_outlined;
      case "Akses Laporan Transaksii":
        return Icons.assessment_outlined;
      default:
        return Icons.security;
    }
  }
}
