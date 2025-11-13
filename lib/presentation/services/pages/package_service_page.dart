import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_jagoan_laundry_app/core/constants/colors.dart';
import 'package:flutter_jagoan_laundry_app/core/components/custom_appbar.dart';
import 'package:flutter_jagoan_laundry_app/presentation/services/pages/add_package_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/services/bloc/service_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/services/bloc/service_event.dart';
import 'package:flutter_jagoan_laundry_app/presentation/services/bloc/service_state.dart';
import 'package:flutter_jagoan_laundry_app/presentation/outlet/bloc/outlet_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/outlet/bloc/outlet_state.dart';
import 'package:flutter_jagoan_laundry_app/data/model/service_model.dart';
import 'package:flutter_jagoan_laundry_app/data/service/auth_service.dart';

class PackageServicePage extends StatefulWidget {
  const PackageServicePage({super.key});

  @override
  State<PackageServicePage> createState() => _PackageServicePageState();
}

class _PackageServicePageState extends State<PackageServicePage> {
  final TextEditingController _searchController = TextEditingController();
  final AuthService _authService = AuthService();

  @override
  void initState() {
    super.initState();
    _loadServices();
  }

  Future<void> _loadServices() async {
    final token = await _authService.getAuthToken();
    if (token != null && mounted) {
      final outletState = context.read<OutletBloc>().state;
      if (outletState is OutletListSuccess && outletState.activeOutlet != null && mounted) {
        context.read<ServiceBloc>().add(
          ServiceFetchServices(
            token: token,
            outletId: outletState.activeOutlet!.id,
          ),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F7),
      appBar: const CustomAppBar(title: 'Paket Layanan'),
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
                context.read<ServiceBloc>().add(
                  ServiceSearchServices(searchQuery: value),
                );
              },
              decoration: InputDecoration(
                hintText: 'Cari paket layanan...',
                hintStyle: TextStyle(color: AppColors.grey),
                prefixIcon: Icon(Icons.search, color: AppColors.grey),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: Icon(Icons.clear, color: AppColors.grey),
                        onPressed: () {
                          _searchController.clear();
                          context.read<ServiceBloc>().add(
                            const ServiceSearchServices(searchQuery: ''),
                          );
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

          // List content
          Expanded(
            child: BlocBuilder<ServiceBloc, ServiceState>(
              builder: (context, state) {
                if (state is ServiceInitial) {
                  return const Center(
                    child: Text('Memuat layanan...'),
                  );
                } else if (state is ServiceLoading) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                } else if (state is ServiceSuccess) {
                  if (state.services.isEmpty) {
                    return _buildEmptyState();
                  }
                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: state.services.length,
                    itemBuilder: (context, index) {
                      return _ServiceCard(service: state.services[index]);
                    },
                  );
                } else if (state is ServiceFailed) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.error_outline, size: 64, color: AppColors.grey),
                        const SizedBox(height: 16),
                        Text(
                          'Gagal memuat layanan',
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColors.grey,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          state.message,
                          style: TextStyle(fontSize: 14, color: AppColors.grey),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: _loadServices,
                          child: const Text('Coba Lagi'),
                        ),
                      ],
                    ),
                  );
                } else {
                  return const Center(
                    child: Text('State tidak dikenal'),
                  );
                }
              },
            ),
          ),
        ],
      ),

      // Add Button
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final outletState = context.read<OutletBloc>().state;
          final token = await _authService.getAuthToken();

          if (!mounted) return;

          if (token != null &&
              outletState is OutletListSuccess &&
              outletState.activeOutlet != null) {
            final result = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AddPackagePage(
                  token: token,
                  outletId: outletState.activeOutlet!.id,
                ),
              ),
            );

            // Reload services if package was added successfully
            if (result == true && mounted) {
              _loadServices();
            }
          }
        },
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        icon: const Icon(Icons.add),
        label: const Text(
          'Tambah',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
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
            'Tidak ada layanan ditemukan',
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

}

class _ServiceCard extends StatelessWidget {
  final ServiceModel service;

