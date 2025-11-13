import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_jagoan_laundry_app/core/constants/colors.dart';
import 'package:flutter_jagoan_laundry_app/core/components/custom_appbar.dart';
import 'package:flutter_jagoan_laundry_app/data/model/payment_method_model.dart';
import 'package:flutter_jagoan_laundry_app/data/model/add_payment_method_request_model.dart';
import 'package:flutter_jagoan_laundry_app/presentation/payment_method/bloc/payment_method_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/payment_method/bloc/payment_method_event.dart';
import 'package:flutter_jagoan_laundry_app/presentation/payment_method/bloc/payment_method_state.dart';
import 'package:flutter_jagoan_laundry_app/presentation/outlet/bloc/outlet_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/outlet/bloc/outlet_state.dart';
import 'package:flutter_jagoan_laundry_app/data/service/auth_service.dart';

class PaymentMethodPage extends StatefulWidget {
  const PaymentMethodPage({super.key});

  @override
  State<PaymentMethodPage> createState() => _PaymentMethodPageState();
}

class _PaymentMethodPageState extends State<PaymentMethodPage> {
  final TextEditingController _searchController = TextEditingController();
  final AuthService _authService = AuthService();

  @override
  void initState() {
    super.initState();
    _loadPaymentMethods();
  }

  Future<void> _loadPaymentMethods() async {
    final token = await _authService.getAuthToken();
    if (token != null && mounted) {
      final outletState = context.read<OutletBloc>().state;

      // Debug logging
      print('PaymentMethod - Loading payment methods...');
      print('PaymentMethod - Token available: ${token.isNotEmpty}');
      print('PaymentMethod - Outlet state type: ${outletState.runtimeType}');

      if (outletState is OutletListSuccess &&
          outletState.activeOutlet != null &&
          mounted) {
        print(
          'PaymentMethod - Active outlet ID: ${outletState.activeOutlet!.id}',
        );
        context.read<PaymentMethodBloc>().add(
          PaymentMethodFetch(
            token: token,
            outletId: outletState.activeOutlet!.id,
          ),
        );
      } else {
        print(
          'PaymentMethod - No active outlet found or outlet state is not success',
        );
        print('PaymentMethod - State: $outletState');
        // Try to load outlet data first
        _loadOutletDataAndRetry();
      }
    } else {
      print('PaymentMethod - No token available or widget not mounted');
    }
  }

