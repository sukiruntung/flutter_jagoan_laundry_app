import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_jagoan_laundry_app/core/components/buttons.dart';
import 'package:flutter_jagoan_laundry_app/core/components/custom_appbar.dart';
import 'package:flutter_jagoan_laundry_app/core/constants/colors.dart';
import 'package:flutter_jagoan_laundry_app/core/extensions/build_context_ext.dart';
import 'package:flutter_jagoan_laundry_app/data/model/customer_model.dart';
import 'package:flutter_jagoan_laundry_app/presentation/customer/bloc/customer_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/customer/bloc/customer_event.dart';
import 'package:flutter_jagoan_laundry_app/presentation/customer/bloc/customer_state.dart';
import 'package:flutter_jagoan_laundry_app/presentation/home/pages/service_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/outlet/bloc/outlet_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/outlet/bloc/outlet_state.dart';

class SearchMemberPage extends StatefulWidget {
  const SearchMemberPage({super.key});

  @override
  State<SearchMemberPage> createState() => _SearchMemberPageState();
}

class _SearchMemberPageState extends State<SearchMemberPage> {
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;
  int? _activeOutletId;
  bool _isActiveFilter = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final outletBloc = context.read<OutletBloc>();
      final activeOutletId = _extractActiveOutletId(outletBloc.state);
      if (activeOutletId != null) {
        setState(() {
          _activeOutletId = activeOutletId;
        });
        _fetchCustomers();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white.withValues(alpha: 0.9),
      appBar: const CustomAppBar(title: 'Pelanggan'),
      bottomNavigationBar: Container(
        color: AppColors.white,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SizedBox(
            width: context.deviceWidth,
            height: 48,
            child: Button.filled(
              label: 'Tambah Pelanggan',
              onPressed: () => _showAddCustomerBottomSheet(context),
              disabled: _activeOutletId == null,
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: MultiBlocListener(
          listeners: [
            BlocListener<OutletBloc, OutletState>(
              listener: (context, state) {
                final outletId = _extractActiveOutletId(state);
                if (outletId != null && outletId != _activeOutletId) {
                  setState(() {
                    _activeOutletId = outletId;
                  });
                  _fetchCustomers();
                }
              },
            ),
            BlocListener<CustomerBloc, CustomerState>(
              listener: (context, state) {
                if (state.message != null && state.message!.isNotEmpty) {
                  _showSnackBar(context, state.message!, AppColors.primary);
                }
                if (state.error != null && state.error!.isNotEmpty) {
                  _showSnackBar(context, state.error!, Colors.red);
                }
              },
            ),
          ],
          child: BlocBuilder<CustomerBloc, CustomerState>(
            builder: (context, state) {
              final hasCustomers = state.customers.isNotEmpty;
              return Stack(
                children: [
                  Column(
                    children: [
                      if (state.isLoading && hasCustomers)
                        const LinearProgressIndicator(minHeight: 2),
                      _buildSearchBar(),
                      Expanded(
                        child: Container(
                          color: AppColors.white.withValues(alpha: 0.75),
                          child: _buildCustomerSection(state),
                        ),
                      ),
                    ],
                  ),
                  if ((state.isLoading && !hasCustomers) || state.isSubmitting)
                    const _LoadingOverlay(),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      color: AppColors.white.withValues(alpha: 0.75),
      padding: const EdgeInsets.all(16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300, width: 1),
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
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Icon(Icons.search, color: AppColors.primary, size: 20),
            ),
            Expanded(
              child: TextField(
                controller: _searchController,
                style: const TextStyle(
                  color: AppColors.textBlack,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
                decoration: const InputDecoration(
                  hintText: 'Cari Pelanggan',
                  hintStyle: TextStyle(
                    color: AppColors.grey,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                  border: InputBorder.none,
                ),
                onChanged: _onSearchChanged,
              ),
            ),
            IconButton(
              onPressed: () {
                setState(() {
                  _isActiveFilter = !_isActiveFilter;
                });
                _fetchCustomers(showLoading: true);
              },
              icon: Icon(
                _isActiveFilter ? Icons.toggle_on : Icons.toggle_off,
                color: _isActiveFilter ? AppColors.primary : AppColors.grey,
                size: 32,
              ),
              tooltip: _isActiveFilter
                  ? 'Menampilkan pelanggan aktif'
                  : 'Menampilkan semua pelanggan',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomerSection(CustomerState state) {
    if (_activeOutletId == null) {
      return _buildNoOutletSelected();
    }

    if (state.customers.isEmpty && !state.isLoading) {
      return _buildEmptyState();
    }

    return RefreshIndicator(
      onRefresh: () async {
        _fetchCustomers(showLoading: false);
      },
      color: AppColors.primary,
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        itemCount: state.customers.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final customer = state.customers[index];
          return _CustomerCard(customer: customer);
        },
      ),
    );
  }

  Widget _buildNoOutletSelected() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.store_outlined, size: 48, color: AppColors.grey),
            SizedBox(height: 12),
            Text(
              'Pilih outlet terlebih dahulu',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textBlack,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8),
            Text(
              'Data pelanggan akan muncul setelah Anda memilih outlet aktif.',
              style: TextStyle(fontSize: 14, color: AppColors.grey),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return RefreshIndicator(
      onRefresh: () async {
        _fetchCustomers(showLoading: false);
      },
      color: AppColors.primary,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
        children: const [
          Icon(Icons.people_outline, size: 56, color: AppColors.grey),
          SizedBox(height: 16),
          Text(
            'Belum ada pelanggan',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.textBlack,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 8),
          Text(
            'Tambahkan pelanggan baru atau lakukan pencarian untuk menemukan data pelanggan yang tersimpan.',
            style: TextStyle(fontSize: 14, color: AppColors.grey),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      _fetchCustomers(showLoading: false);
    });
  }

  void _fetchCustomers({bool showLoading = true}) {
    final outletId = _activeOutletId;
    if (outletId == null) return;

    final rawSearch = _searchController.text.trim();
    context.read<CustomerBloc>().add(
      CustomerEvent.fetch(
        outletId: outletId,
        search: rawSearch.isEmpty ? null : rawSearch,
        perPage: rawSearch.isEmpty ? 15 : 10,
        isActive: _isActiveFilter ? true : null,
        showLoading: showLoading,
        reset: true,
      ),
    );
  }

  Future<void> _showAddCustomerBottomSheet(BuildContext context) async {
    if (_activeOutletId == null) {
      _showSnackBar(context, 'Pilih outlet terlebih dahulu', Colors.red);
      return;
    }

    final nameController = TextEditingController();
    final phoneController = TextEditingController();
    final emailController = TextEditingController();
    final addressController = TextEditingController();
    bool isActive = true;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (modalContext) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
            final screenHeight = MediaQuery.of(context).size.height;

            return Container(
              height: screenHeight * 0.9,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.only(
                  left: 20,
                  right: 20,
                  top: 20,
                  bottom: keyboardHeight + 20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Tambah Pelanggan',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textBlack,
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.close),
                          color: AppColors.grey,
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Nama Lengkap',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textBlack,
                              ),
                            ),
                            const SizedBox(height: 8),
                            TextField(
                              controller: nameController,
                              textInputAction: TextInputAction.next,
                              decoration: _inputDecoration(
                                'Masukkan nama lengkap',
                              ),
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'Nomor Telepon',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textBlack,
                              ),
                            ),
                            const SizedBox(height: 8),
                            TextField(
                              controller: phoneController,
                              keyboardType: TextInputType.phone,
                              textInputAction: TextInputAction.next,
                              decoration: _inputDecoration(
                                'Contoh: 08123456789',
                              ),
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'Email (Opsional)',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textBlack,
                              ),
                            ),
                            const SizedBox(height: 8),
                            TextField(
                              controller: emailController,
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              decoration: _inputDecoration(
                                'Masukkan email pelanggan',
                              ),
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'Alamat (Opsional)',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textBlack,
                              ),
                            ),
                            const SizedBox(height: 8),
                            TextField(
                              controller: addressController,
                              maxLines: 3,
                              decoration: _inputDecoration(
                                'Masukkan alamat lengkap',
                              ),
                            ),
                            const SizedBox(height: 16),
                            SwitchListTile.adaptive(
                              contentPadding: EdgeInsets.zero,
                              title: const Text(
                                'Aktifkan Pelanggan',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.textBlack,
                                ),
                              ),
                              value: isActive,
                              onChanged: (value) {
                                setModalState(() {
                                  isActive = value;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: Button.filled(
                        label: 'Simpan',
                        onPressed: () {
                          final name = nameController.text.trim();
                          final phone = phoneController.text.trim();
                          final email = emailController.text.trim();
                          final address = addressController.text.trim();

                          if (name.isEmpty || phone.isEmpty) {
                            _showSnackBar(
                              context,
                              'Nama dan nomor telepon wajib diisi',
                              Colors.red,
                            );
                            return;
                          }

                          final outletId = _activeOutletId;
                          if (outletId == null) {
                            _showSnackBar(
                              context,
                              'Pilih outlet terlebih dahulu',
                              Colors.red,
                            );
                            return;
                          }

                          BlocProvider.of<CustomerBloc>(context).add(
                            CustomerEvent.add(
                              outletId: outletId,
                              name: name,
                              phone: phone,
                              email: email.isEmpty ? null : email,
                              address: address.isEmpty ? null : address,
                              isActive: isActive,
                            ),
                          );

                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    ).then((_) {
      nameController.dispose();
      phoneController.dispose();
      emailController.dispose();
      addressController.dispose();
    });
  }

  int? _extractActiveOutletId(OutletState state) {
    return state.maybeWhen(
      listSuccess: (_, activeOutlet, __, ___) => activeOutlet?.id,
      orElse: () => null,
    );
  }

  void _showSnackBar(BuildContext context, String message, Color background) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), backgroundColor: background),
      );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.primary),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
    );
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }
}

class _CustomerCard extends StatelessWidget {
  const _CustomerCard({required this.customer});

  final Customer customer;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.push(ServicePage());
      },
      child: Container(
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
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: AppColors.primary.withValues(alpha: 0.1),
              child: const Icon(Icons.person, color: AppColors.primary),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    customer.name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textBlack,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.phone, size: 16, color: AppColors.grey),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          customer.phone,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.grey,
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (customer.email.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.email_outlined,
                          size: 16,
                          color: AppColors.grey,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            customer.email,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.grey,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                  if (customer.address.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          size: 16,
                          color: AppColors.grey,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            customer.address,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.grey,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: ((customer.isActive ?? true) ? Colors.green : Colors.red)
                    .withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                (customer.isActive ?? true) ? 'Aktif' : 'Nonaktif',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: (customer.isActive ?? true)
                      ? Colors.green
                      : Colors.red,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LoadingOverlay extends StatelessWidget {
  const _LoadingOverlay();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black.withValues(alpha: 0.05),
      alignment: Alignment.center,
      child: const CircularProgressIndicator(color: AppColors.primary),
    );
  }
}
