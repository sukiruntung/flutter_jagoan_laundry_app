import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_jagoan_laundry_app/core/constants/colors.dart';
import 'package:flutter_jagoan_laundry_app/core/components/custom_appbar.dart';
import 'package:flutter_jagoan_laundry_app/data/model/perfume_model.dart';
import 'package:flutter_jagoan_laundry_app/presentation/perfume/bloc/perfume_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/perfume/bloc/perfume_event.dart';
import 'package:flutter_jagoan_laundry_app/presentation/perfume/bloc/perfume_state.dart';
import 'package:flutter_jagoan_laundry_app/data/service/auth_service.dart';

class ParfumePage extends StatefulWidget {
  final String token;
  final int outletId;

  const ParfumePage({super.key, required this.token, required this.outletId});

  @override
  State<ParfumePage> createState() => _ParfumePageState();
}

class _ParfumePageState extends State<ParfumePage> {
  final TextEditingController _searchController = TextEditingController();
  final AuthService _authService = AuthService();

  @override
  void initState() {
    super.initState();
    _loadPerfumes();
  }

  Future<void> _loadPerfumes() async {
    if (mounted) {
      context.read<PerfumeBloc>().add(
        PerfumeFetch(token: widget.token, outletId: widget.outletId),
      );
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _authService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F7),
      appBar: const CustomAppBar(title: 'Daftar PerfumeModel'),
      body: BlocListener<PerfumeBloc, PerfumeState>(
        listener: (context, state) {
          if (state is PerfumeOperationSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.green,
              ),
            );
            _loadPerfumes(); // Reload data after operation
          } else if (state is PerfumeOperationFailed) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: Column(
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
                decoration: InputDecoration(
                  hintText: 'Cari perfume...',
                  hintStyle: TextStyle(color: AppColors.grey),
                  prefixIcon: Icon(Icons.search, color: AppColors.grey),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: Icon(Icons.clear, color: AppColors.grey),
                          onPressed: () {
                            _searchController.clear();
                            setState(() {});
                          },
                        )
                      : null,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                ),
                onChanged: (value) => setState(() {}),
              ),
            ),

            // Content
            Expanded(
              child: BlocBuilder<PerfumeBloc, PerfumeState>(
                builder: (context, state) {
                  if (state is PerfumeLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is PerfumeSuccess) {
                    final filteredPerfumes = _filterPerfumes(state.perfumes);
                    if (filteredPerfumes.isEmpty) {
                      return _buildEmptyState();
                    }
                    return _buildPerfumeModelList(filteredPerfumes);
                  } else if (state is PerfumeFailed) {
                    return _buildErrorState(state.message);
                  }
                  return _buildEmptyState();
                },
              ),
            ),
          ],
        ),
      ),

      // Add Button
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddPerfumeBottomSheet,
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        icon: const Icon(Icons.add),
        label: const Text(
          'Tambah PerfumeModel',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  List<PerfumeModel> _filterPerfumes(List<PerfumeModel> perfumes) {
    if (_searchController.text.isEmpty) return perfumes;
    return perfumes
        .where(
          (perfume) => perfume.name.toLowerCase().contains(
            _searchController.text.toLowerCase(),
          ),
        )
        .toList();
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
            'Tidak ada perfume ditemukan',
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

  Widget _buildPerfumeModelList(List<PerfumeModel> perfumes) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: perfumes.length,
      itemBuilder: (context, index) {
        return _buildPerfumeModelCard(perfumes[index]);
      },
    );
  }

  Widget _buildErrorState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 64, color: AppColors.grey),
          const SizedBox(height: 16),
          Text(
            'Gagal memuat data',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.textBlack,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            message,
            style: TextStyle(fontSize: 14, color: AppColors.grey),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _loadPerfumes,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.white,
            ),
            child: const Text('Coba Lagi'),
          ),
        ],
      ),
    );
  }

  Widget _buildPerfumeModelCard(PerfumeModel perfume) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: perfume.isActive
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
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
          ),
          child: Icon(Icons.sanitizer, color: AppColors.primary, size: 24),
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(
                perfume.name,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: perfume.isActive
                      ? AppColors.textBlack
                      : AppColors.grey,
                ),
              ),
            ),
            if (!perfume.isActive) ...[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.orange.withValues(alpha: 0.1),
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
        subtitle: perfume.note != null
            ? Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  perfume.note!,
                  style: TextStyle(fontSize: 12, color: AppColors.grey),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              )
            : null,
        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            if (value == 'edit') {
              _editPerfumeModel(perfume);
            } else if (value == 'toggle') {
              _togglePerfumeModel(perfume);
            } else if (value == 'delete') {
              _deletePerfumeModel(perfume);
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
                    perfume.isActive ? Icons.toggle_off : Icons.toggle_on,
                    size: 16,
                    color: perfume.isActive ? Colors.orange : Colors.green,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    perfume.isActive ? 'Nonaktifkan' : 'Aktifkan',
                    style: TextStyle(
                      color: perfume.isActive ? Colors.orange : Colors.green,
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
      ),
    );
  }

  void _showAddPerfumeBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _AddPerfumeBottomSheet(
        token: widget.token,
        outletId: widget.outletId,
      ),
    );
  }

  void _editPerfumeModel(PerfumeModel perfume) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _AddPerfumeBottomSheet(
        perfume: perfume,
        token: widget.token,
        outletId: widget.outletId,
      ),
    );
  }

  void _togglePerfumeModel(PerfumeModel perfume) {
    context.read<PerfumeBloc>().add(
      PerfumeUpdate(
        token: widget.token,
        outletId: widget.outletId,
        perfumeId: perfume.id,
        name: perfume.name,
        note: perfume.note,
        isActive: !perfume.isActive,
      ),
    );
  }

  void _deletePerfumeModel(PerfumeModel perfume) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus PerfumeModel'),
        content: Text(
          'Apakah Anda yakin ingin menghapus perfume "${perfume.name}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<PerfumeBloc>().add(
                PerfumeDelete(
                  token: widget.token,
                  outletId: widget.outletId,
                  perfumeId: perfume.id,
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

class _AddPerfumeBottomSheet extends StatefulWidget {
  final PerfumeModel? perfume;
  final String token;
  final int outletId;

  const _AddPerfumeBottomSheet({
    this.perfume,
    required this.token,
    required this.outletId,
  });

  @override
  State<_AddPerfumeBottomSheet> createState() => _AddPerfumeBottomSheetState();
}

class _AddPerfumeBottomSheetState extends State<_AddPerfumeBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _noteController = TextEditingController();

  bool _isActive = true;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.perfume != null) {
      _nameController.text = widget.perfume!.name;
      _noteController.text = widget.perfume!.note ?? '';
      _isActive = widget.perfume!.isActive;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.perfume != null;

    return BlocListener<PerfumeBloc, PerfumeState>(
      listener: (context, state) {
        if (state is PerfumeOperationLoading) {
          setState(() {
            _isLoading = true;
          });
        } else if (state is PerfumeOperationSuccess) {
          setState(() {
            _isLoading = false;
          });
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.green,
            ),
          );
          // Refresh perfume list
          context.read<PerfumeBloc>().add(
            PerfumeFetch(token: widget.token, outletId: widget.outletId),
          );
        } else if (state is PerfumeOperationFailed) {
          setState(() {
            _isLoading = false;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: Colors.red),
          );
        }
      },
      child: Container(
        height: MediaQuery.of(context).size.height * 0.9,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Form(
            key: _formKey,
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

                // Title
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.sanitizer,
                        color: AppColors.primary,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      isEdit ? 'Edit PerfumeModel' : 'Tambah PerfumeModel',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Form fields
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        // Name field
                        _buildTextField(
                          controller: _nameController,
                          label: 'Nama PerfumeModel',
                          hint: 'Contoh: Lavender',
                          icon: Icons.label,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Nama perfume tidak boleh kosong';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        // Note field
                        _buildTextField(
                          controller: _noteController,
                          label: 'Catatan (Opsional)',
                          hint: 'Jelaskan aroma atau karakteristik perfume',
                          icon: Icons.description,
                          maxLines: 3,
                        ),
                        const SizedBox(height: 16),

                        // Active switch
                        Container(
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: AppColors.grey.withValues(alpha: 0.3),
                            ),
                          ),
                          child: SwitchListTile(
                            title: const Text(
                              'Status Aktif',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            subtitle: Text(
                              _isActive
                                  ? 'PerfumeModel tersedia untuk digunakan'
                                  : 'PerfumeModel tidak tersedia',
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColors.grey,
                              ),
                            ),
                            secondary: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: _isActive
                                    ? Colors.green.withValues(alpha: 0.1)
                                    : AppColors.grey.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Icon(
                                _isActive ? Icons.check_circle : Icons.cancel,
                                color: _isActive
                                    ? Colors.green
                                    : AppColors.grey,
                                size: 16,
                              ),
                            ),
                            value: _isActive,
                            onChanged: (value) {
                              setState(() {
                                _isActive = value;
                              });
                            },
                            activeThumbColor: Colors.green,
                          ),
                        ),
                        const SizedBox(height: 100), // Space for button
                      ],
                    ),
                  ),
                ),

                // Action buttons
                Container(
                  padding: const EdgeInsets.only(top: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: AppColors.grey),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          child: Text(
                            'Batal',
                            style: TextStyle(
                              color: AppColors.grey,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        flex: 2,
                        child: ElevatedButton(
                          onPressed: _isLoading ? null : _savePerfumeModel,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: AppColors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          child: _isLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white,
                                    ),
                                  ),
                                )
                              : Text(
                                  isEdit ? 'Update' : 'Simpan',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                        ),
                      ),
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

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    String? Function(String?)? validator,
    int maxLines = 1,
    TextInputType? keyboardType,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.grey.withValues(alpha: 0.3)),
      ),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          prefixIcon: Icon(icon, color: AppColors.grey),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
        ),
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'floral':
        return Colors.pink;
      case 'fresh':
        return Colors.blue;
      case 'citrus':
        return Colors.orange;
      case 'sweet':
        return Colors.brown;
      default:
        return Colors.purple;
    }
  }

  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'floral':
        return Icons.local_florist;
      case 'fresh':
        return Icons.air;
      case 'citrus':
        return Icons.wb_sunny;
      case 'sweet':
        return Icons.cake;
      default:
        return Icons.sanitizer;
    }
  }

  Future<void> _savePerfumeModel() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    final name = _nameController.text.trim();
    final note = _noteController.text.trim().isEmpty
        ? null
        : _noteController.text.trim();

    if (widget.perfume != null) {
      context.read<PerfumeBloc>().add(
        PerfumeUpdate(
          token: widget.token,
          outletId: widget.outletId,
          perfumeId: widget.perfume!.id,
          name: name,
          note: note,
          isActive: _isActive,
        ),
      );
    } else {
      context.read<PerfumeBloc>().add(
        PerfumeCreate(
          token: widget.token,
          outletId: widget.outletId,
          name: name,
          note: note,
          isActive: _isActive,
        ),
      );
    }
  }
}