  Future<void> _loadOutletDataAndRetry() async {
    // Add a small delay to ensure outlet bloc has had time to load
    await Future.delayed(const Duration(milliseconds: 500));
    if (mounted) {
      final outletState = context.read<OutletBloc>().state;
      if (outletState is OutletListSuccess &&
          outletState.activeOutlet != null) {
        _loadPaymentMethods();
      }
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
      appBar: const CustomAppBar(title: 'Metode Pembayaran'),
      body: MultiBlocListener(
        listeners: [
          BlocListener<PaymentMethodBloc, PaymentMethodState>(
            listener: (context, state) {
              if (state is PaymentMethodOperationSuccess) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    backgroundColor: Colors.green,
                  ),
                );
                _loadPaymentMethods(); // Reload data after operation
              } else if (state is PaymentMethodOperationFailed) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
          ),
          BlocListener<OutletBloc, OutletState>(
            listener: (context, state) {
              print(
                'PaymentMethod - Outlet state changed: ${state.runtimeType}',
              );
              if (state is OutletListSuccess && state.activeOutlet != null) {
                print(
                  'PaymentMethod - Active outlet detected, loading payment methods',
                );
                _loadPaymentMethods();
              }
            },
          ),
        ],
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
                  hintText: 'Cari metode pembayaran...',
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
              child: BlocBuilder<OutletBloc, OutletState>(
                builder: (context, outletState) {
                  // Check if outlet is available first
                  if (outletState is! OutletListSuccess ||
                      outletState.activeOutlet == null) {
                    return _buildNoOutletState();
                  }

                  return BlocBuilder<PaymentMethodBloc, PaymentMethodState>(
                    builder: (context, paymentState) {
                      if (paymentState is PaymentMethodLoading) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (paymentState is PaymentMethodSuccess) {
                        final filteredPaymentMethods = _filterPaymentMethods(
                          paymentState.paymentMethods,
                        );
                        if (filteredPaymentMethods.isEmpty) {
                          return _buildEmptyState();
                        }
                        return _buildPaymentMethodList(filteredPaymentMethods);
                      } else if (paymentState is PaymentMethodFailed) {
                        return _buildErrorState(paymentState.message);
                      }
                      return _buildEmptyState();
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),

      // Add Button
      floatingActionButton: BlocBuilder<OutletBloc, OutletState>(
        builder: (context, outletState) {
          // Only show FAB if outlet is available
          if (outletState is OutletListSuccess &&
              outletState.activeOutlet != null) {
            return FloatingActionButton.extended(
              onPressed: _showAddPaymentMethodBottomSheet,
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.white,
              icon: const Icon(Icons.add),
              label: const Text(
                'Tambah Metode',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  List<PaymentMethodModel> _filterPaymentMethods(
    List<PaymentMethodModel> paymentMethods,
  ) {
    if (_searchController.text.isEmpty) return paymentMethods;
    return paymentMethods
        .where(
          (paymentMethod) => paymentMethod.name.toLowerCase().contains(
            _searchController.text.toLowerCase(),
          ),
        )
        .toList();
  }

  Widget _buildNoOutletState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.store, size: 64, color: AppColors.grey),
          const SizedBox(height: 16),
          Text(
            'Outlet tidak tersedia',
            style: TextStyle(
              fontSize: 18,
              color: AppColors.textBlack,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Silakan pilih outlet terlebih dahulu untuk mengelola metode pembayaran',
            style: TextStyle(fontSize: 14, color: AppColors.grey),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              Navigator.of(
                context,
              ).pushNamedAndRemoveUntil('/home', (route) => false);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.white,
            ),
            child: const Text('Kembali ke Home'),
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
          Icon(Icons.payment, size: 64, color: AppColors.grey),
          const SizedBox(height: 16),
          Text(
            'Tidak ada metode pembayaran ditemukan',
            style: TextStyle(
              fontSize: 16,
              color: AppColors.grey,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Coba ubah kata kunci pencarian atau tambah metode pembayaran baru',
            style: TextStyle(fontSize: 14, color: AppColors.grey),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethodList(List<PaymentMethodModel> paymentMethods) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: paymentMethods.length,
      itemBuilder: (context, index) {
        return _buildPaymentMethodCard(paymentMethods[index]);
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
            onPressed: _loadPaymentMethods,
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

  Widget _buildPaymentMethodCard(PaymentMethodModel paymentMethod) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: paymentMethod.isActive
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
          child: Icon(Icons.payment, color: AppColors.primary, size: 24),
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(
                paymentMethod.name,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: paymentMethod.isActive
                      ? AppColors.textBlack
                      : AppColors.grey,
                ),
              ),
            ),
            if (!paymentMethod.isActive) ...[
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
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: _getCategoryColor(
                      paymentMethod.category,
                    ).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    _getCategoryName(paymentMethod.category),
                    style: TextStyle(
                      fontSize: 10,
                      color: _getCategoryColor(paymentMethod.category),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                if (paymentMethod.ownerName != null &&
                    paymentMethod.ownerName!.isNotEmpty) ...[
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      paymentMethod.ownerName!,
                      style: TextStyle(
                        fontSize: 10,
                        color: AppColors.grey,
                        fontStyle: FontStyle.italic,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ],
            ),
            if (paymentMethod.tags != null &&
                paymentMethod.tags!.isNotEmpty) ...[
              const SizedBox(height: 6),
              Wrap(
                spacing: 4,
                runSpacing: 4,
                children: paymentMethod.tags!.map((tag) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 1,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.blue.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: Colors.blue.withValues(alpha: 0.3),
                        width: 0.5,
                      ),
                    ),
                    child: Text(
                      tag,
                      style: const TextStyle(
                        fontSize: 9,
                        color: Colors.blue,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ],
        ),
        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            if (value == 'edit') {
              _editPaymentMethod(paymentMethod);
            } else if (value == 'toggle') {
              _togglePaymentMethod(paymentMethod);
            } else if (value == 'delete') {
              _deletePaymentMethod(paymentMethod);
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
                    paymentMethod.isActive ? Icons.toggle_off : Icons.toggle_on,
                    size: 16,
                    color: paymentMethod.isActive
                        ? Colors.orange
                        : Colors.green,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    paymentMethod.isActive ? 'Nonaktifkan' : 'Aktifkan',
                    style: TextStyle(
                      color: paymentMethod.isActive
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
      ),
    );
  }

  void _showAddPaymentMethodBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => const _AddPaymentMethodBottomSheet(),
    );
  }

  void _editPaymentMethod(PaymentMethodModel paymentMethod) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) =>
          _AddPaymentMethodBottomSheet(paymentMethod: paymentMethod),
    );
  }

  Future<void> _togglePaymentMethod(PaymentMethodModel paymentMethod) async {
    final outletBloc = context.read<OutletBloc>();
    final paymentMethodBloc = context.read<PaymentMethodBloc>();
    final token = await _authService.getAuthToken();
    if (token != null && mounted) {
      final outletState = outletBloc.state;
      if (outletState is OutletListSuccess &&
          outletState.activeOutlet != null &&
          mounted) {
        paymentMethodBloc.add(
          PaymentMethodUpdate(
            token: token,
            outletId: outletState.activeOutlet!.id,
            paymentMethodId: paymentMethod.id,
            request: AddPaymentMethodRequestModel(
              name: paymentMethod.name,
              category: paymentMethod.category,
              isActive: !paymentMethod.isActive,
            ),
          ),
        );
      }
    }
  }

  String _getCategoryName(String category) {
    switch (category) {
      case 'cash':
        return 'Tunai';
      case 'transfer':
        return 'Transfer';
      case 'e_wallet':
        return 'E-Wallet';
      default:
        return category;
    }
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'cash':
        return Colors.green;
      case 'transfer':
        return Colors.blue;
      case 'e_wallet':
        return Colors.purple;
      default:
        return AppColors.grey;
    }
  }

  void _deletePaymentMethod(PaymentMethodModel paymentMethod) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Metode Pembayaran'),
        content: Text(
          'Apakah Anda yakin ingin menghapus metode pembayaran "${paymentMethod.name}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () async {
              final navigator = Navigator.of(context);
              final outletBloc = context.read<OutletBloc>();
              final paymentMethodBloc = context.read<PaymentMethodBloc>();
              navigator.pop();
              final token = await _authService.getAuthToken();
              if (token != null && mounted) {
                final outletState = outletBloc.state;
                if (outletState is OutletListSuccess &&
                    outletState.activeOutlet != null &&
                    mounted) {
                  paymentMethodBloc.add(
                    PaymentMethodDelete(
                      token: token,
                      outletId: outletState.activeOutlet!.id,
                      paymentMethodId: paymentMethod.id,
                    ),
                  );
                }
              }
            },
            child: const Text('Hapus', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}

class _AddPaymentMethodBottomSheet extends StatefulWidget {
  final PaymentMethodModel? paymentMethod;

  const _AddPaymentMethodBottomSheet({this.paymentMethod});

  @override
  State<_AddPaymentMethodBottomSheet> createState() =>
      _AddPaymentMethodBottomSheetState();
}

class _AddPaymentMethodBottomSheetState
    extends State<_AddPaymentMethodBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final AuthService _authService = AuthService();

  String _selectedCategory = 'cash';
  bool _isActive = true;
  bool _isLoading = false;

  final List<Map<String, dynamic>> _categories = [
    {
      'value': 'cash',
      'label': 'Tunai',
      'icon': Icons.money,
      'color': Colors.green,
    },
    {
      'value': 'transfer',
      'label': 'Transfer',
      'icon': Icons.account_balance,
      'color': Colors.blue,
    },
    {
      'value': 'e_wallet',
      'label': 'E-Wallet',
      'icon': Icons.wallet,
      'color': Colors.purple,
    },
  ];

  @override
  void initState() {
    super.initState();
    if (widget.paymentMethod != null) {
      _nameController.text = widget.paymentMethod!.name;
      _selectedCategory = widget.paymentMethod!.category;
      _isActive = widget.paymentMethod!.isActive;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _authService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.paymentMethod != null;

    return BlocListener<PaymentMethodBloc, PaymentMethodState>(
      listener: (context, state) {
        if (state is PaymentMethodOperationLoading) {
          setState(() {
            _isLoading = true;
          });
        } else if (state is PaymentMethodOperationSuccess) {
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
        } else if (state is PaymentMethodOperationFailed) {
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
                        Icons.payment,
                        color: AppColors.primary,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      isEdit
                          ? 'Edit Metode Pembayaran'
                          : 'Tambah Metode Pembayaran',
                      style: const TextStyle(
                        fontSize: 16,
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
                          label: 'Nama Metode Pembayaran',
                          hint: 'Contoh: Cash, Credit Card, E-Wallet',
                          icon: Icons.payment,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Nama metode pembayaran tidak boleh kosong';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        // Category field
                        _buildCategorySelector(),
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
                                  ? 'Metode pembayaran tersedia untuk digunakan'
                                  : 'Metode pembayaran tidak tersedia',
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
                          onPressed: _isLoading ? null : _savePaymentMethod,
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

  Widget _buildCategorySelector() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.grey.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              children: [
                Icon(Icons.category, color: AppColors.grey),
                const SizedBox(width: 12),
                Text(
                  'Kategori Pembayaran',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textBlack,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Column(
              children: _categories.map((category) {
                final isSelected = _selectedCategory == category['value'];
                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        _selectedCategory = category['value'];
                      });
                    },
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? category['color'].withValues(alpha: 0.1)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: isSelected
                              ? category['color']
                              : AppColors.grey.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            category['icon'],
                            color: isSelected
                                ? category['color']
                                : AppColors.grey,
                            size: 20,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              category['label'],
                              style: TextStyle(
                                color: isSelected
                                    ? category['color']
                                    : AppColors.textBlack,
                                fontWeight: isSelected
                                    ? FontWeight.w600
                                    : FontWeight.normal,
                              ),
                            ),
                          ),
                          if (isSelected)
                            Icon(
                              Icons.check_circle,
                              color: category['color'],
                              size: 16,
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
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

  Future<void> _savePaymentMethod() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    final name = _nameController.text.trim();

    final request = AddPaymentMethodRequestModel(
      name: name,
      category: _selectedCategory,
      isActive: _isActive,
    );

    final token = await _authService.getAuthToken();
    if (token != null && mounted) {
      final outletState = context.read<OutletBloc>().state;
      if (outletState is OutletListSuccess &&
          outletState.activeOutlet != null &&
          mounted) {
        if (widget.paymentMethod != null) {
          context.read<PaymentMethodBloc>().add(
            PaymentMethodUpdate(
              token: token,
              outletId: outletState.activeOutlet!.id,
              paymentMethodId: widget.paymentMethod!.id,
              request: request,
            ),
          );
        } else {
          context.read<PaymentMethodBloc>().add(
            PaymentMethodCreate(
              token: token,
              outletId: outletState.activeOutlet!.id,
              request: request,
            ),
          );
        }
      }
    }
  }
}
