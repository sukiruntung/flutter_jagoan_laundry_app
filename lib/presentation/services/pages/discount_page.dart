import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_jagoan_laundry_app/core/constants/colors.dart';
import 'package:flutter_jagoan_laundry_app/core/components/custom_appbar.dart';
import 'package:flutter_jagoan_laundry_app/data/model/discount_model.dart';
import 'package:flutter_jagoan_laundry_app/presentation/discount/bloc/discount_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/discount/bloc/discount_event.dart';
import 'package:flutter_jagoan_laundry_app/presentation/discount/bloc/discount_state.dart';
import 'package:flutter_jagoan_laundry_app/presentation/outlet/bloc/outlet_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/outlet/bloc/outlet_state.dart';
import 'package:flutter_jagoan_laundry_app/data/service/auth_service.dart';

class DiscountPage extends StatefulWidget {
  final String token;
  final int outletId;

  const DiscountPage({super.key, required this.token, required this.outletId});

  @override
  State<DiscountPage> createState() => _DiscountPageState();
}

class _DiscountPageState extends State<DiscountPage> {
  final TextEditingController _searchController = TextEditingController();
  final AuthService _authService = AuthService();

  @override
  void initState() {
    super.initState();
    _loadDiscounts();
  }

  Future<void> _loadDiscounts() async {
    final token = await _authService.getAuthToken();
    if (token != null && mounted) {
      final outletState = context.read<OutletBloc>().state;
      if (outletState is OutletListSuccess &&
          outletState.activeOutlet != null &&
          mounted) {
        context.read<DiscountBloc>().add(
          DiscountFetch(token: token, outletId: outletState.activeOutlet!.id),
        );
      }
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _authService.dispose();
    super.dispose();
  }

  List<DiscountModel> _filterDiscounts(List<DiscountModel> discounts) {
    if (_searchController.text.isEmpty) return discounts;
    return discounts
        .where(
          (discount) => discount.name.toLowerCase().contains(
            _searchController.text.toLowerCase(),
          ),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F7),
      appBar: const CustomAppBar(title: 'Daftar Diskon'),
      body: BlocListener<DiscountBloc, DiscountState>(
        listener: (context, state) {
          if (state is DiscountOperationSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.green,
              ),
            );
            _loadDiscounts(); // Reload data after operation
          } else if (state is DiscountOperationFailed) {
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
                  hintText: 'Cari diskon...',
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
              child: BlocBuilder<DiscountBloc, DiscountState>(
                builder: (context, state) {
                  if (state is DiscountLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is DiscountSuccess) {
                    final filteredDiscounts = _filterDiscounts(state.discounts);
                    if (filteredDiscounts.isEmpty) {
                      return _buildEmptyState();
                    }
                    return _buildDiscountList(filteredDiscounts);
                  } else if (state is DiscountFailed) {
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
        onPressed: _showAddDiscountBottomSheet,
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        icon: const Icon(Icons.add),
        label: const Text(
          'Tambah Diskon',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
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
            onPressed: _loadDiscounts,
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

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off, size: 64, color: AppColors.grey),
          const SizedBox(height: 16),
          Text(
            'Tidak ada diskon ditemukan',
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

  Widget _buildDiscountList(List<DiscountModel> discounts) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: discounts.length,
      itemBuilder: (context, index) {
        return _buildDiscountCard(discounts[index]);
      },
    );
  }

  Widget _buildDiscountCard(DiscountModel discount) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: discount.isActive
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
          child: Icon(
            discount.type == 'percent' ? Icons.percent : Icons.attach_money,
            color: AppColors.primary,
            size: 24,
          ),
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(
                discount.name,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: discount.isActive
                      ? AppColors.textBlack
                      : AppColors.grey,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: discount.type == 'percent'
                    ? Colors.blue.withValues(alpha: 0.1)
                    : Colors.green.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                discount.type == 'percent' ? 'Persen' : 'Nominal',
                style: TextStyle(
                  fontSize: 10,
                  color: discount.type == 'percent'
                      ? Colors.blue
                      : Colors.green,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(width: 8),
            if (!discount.isActive) ...[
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
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Row(
              children: [
                Text(
                  'Nilai: ',
                  style: TextStyle(fontSize: 12, color: AppColors.grey),
                ),
                Text(
                  discount.type == 'percent'
                      ? '${discount.value}%'
                      : 'Rp ${_formatPrice(double.parse(discount.value))}',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            if (discount.note != null) ...[
              const SizedBox(height: 4),
              Text(
                discount.note!,
                style: TextStyle(fontSize: 11, color: AppColors.grey),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ),
        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            if (value == 'edit') {
              _editDiscount(discount);
            } else if (value == 'toggle') {
              _toggleDiscount(discount);
            } else if (value == 'delete') {
              _deleteDiscount(discount);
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
                    discount.isActive ? Icons.toggle_off : Icons.toggle_on,
                    size: 16,
                    color: discount.isActive ? Colors.orange : Colors.green,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    discount.isActive ? 'Nonaktifkan' : 'Aktifkan',
                    style: TextStyle(
                      color: discount.isActive ? Colors.orange : Colors.green,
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

  String _formatPrice(double price) {
    return price
        .toStringAsFixed(0)
        .replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]}.',
        );
  }

  void _showAddDiscountBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _AddDiscountBottomSheet(
        token: widget.token,
        outletId: widget.outletId,
      ),
    );
  }

  void _editDiscount(DiscountModel discount) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _AddDiscountBottomSheet(
        discount: discount,
        token: widget.token,
        outletId: widget.outletId,
      ),
    );
  }

  void _toggleDiscount(DiscountModel discount) {
    // Toggle discount status using bloc
    // Implementation depends on your API - you might need an update method
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Diskon "${discount.name}" ${discount.isActive ? "diaktifkan" : "dinonaktifkan"}',
        ),
        backgroundColor: discount.isActive ? Colors.green : Colors.orange,
      ),
    );
  }

  void _deleteDiscount(DiscountModel discount) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Diskon'),
        content: Text(
          'Apakah Anda yakin ingin menghapus diskon "${discount.name}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<DiscountBloc>().add(
                DiscountDelete(
                  token: widget.token,
                  outletId: widget.outletId,
                  discountId: discount.id,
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

class _AddDiscountBottomSheet extends StatefulWidget {
  final DiscountModel? discount;

  final String token;
  final int outletId;

  const _AddDiscountBottomSheet({
    this.discount,
    required this.token,
    required this.outletId,
  });

  @override
  State<_AddDiscountBottomSheet> createState() =>
      _AddDiscountBottomSheetState();
}

class _AddDiscountBottomSheetState extends State<_AddDiscountBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _valueController = TextEditingController();
  final _noteController = TextEditingController();

  String _selectedType = 'percent';
  bool _isActive = true;
  bool _isLoading = false;

  final List<String> _types = ['percent', 'nominal'];

  @override
  void initState() {
    super.initState();
    if (widget.discount != null) {
      _nameController.text = widget.discount!.name;
      _valueController.text = widget.discount!.value;
      _noteController.text = widget.discount!.note ?? '';
      _selectedType = widget.discount!.type;
      _isActive = widget.discount!.isActive;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _valueController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.discount != null;

    return BlocListener<DiscountBloc, DiscountState>(
      listener: (context, state) {
        if (state is DiscountOperationLoading) {
          setState(() {
            _isLoading = true;
          });
        } else if (state is DiscountOperationSuccess) {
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
          // Refresh discount list
          context.read<DiscountBloc>().add(
            DiscountFetch(token: widget.token, outletId: widget.outletId),
          );
        } else if (state is DiscountOperationFailed) {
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
                        Icons.local_offer,
                        color: AppColors.primary,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      isEdit ? 'Edit Diskon' : 'Tambah Diskon',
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
                          label: 'Nama Diskon',
                          hint: 'Contoh: Diskon Member',
                          icon: Icons.label,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Nama diskon tidak boleh kosong';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        // Type dropdown
                        Container(
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: AppColors.grey.withValues(alpha: 0.3),
                            ),
                          ),
                          child: DropdownButtonFormField<String>(
                            initialValue: _selectedType,
                            decoration: InputDecoration(
                              labelText: 'Tipe Diskon',
                              prefixIcon: Icon(
                                _selectedType == 'percent'
                                    ? Icons.percent
                                    : Icons.attach_money,
                                color: AppColors.grey,
                              ),
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 16,
                              ),
                            ),
                            items: _types.map((type) {
                              return DropdownMenuItem<String>(
                                value: type,
                                child: Row(
                                  children: [
                                    Icon(
                                      type == 'percent'
                                          ? Icons.percent
                                          : Icons.attach_money,
                                      color: type == 'percent'
                                          ? Colors.blue
                                          : Colors.green,
                                      size: 16,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      type == 'percent'
                                          ? 'Persen (%)'
                                          : 'Nominal (Rp)',
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                            onChanged: (String? newValue) {
                              if (newValue != null) {
                                setState(() {
                                  _selectedType = newValue;
                                });
                              }
                            },
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Value field
                        _buildTextField(
                          controller: _valueController,
                          label: _selectedType == 'percent'
                              ? 'Nilai Persen'
                              : 'Nilai Nominal',
                          hint: _selectedType == 'percent'
                              ? '10.00'
                              : '15000.00',
                          icon: _selectedType == 'percent'
                              ? Icons.percent
                              : Icons.attach_money,
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Nilai diskon tidak boleh kosong';
                            }
                            if (double.tryParse(value) == null) {
                              return 'Nilai harus berupa angka';
                            }
                            if (_selectedType == 'percent') {
                              final percent = double.parse(value);
                              if (percent < 0 || percent > 100) {
                                return 'Persen harus antara 0-100';
                              }
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        // Note field
                        _buildTextField(
                          controller: _noteController,
                          label: 'Catatan (Opsional)',
                          hint: 'Jelaskan syarat dan ketentuan diskon',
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
                                  ? 'Diskon tersedia untuk digunakan'
                                  : 'Diskon tidak tersedia',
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
                            activeThumbColor: AppColors.primary,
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
                          onPressed: _isLoading ? null : _saveDiscount,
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

  Future<void> _saveDiscount() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    final name = _nameController.text.trim();
    final value = _valueController.text.trim();
    final note = _noteController.text.trim().isEmpty
        ? null
        : _noteController.text.trim();

    if (widget.discount != null) {
      context.read<DiscountBloc>().add(
        DiscountUpdate(
          token: widget.token,
          outletId: widget.outletId,
          discountId: widget.discount!.id,
          name: name,
          type: _selectedType,
          value: value,
          note: note,
          isActive: _isActive,
        ),
      );
    } else {
      context.read<DiscountBloc>().add(
        DiscountCreate(
          token: widget.token,
          outletId: widget.outletId,
          name: name,
          type: _selectedType,
          value: value,
          note: note,
          isActive: _isActive,
        ),
      );
    }
  }
}
