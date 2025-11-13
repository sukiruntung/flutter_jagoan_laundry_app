import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:flutter_jagoan_laundry_app/core/constants/colors.dart';
import 'package:flutter_jagoan_laundry_app/core/components/custom_appbar.dart';
import 'package:flutter_jagoan_laundry_app/presentation/staff/pages/add_staff_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/staff/bloc/staff_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/staff/bloc/staff_event.dart';
import 'package:flutter_jagoan_laundry_app/presentation/staff/bloc/staff_state.dart';
import 'package:flutter_jagoan_laundry_app/data/model/staff_response_model.dart';
import 'package:flutter_jagoan_laundry_app/data/service/auth_service.dart';
import 'package:flutter_jagoan_laundry_app/data/datasource/outlet_local_datasource.dart';

class StaffPage extends StatefulWidget {
  const StaffPage({super.key});

  @override
  State<StaffPage> createState() => _StaffPageState();
}

class _StaffPageState extends State<StaffPage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  final List<Staff> _staffList = [
    Staff(
      id: 1,
      name: 'Maya Sari',
      email: 'maya@gmail.com',
      phone: '08123456789',
      role: 'Kasir',
      address: 'Jalan Kertajaya Nomor 5 Perum Melati',
      isActive: true,
      joinDate: DateTime(2024, 1, 15),
      permissions: StaffPermissions(
        canViewOrders: true,
        canCreateOrders: true,
        canEditOrders: false,
        canDeleteOrders: false,
        canManageStaff: false,
        canViewReports: false,
        canManageSettings: false,
      ),
    ),
    Staff(
      id: 2,
      name: 'Ahmad Rizki',
      email: 'ahmad.rizki@gmail.com',
      phone: '08234567890',
      role: 'Admin',
      address: 'Jalan Sudirman No. 12 Blok A',
      isActive: true,
      joinDate: DateTime(2023, 8, 10),
      permissions: StaffPermissions(
        canViewOrders: true,
        canCreateOrders: true,
        canEditOrders: true,
        canDeleteOrders: true,
        canManageStaff: true,
        canViewReports: true,
        canManageSettings: true,
      ),
    ),
    Staff(
      id: 3,
      name: 'Siti Nurhaliza',
      email: 'siti.nur@gmail.com',
      phone: '08345678901',
      role: 'Kasir',
      address: 'Jalan Merdeka Raya No. 45',
      isActive: true,
      joinDate: DateTime(2024, 3, 20),
      permissions: StaffPermissions(
        canViewOrders: true,
        canCreateOrders: true,
        canEditOrders: false,
        canDeleteOrders: false,
        canManageStaff: false,
        canViewReports: false,
        canManageSettings: false,
      ),
    ),
    Staff(
      id: 4,
      name: 'Budi Santoso',
      email: 'budi.santoso@gmail.com',
      phone: '08456789012',
      role: 'Kasir',
      address: 'Jalan Pahlawan No. 8 RT 02 RW 03',
      isActive: false,
      joinDate: DateTime(2023, 12, 5),
      permissions: StaffPermissions(
        canViewOrders: true,
        canCreateOrders: true,
        canEditOrders: false,
        canDeleteOrders: false,
        canManageStaff: false,
        canViewReports: false,
        canManageSettings: false,
      ),
    ),
    Staff(
      id: 5,
      name: 'Linda Wati',
      email: 'linda.wati@gmail.com',
      phone: '08567890123',
      role: 'Admin',
      address: 'Jalan Gatot Subroto No. 15 Lantai 2',
      isActive: true,
      joinDate: DateTime(2024, 2, 28),
      permissions: StaffPermissions(
        canViewOrders: true,
        canCreateOrders: true,
        canEditOrders: true,
        canDeleteOrders: true,
        canManageStaff: true,
        canViewReports: true,
        canManageSettings: true,
      ),
    ),
  ];

  List<Staff> get _filteredStaff {
    if (_searchQuery.isEmpty) return _staffList;
    return _staffList
        .where(
          (staff) =>
              staff.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              staff.email.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              staff.role.toLowerCase().contains(_searchQuery.toLowerCase()),
        )
        .toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F7),
      appBar: const CustomAppBar(title: 'Manajemen Karyawan'),
      body: Column(
        children: [
          // Search Bar
          Container(
            margin: const EdgeInsets.all(16),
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
            child: TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Cari karyawan, email, atau role...',
                hintStyle: TextStyle(color: AppColors.grey),
                prefixIcon: Icon(Icons.search, color: AppColors.grey),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: Icon(Icons.clear, color: AppColors.grey),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _searchQuery = '';
                          });
                        },
                      )
                    : null,
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
              ),
            ),
          ),

          // Content
          Expanded(
            child: _filteredStaff.isEmpty
                ? _buildEmptyState()
                : _buildStaffList(),
          ),
        ],
      ),

      // Add Button
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _navigateToAddStaff,
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        icon: const Icon(Icons.person_add),
        label: const Text(
          'Tambah Karyawan',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  Widget _buildStat(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.white.withValues(alpha: 0.9),
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off, size: 64, color: AppColors.grey),
          const SizedBox(height: 16),
          Text(
            'Tidak ada karyawan ditemukan',
            style: TextStyle(
              fontSize: 16,
              color: AppColors.grey,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Coba ubah kata kunci pencarian',
            style: TextStyle(fontSize: 14, color: AppColors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildStaffList() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: _filteredStaff.length,
      itemBuilder: (context, index) {
        return _buildStaffCard(_filteredStaff[index]);
      },
    );
  }

  Widget _buildStaffCard(Staff staff) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: staff.isActive
              ? Colors.transparent
              : Colors.orange.withValues(alpha: 0.3),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: InkWell(
        onTap: () => _showStaffDetail(staff),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Avatar
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.3),
                  ),
                ),
                child: Center(
                  child: Text(
                    staff.name
                        .split(' ')
                        .map((e) => e[0])
                        .take(2)
                        .join()
                        .toUpperCase(),
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),

              // Staff Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            staff.name,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: staff.isActive
                                  ? AppColors.textBlack
                                  : AppColors.grey,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: staff.role == 'Admin'
                                ? AppColors.primary.withValues(alpha: 0.1)
                                : AppColors.secondary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                staff.role == 'Admin'
                                    ? Icons.admin_panel_settings
                                    : Icons.point_of_sale,
                                size: 12,
                                color: staff.role == 'Admin'
                                    ? AppColors.primary
                                    : AppColors.secondary,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                staff.role,
                                style: TextStyle(
                                  fontSize: 10,
                                  color: staff.role == 'Admin'
                                      ? AppColors.primary
                                      : AppColors.secondary,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (!staff.isActive) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.grey.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              'Nonaktif',
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.orange,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          Icons.email_outlined,
                          size: 12,
                          color: AppColors.grey,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            staff.email,
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.grey,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        Icon(
                          Icons.phone_outlined,
                          size: 12,
                          color: AppColors.grey,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          staff.phone,
                          style: TextStyle(fontSize: 12, color: AppColors.grey),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Action Menu
              PopupMenuButton<String>(
                onSelected: (value) {
                  if (value == 'edit') {
                    _editStaff(staff);
                  } else if (value == 'toggle') {
                    _toggleStaff(staff);
                  } else if (value == 'delete') {
                    _deleteStaff(staff);
                  }
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: 'edit',
                    child: Row(
                      children: [
                        Icon(Icons.edit, size: 16),
                        SizedBox(width: 8),
                        Text('Edit'),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: 'toggle',
                    child: Row(
                      children: [
                        Icon(
                          staff.isActive ? Icons.person_off : Icons.person,
                          size: 16,
                          color: staff.isActive ? Colors.orange : Colors.green,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          staff.isActive ? 'Nonaktifkan' : 'Aktifkan',
                          style: TextStyle(
                            color: staff.isActive
                                ? Colors.orange
                                : Colors.green,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'delete',
                    child: Row(
                      children: [
                        Icon(Icons.delete, size: 16, color: Colors.red),
                        SizedBox(width: 8),
                        Text('Hapus', style: TextStyle(color: Colors.red)),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatJoinDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays < 30) {
      return '${difference.inDays} hari lalu';
    } else if (difference.inDays < 365) {
      final months = (difference.inDays / 30).floor();
      return '$months bulan lalu';
    } else {
      final years = (difference.inDays / 365).floor();
      return '$years tahun lalu';
    }
  }

  int _getActiveStaff() {
    return _staffList.where((s) => s.isActive).length;
  }

  int _getAdminCount() {
    return _staffList.where((s) => s.role == 'Admin').length;
  }

  void _navigateToAddStaff() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddStaffPage()),
    );
  }

  void _showStaffDetail(Staff staff) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _StaffDetailBottomSheet(staff: staff),
    );
  }

  void _editStaff(Staff staff) {
    // TODO: Navigate to edit staff page
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Edit karyawan "${staff.name}" (Coming Soon)'),
        backgroundColor: Colors.blue,
      ),
    );
  }

  void _toggleStaff(Staff staff) {
    setState(() {
      staff.isActive = !staff.isActive;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Karyawan "${staff.name}" ${staff.isActive ? "diaktifkan" : "dinonaktifkan"}',
        ),
        backgroundColor: staff.isActive ? Colors.green : Colors.orange,
      ),
    );
  }

  void _deleteStaff(Staff staff) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Karyawan'),
        content: Text(
          'Apakah Anda yakin ingin menghapus karyawan "${staff.name}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _staffList.removeWhere((s) => s.id == staff.id);
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Karyawan "${staff.name}" dihapus'),
                  backgroundColor: Colors.red,
                ),
              );
            },
            child: const Text('Hapus', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}

class _StaffDetailBottomSheet extends StatelessWidget {
  final Staff staff;

  const _StaffDetailBottomSheet({required this.staff});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.5,
      maxChildSize: 0.9,
      expand: false,
      builder: (context, scrollController) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Handle bar
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.grey.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),

            // Header
            Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      staff.name
                          .split(' ')
                          .map((e) => e[0])
                          .take(2)
                          .join()
                          .toUpperCase(),
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        staff.name,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: staff.role == 'Admin'
                                  ? Colors.orange.withValues(alpha: 0.1)
                                  : Colors.blue.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              staff.role,
                              style: TextStyle(
                                fontSize: 12,
                                color: staff.role == 'Admin'
                                    ? Colors.orange
                                    : Colors.blue,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          if (!staff.isActive)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.orange.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                'Nonaktif',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.orange,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Content
            Expanded(
              child: SingleChildScrollView(
                controller: scrollController,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildInfoSection(),
                    const SizedBox(height: 20),
                    _buildPermissionSection(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.grey.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.info_outline, color: AppColors.primary, size: 20),
              const SizedBox(width: 8),
              const Text(
                'Informasi Personal',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildInfoRow(Icons.email_outlined, 'Email', staff.email),
          _buildInfoRow(Icons.phone_outlined, 'Handphone', staff.phone),
          _buildInfoRow(Icons.location_on_outlined, 'Alamat', staff.address),
          _buildInfoRow(
            Icons.calendar_today_outlined,
            'Bergabung',
            _formatFullDate(staff.joinDate),
          ),
        ],
      ),
    );
  }

  Widget _buildPermissionSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.grey.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.security, color: AppColors.primary, size: 20),
              const SizedBox(width: 8),
              const Text(
                'Hak Akses',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildPermissionRow('Lihat Pesanan', staff.permissions.canViewOrders),
          _buildPermissionRow(
            'Buat Pesanan',
            staff.permissions.canCreateOrders,
          ),
          _buildPermissionRow('Edit Pesanan', staff.permissions.canEditOrders),
          _buildPermissionRow(
            'Hapus Pesanan',
            staff.permissions.canDeleteOrders,
          ),
          _buildPermissionRow(
            'Kelola Karyawan',
            staff.permissions.canManageStaff,
          ),
          _buildPermissionRow(
            'Lihat Laporan',
            staff.permissions.canViewReports,
          ),
          _buildPermissionRow(
            'Kelola Pengaturan',
            staff.permissions.canManageSettings,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: AppColors.grey),
          const SizedBox(width: 12),
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: AppColors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPermissionRow(String permission, bool hasAccess) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(
            hasAccess ? Icons.check_circle : Icons.cancel,
            size: 16,
            color: hasAccess ? Colors.green : AppColors.grey,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              permission,
              style: TextStyle(
                fontSize: 12,
                color: hasAccess ? AppColors.textBlack : AppColors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatFullDate(DateTime date) {
    const months = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember',
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }
}

class Staff {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String role;
  final String address;
  bool isActive;
  final DateTime joinDate;
  final StaffPermissions permissions;

  Staff({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    required this.address,
    required this.isActive,
    required this.joinDate,
    required this.permissions,
  });
}

class StaffPermissions {
  final bool canViewOrders;
  final bool canCreateOrders;
  final bool canEditOrders;
  final bool canDeleteOrders;
  final bool canManageStaff;
  final bool canViewReports;
  final bool canManageSettings;

  StaffPermissions({
    required this.canViewOrders,
    required this.canCreateOrders,
    required this.canEditOrders,
    required this.canDeleteOrders,
    required this.canManageStaff,
    required this.canViewReports,
    required this.canManageSettings,
  });
}