  const _ServiceCard({required this.service});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
          // Service Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    _getServiceIcon(service.name),
                    color: AppColors.primary,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              service.name,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textBlack,
                              ),
                            ),
                          ),
                          if (!service.isActive) ...[
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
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
                      Text(
                        service.processSteps.join(', '),
                        style: TextStyle(fontSize: 12, color: AppColors.grey),
                      ),
                      if (service.priorityScore > 0) ...[
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(Icons.star, size: 12, color: Colors.amber),
                            const SizedBox(width: 4),
                            Text(
                              'Prioritas: ${service.priorityScore}',
                              style: TextStyle(
                                fontSize: 10,
                                color: AppColors.grey,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Variants
          if (service.variants.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: service.variants.map((variant) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    decoration: BoxDecoration(
                      color: variant.isActive
                          ? AppColors.white
                          : Colors.grey.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: variant.isActive
                            ? AppColors.primary.withValues(alpha: 0.3)
                            : Colors.grey.withValues(alpha: 0.3),
                      ),
                    ),
                    child: ListTile(
                      leading: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: variant.isActive
                              ? AppColors.primary.withValues(alpha: 0.1)
                              : Colors.grey.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          Icons.local_laundry_service,
                          color: variant.isActive
                              ? AppColors.primary
                              : AppColors.grey,
                          size: 20,
                        ),
                      ),
                      title: Row(
                        children: [
                          Expanded(
                            child: Text(
                              variant.name,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: variant.isActive
                                    ? AppColors.textBlack
                                    : AppColors.grey,
                              ),
                            ),
                          ),
                          if (!variant.isActive) ...[
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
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
                          Text(
                            'Rp ${_ServiceCard._formatPrice(variant.pricePerUnit)} / ${variant.unit} • ${_ServiceCard._formatDuration(variant.tatDurationHours)}',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: variant.isActive
                                  ? AppColors.primary
                                  : AppColors.grey,
                            ),
                          ),
                          if (variant.note?.isNotEmpty == true) ...[
                            const SizedBox(height: 2),
                            Text(
                              variant.note!,
                              style: TextStyle(fontSize: 11, color: AppColors.grey),
                            ),
                          ],
                        ],
                      ),
                      trailing: variant.isActive
                          ? SizedBox(
                              width: 60,
                              height: 32,
                              child: ElevatedButton(
                                onPressed: () => _ServiceCard._showQuantityDialog(context, service, variant),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primary,
                                  foregroundColor: AppColors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  padding: EdgeInsets.zero,
                                  elevation: 0,
                                ),
                                child: const Text(
                                  'Pilih',
                                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
                                ),
                              ),
                            )
                          : null,
                    ),
                  );
                }).toList(),
              ),
            ),
          ] else ...[
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'Tidak ada varian tersedia',
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.grey,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  static void _showQuantityDialog(BuildContext context, ServiceModel service, ServiceVariant variant) {
    final TextEditingController quantityController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Pilih Layanan',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textBlack,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${service.name} - ${variant.name}',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.primary,
                ),
              ),
              Text(
                'Rp ${_ServiceCard._formatPrice(variant.pricePerUnit)} / ${variant.unit}',
                style: TextStyle(fontSize: 14, color: AppColors.grey),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Masukkan Jumlah (${variant.unit})',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textBlack,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: quantityController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: 'Contoh: 5',
                  suffixText: variant.unit,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: AppColors.primary),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                'Batal',
                style: TextStyle(
                  color: AppColors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                final quantity = quantityController.text.trim();
                if (quantity.isNotEmpty && double.tryParse(quantity) != null) {
                  final quantityValue = double.parse(quantity);
                  if (quantityValue > 0) {
                    Navigator.of(context).pop();
                    // Return selected service data to checkout page
                    Navigator.of(context).pop({
                      'serviceId': service.id,
                      'serviceVariant': variant,
                      'quantity': quantityValue,
                    });
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Jumlah harus lebih dari 0'),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Masukkan jumlah yang valid'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Lanjutkan',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        );
      },
    );
  }

  static String _formatPrice(String priceString) {
    final price = double.tryParse(priceString) ?? 0;
    final priceInt = price.toInt();
    return priceInt.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    );
  }

  IconData _getServiceIcon(String serviceName) {
    switch (serviceName.toLowerCase()) {
      case 'kiloan':
        return Icons.scale;
      case 'cuci kering':
        return Icons.dry_cleaning;
      case 'bed cover':
        return Icons.bed;
      case 'satuan':
        return Icons.checkroom;
      default:
        return Icons.local_laundry_service;
    }
  }

  static String _formatDuration(int hours) {
    if (hours < 24) {
      return '$hours Jam';
    } else {
      final days = hours ~/ 24;
      final remainingHours = hours % 24;
      if (remainingHours == 0) {
        return '$days Hari';
      } else {
        return '$days Hari $remainingHours Jam';
      }
    }
  }
}
