import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_jagoan_laundry_app/core/constants/colors.dart';
import 'package:flutter_jagoan_laundry_app/core/components/custom_appbar.dart';
import 'package:flutter_jagoan_laundry_app/data/model/service_model.dart';
import '../bloc/service_bloc.dart';
import '../bloc/service_event.dart';
import '../bloc/service_state.dart';

class AddPackagePage extends StatefulWidget {
  final String? categoryId;
  final String? categoryName;
  final String token;
  final int outletId;
  final ServiceModel? serviceToEdit;

  const AddPackagePage({
    super.key,
    this.categoryId,
    this.categoryName,
    required this.token,
    required this.outletId,
    this.serviceToEdit,
  });

  @override
  State<AddPackagePage> createState() => _AddPackagePageState();
}

class _AddPackagePageState extends State<AddPackagePage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();

  // Service basic info
  String _selectedUnit = 'kg';
  bool _isActive = true;

  // Process options
  bool _includeCuci = true;
  bool _includeKering = true;
  bool _includeSetrika = true;

  // Package variants
  final List<PackageVariant> _variants = [];

  int? _createdServiceId;
  int _variantSaveIndex = 0;
  bool _hasShownSuccessMessage = false;

  @override
  void initState() {
    super.initState();

    if (widget.serviceToEdit != null) {
      // Initialize form with existing service data
      _initializeEditMode();
    }
  }

  void _initializeEditMode() {
    final service = widget.serviceToEdit!;

    // Set service basic info
    _nameController.text = service.name;
    _isActive = service.isActive;

    // Set process steps
    _includeCuci = service.processSteps.contains('Cuci');
    _includeKering = service.processSteps.contains('Kering');
    _includeSetrika = service.processSteps.contains('Setrika');

    // Convert service variants to PackageVariant format
    _variants.clear();
    for (final variant in service.variants) {
      _variants.add(
        PackageVariant(
          name: variant.name,
          price: double.tryParse(variant.pricePerUnit) ?? 0,
          unit: variant.unit,
          duration: variant.tatDurationHours,
          durationUnit: 'Jam',
          description: variant.note ?? '',
        ),
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F7),
      appBar: CustomAppBar(
        title: widget.serviceToEdit != null
            ? 'Edit Paket Layanan'
            : 'Tambah Paket Layanan',
      ),
      body: BlocListener<ServiceBloc, ServiceState>(
        listener: (context, state) {
          if (state is ServiceCreateSuccess) {
            if (widget.serviceToEdit != null) {
              // Edit mode: show success message and navigate back
              if (!_hasShownSuccessMessage) {
                _hasShownSuccessMessage = true;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    backgroundColor: Colors.green,
                  ),
                );
              }
              Navigator.pop(context, true);
            } else if (state.service != null) {
              // Create mode: handle service creation and variant creation
              _createdServiceId = state.service!.id;

              // Show success message only for service creation, not variants
              if (!_hasShownSuccessMessage) {
                _hasShownSuccessMessage = true;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Layanan berhasil dibuat'),
                    backgroundColor: Colors.green,
                  ),
                );
              }

              // Auto-create variants if service creation is successful
              if (_variants.isNotEmpty) {
                _variantSaveIndex = 0;
                _saveVariant(_variants[_variantSaveIndex]);
              } else {
                // Navigate back if no variants to create
                Navigator.pop(context, true);
              }
            } else if (state.variant != null) {
              // Create mode: handle variant creation (no message for each variant)
              // Check if there are more variants to save
              _variantSaveIndex++;
              if (_variantSaveIndex < _variants.length) {
                // Save next variant
                _saveVariant(_variants[_variantSaveIndex]);
              } else {
                // All variants saved, navigate back
                Navigator.pop(context, true);
              }
            }
          } else if (state is ServiceCreateFailed) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Package Info
                _buildSectionCard(
                  title: 'Informasi Layanan',
                  icon: Icons.info_outline,
                  child: Column(
                    children: [
                      _buildTextField(
                        controller: _nameController,
                        label: 'Nama Layanan',
                        hint: 'Contoh: Cuci Kering',
                        icon: Icons.local_laundry_service,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Nama layanan tidak boleh kosong';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      _buildActiveSwitch(),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Process Options
                _buildSectionCard(
                  title: 'Proses Layanan',
                  icon: Icons.settings,
                  child: Column(
                    children: [
                      _buildSwitchTile(
                        'Cuci',
                        'Termasuk proses pencucian',
                        _includeCuci,
                        Icons.water_drop,
                        (value) => setState(() => _includeCuci = value),
                      ),
                      _buildSwitchTile(
                        'Kering',
                        'Termasuk proses pengeringan',
                        _includeKering,
                        Icons.air,
                        (value) => setState(() => _includeKering = value),
                      ),
                      _buildSwitchTile(
                        'Setrika',
                        'Termasuk proses penyetrikaan',
                        _includeSetrika,
                        Icons.iron,
                        (value) => setState(() => _includeSetrika = value),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Package Variants
                _buildSectionCard(
                  title: 'Varian Paket',
                  icon: Icons.inventory,
                  child: Column(
                    children: [
                      // Show warning for edit mode
                      if (widget.serviceToEdit != null)
                        Container(
                          padding: const EdgeInsets.all(12),
                          margin: const EdgeInsets.only(bottom: 16),
                          decoration: BoxDecoration(
                            color: Colors.orange.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: Colors.orange.withValues(alpha: 0.3),
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.info_outline,
                                color: Colors.orange,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'Edit mode: Hanya nama layanan dan status yang dapat diubah. Untuk mengubah varian, silakan hapus layanan ini dan buat ulang.',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.orange.shade700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      // Add Variant Button
                      Container(
                        width: double.infinity,
                        margin: const EdgeInsets.only(bottom: 16),
                        child: OutlinedButton.icon(
                          onPressed: widget.serviceToEdit != null
                              ? null
                              : _addVariant,
                          icon: Icon(Icons.add, color: AppColors.primary),
                          label: Text(
                            'Tambah Varian',
                            style: TextStyle(color: AppColors.primary),
                          ),
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: AppColors.primary),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                        ),
                      ),

                      // Variants List
                      if (_variants.isEmpty)
                        Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: AppColors.grey.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            children: [
                              Icon(
                                Icons.inventory_2_outlined,
                                size: 48,
                                color: AppColors.grey,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Belum ada varian paket',
                                style: TextStyle(
                                  color: AppColors.grey,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Tambah varian untuk paket ini',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.grey,
                                ),
                              ),
                            ],
                          ),
                        )
                      else
                        ...List.generate(_variants.length, (index) {
                          return _buildVariantCard(_variants[index], index);
                        }),
                    ],
                  ),
                ),
                const SizedBox(height: 100), // Space for floating button
              ],
            ),
          ),
        ),
      ),

      // Save Button
      floatingActionButton: BlocBuilder<ServiceBloc, ServiceState>(
        builder: (context, state) {
          final isLoading = state is ServiceCreateLoading;
          return Container(
            width: double.infinity,
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: FloatingActionButton.extended(
              onPressed: isLoading ? null : _saveService,
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.white,
              icon: isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : const Icon(Icons.save),
              label: Text(
                isLoading
                    ? 'Menyimpan...'
                    : widget.serviceToEdit != null
                    ? 'Update Layanan'
                    : 'Simpan Layanan',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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
                Icon(icon, color: AppColors.primary, size: 20),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textBlack,
                  ),
                ),
              ],
            ),
          ),
          Padding(padding: const EdgeInsets.all(16), child: child),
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
    List<TextInputFormatter>? inputFormatters,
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
        inputFormatters: inputFormatters,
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

  Widget _buildSwitchTile(
    String title,
    String subtitle,
    bool value,
    IconData icon,
    ValueChanged<bool> onChanged,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.grey.withValues(alpha: 0.2)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: SwitchListTile(
        title: Text(
          title,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(fontSize: 12, color: AppColors.grey),
        ),
        secondary: Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: value
                ? AppColors.primary.withValues(alpha: 0.1)
                : AppColors.grey.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Icon(
            icon,
            color: value ? AppColors.primary : AppColors.grey,
            size: 16,
          ),
        ),
        value: value,
        onChanged: onChanged,
        activeColor: AppColors.primary,
      ),
    );
  }

  Widget _buildVariantCard(PackageVariant variant, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.grey.withValues(alpha: 0.3)),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(Icons.local_offer, color: AppColors.primary, size: 20),
        ),
        title: Text(
          variant.name,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Rp ${_formatPrice(variant.price)} / ${variant.unit}',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: AppColors.primary,
              ),
            ),
            Text(
              '${variant.duration} ${variant.durationUnit} • ${variant.description}',
              style: TextStyle(fontSize: 11, color: AppColors.grey),
            ),
          ],
        ),
        trailing: widget.serviceToEdit != null
            ? null
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: Icon(Icons.edit, color: AppColors.primary, size: 18),
                    onPressed: () => _editVariant(index),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red, size: 18),
                    onPressed: () => _deleteVariant(index),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildUnitSelector() {
    final units = ['kg', 'pcs', 'pasang', 'set'];

    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.grey.withValues(alpha: 0.3)),
      ),
      child: DropdownButtonFormField<String>(
        value: _selectedUnit,
        decoration: InputDecoration(
          labelText: 'Unit',
          prefixIcon: Icon(Icons.straighten, color: AppColors.grey),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
        ),
        items: units.map((unit) {
          return DropdownMenuItem(value: unit, child: Text(unit));
        }).toList(),
        onChanged: (value) {
          setState(() {
            _selectedUnit = value!;
          });
        },
      ),
    );
  }

  Widget _buildActiveSwitch() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.grey.withValues(alpha: 0.2)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(Icons.toggle_on, color: AppColors.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Status Aktif',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  'Layanan akan tersedia untuk pelanggan',
                  style: TextStyle(fontSize: 12, color: AppColors.grey),
                ),
              ],
            ),
          ),
          Switch(
            value: _isActive,
            onChanged: (value) {
              setState(() {
                _isActive = value;
              });
            },
            activeColor: AppColors.primary,
          ),
        ],
      ),
    );
  }

  String _formatPrice(double price) {
    return price.toInt().toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    );
  }

  void _addVariant() {
    _showVariantDialog();
  }

  void _editVariant(int index) {
    _showVariantDialog(variant: _variants[index], index: index);
  }

  void _deleteVariant(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Varian'),
        content: Text(
          'Apakah Anda yakin ingin menghapus varian "${_variants[index].name}"?',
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
                _variants.removeAt(index);
              });
            },
            child: const Text('Hapus', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showVariantDialog({PackageVariant? variant, int? index}) {
    final nameController = TextEditingController(text: variant?.name ?? '');
    final priceController = TextEditingController(
      text: variant?.price.toString() ?? '',
    );
    final durationController = TextEditingController(
      text: variant?.duration.toString() ?? '',
    );
    final descriptionController = TextEditingController(
      text: variant?.description ?? '',
    );

    String selectedUnit = variant?.unit ?? 'Kg';
    String selectedDurationUnit = variant?.durationUnit ?? 'Hari';

    final units = ['Kg', 'Pcs', 'Pasang', 'Set'];
    final durationUnits = ['Jam', 'Hari'];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(variant == null ? 'Tambah Varian' : 'Edit Varian'),
        content: SizedBox(
          width: double.maxFinite,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'Nama Varian',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: priceController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: const InputDecoration(
                    labelText: 'Harga (Rp)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: selectedUnit,
                  decoration: const InputDecoration(
                    labelText: 'Unit',
                    border: OutlineInputBorder(),
                  ),
                  items: units.map((unit) {
                    return DropdownMenuItem(value: unit, child: Text(unit));
                  }).toList(),
                  onChanged: (value) => selectedUnit = value!,
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: durationController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: const InputDecoration(
                    labelText: 'Durasi',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: selectedDurationUnit,
                  decoration: const InputDecoration(
                    labelText: 'Unit Waktu',
                    border: OutlineInputBorder(),
                  ),
                  items: durationUnits.map((unit) {
                    return DropdownMenuItem(value: unit, child: Text(unit));
                  }).toList(),
                  onChanged: (value) => selectedDurationUnit = value!,
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: descriptionController,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Deskripsi',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              if (nameController.text.isNotEmpty &&
                  priceController.text.isNotEmpty &&
                  durationController.text.isNotEmpty) {
                final newVariant = PackageVariant(
                  name: nameController.text,
                  price: double.parse(priceController.text),
                  unit: selectedUnit,
                  duration: int.parse(durationController.text),
                  durationUnit: selectedDurationUnit,
                  description: descriptionController.text,
                );

                setState(() {
                  if (index != null) {
                    _variants[index] = newVariant;
                  } else {
                    _variants.add(newVariant);
                  }
                });
                Navigator.pop(context);
              }
            },
            child: Text(variant == null ? 'Tambah' : 'Simpan'),
          ),
        ],
      ),
    );
  }

  Future<void> _saveService() async {
    if (!_formKey.currentState!.validate()) return;

    // Reset success message flag
    _hasShownSuccessMessage = false;

    // Debug: Print token info
    print('AddPackagePage - Token: ${widget.token}');
    print('AddPackagePage - OutletId: ${widget.outletId}');
    print('AddPackagePage - Edit mode: ${widget.serviceToEdit != null}');

    if (widget.serviceToEdit != null) {
      // Update existing service
      context.read<ServiceBloc>().add(
        ServiceUpdateService(
          token: widget.token,
          outletId: widget.outletId,
          serviceId: widget.serviceToEdit!.id,
          name: _nameController.text,
          isActive: _isActive,
        ),
      );
    } else {
      // Create new service
      context.read<ServiceBloc>().add(
        ServiceCreateService(
          token: widget.token,
          outletId: widget.outletId,
          name: _nameController.text,
          isActive: _isActive,
        ),
      );
    }
  }

  Future<void> _saveVariant(PackageVariant variant) async {
    if (_createdServiceId == null) return;

    context.read<ServiceBloc>().add(
      ServiceCreateVariant(
        token: widget.token,
        outletId: widget.outletId,
        serviceId: _createdServiceId!,
        name: variant.name,
        unit: variant.unit.toLowerCase(),
        pricePerUnit: variant.price,
        tatDurationHours:
            variant.duration * (variant.durationUnit == 'Hari' ? 24 : 1),
        note: variant.description.isEmpty ? '-' : variant.description,
        isActive: true,
      ),
    );
  }
}

class CategoryOption {
  final String id;
  final String name;
  final IconData icon;
  final Color color;

  CategoryOption({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
  });
}

class PackageVariant {
  final String name;
  final double price;
  final String unit;
  final int duration;
  final String durationUnit;
  final String description;

  PackageVariant({
    required this.name,
    required this.price,
    required this.unit,
    required this.duration,
    required this.durationUnit,
    required this.description,
  });
}
