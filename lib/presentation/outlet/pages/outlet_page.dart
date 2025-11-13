import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_jagoan_laundry_app/core/components/buttons.dart';
import 'package:flutter_jagoan_laundry_app/core/components/custom_appbar.dart';
import 'package:flutter_jagoan_laundry_app/core/constants/colors.dart';
import 'package:flutter_jagoan_laundry_app/data/model/outlet_model.dart';
import 'package:flutter_jagoan_laundry_app/presentation/outlet/bloc/outlet_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/outlet/bloc/outlet_event.dart';
import 'package:flutter_jagoan_laundry_app/presentation/outlet/bloc/outlet_state.dart';

class OutletPage extends StatefulWidget {
  final bool showAddOutletImmediately;

  const OutletPage({super.key, this.showAddOutletImmediately = false});

  @override
  State<OutletPage> createState() => _OutletPageState();
}

class _OutletPageState extends State<OutletPage> {
  List<OutletModel> _outlets = const [];
  OutletModel? _activeOutlet;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final outletBloc = context.read<OutletBloc>();
      outletBloc.add(const OutletEvent.loadCached());
      outletBloc.add(const OutletEvent.fetchOutlets());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OutletBloc, OutletState>(
      listener: _onStateChanged,
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          listLoading: () => true,
          orElse: () => false,
        );

        final outlets = state.maybeWhen(
          listSuccess: (outlets, _, __, ___) => outlets,
          orElse: () => _outlets,
        );

        final activeOutlet = state.maybeWhen(
          listSuccess: (_, active, __, ___) => active,
          orElse: () => _activeOutlet,
        );

        return Scaffold(
          key: const ValueKey('outlet_page_scaffold'),
          backgroundColor: Colors.grey.shade50,
          appBar: const CustomAppBar(title: 'Manajemen Outlet'),
          body: Stack(
            children: [
              _buildBody(context, outlets, activeOutlet, isLoading),
              if (isLoading) const _LoadingOverlay(),
            ],
          ),
          bottomNavigationBar: _buildBottomBar(context),
        );
      },
    );
  }

  void _onStateChanged(BuildContext context, OutletState state) {
    state.maybeWhen(
      listSuccess: (outlets, active, message, navigateToHome) {
        if (mounted) {
          setState(() {
            _outlets = outlets;
            _activeOutlet = active;
          });
        }

        if (message != null && message.isNotEmpty) {
          _showSnackBar(context, message, AppColors.primary);
        }

        if (navigateToHome) {
          _navigateToHome(context);
        }

        // Show add outlet bottom sheet if requested and no outlets exist
        if (widget.showAddOutletImmediately && outlets.isEmpty && mounted) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              _showAddOutletBottomSheet(context);
            }
          });
        }
      },
      failed: (message) {
        _showSnackBar(context, message, Colors.red);
      },
      orElse: () {},
    );
  }

  Widget _buildBody(
    BuildContext context,
    List<OutletModel> outlets,
    OutletModel? activeOutlet,
    bool isLoading,
  ) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Daftar outlet anda',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.textBlack,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () async {
              context.read<OutletBloc>().add(
                const OutletEvent.fetchOutlets(showLoading: false),
              );
            },
            color: AppColors.primary,
            child: outlets.isEmpty && !isLoading
                ? _buildEmptyState(context)
                : _buildOutletList(context, outlets, activeOutlet),
          ),
        ),
      ],
    );
  }

  Widget _buildOutletList(
    BuildContext context,
    List<OutletModel> outlets,
    OutletModel? activeOutlet,
  ) {
    return ListView.separated(
      key: const ValueKey('outlet_list'),
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: outlets.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        final outlet = outlets[index];
        final isSelected = activeOutlet != null && activeOutlet.id == outlet.id;
        return _OutletTile(
          key: ValueKey('outlet_${outlet.id}'),
          outlet: outlet,
          selected: isSelected,
          onTap: () {
            context.read<OutletBloc>().add(
              OutletEvent.selectOutlet(outlet: outlet, navigateToHome: true),
            );
          },
        );
      },
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return ListView(
      key: const ValueKey('empty_outlet_list'),
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.store_mall_directory_outlined,
                size: 64,
                color: AppColors.primary.withValues(alpha: 0.7),
              ),
              const SizedBox(height: 16),
              const Text(
                'Belum ada outlet terdaftar',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textBlack,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Tambahkan outlet pertama Anda untuk mulai menggunakan aplikasi.',
                style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBottomBar(BuildContext context) {
    return Container(
      color: AppColors.white,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: SizedBox(
            height: 48,
            width: double.infinity,
            child: Button.filled(
              label: 'Tambah Outlet',
              onPressed: () => _showAddOutletBottomSheet(context),
            ),
          ),
        ),
      ),
    );
  }

  void _showAddOutletBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.9,
      ),
      builder: (sheetContext) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(sheetContext).viewInsets.bottom,
          ),
          child: _AddOutletBottomSheet(
            onSubmit: (name, address, phone) {
              BlocProvider.of<OutletBloc>(context).add(
                OutletEvent.addOutlet(
                  name: name,
                  address: address,
                  phone: phone.isEmpty ? null : phone,
                ),
              );
              Navigator.pop(sheetContext);
            },
          ),
        );
      },
    );
  }

  void _showSnackBar(BuildContext context, String message, Color background) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), backgroundColor: background),
      );
  }

  void _navigateToHome(BuildContext context) {
    Navigator.of(context).pushNamedAndRemoveUntil('/home', (route) => false);
  }
}

class _OutletTile extends StatelessWidget {
  const _OutletTile({
    super.key,
    required this.outlet,
    required this.selected,
    required this.onTap,
  });

  final OutletModel outlet;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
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
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                child: Icon(
                  Icons.local_laundry_service,
                  size: 28,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      outlet.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textBlack,
                        letterSpacing: 0.2,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          size: 18,
                          color: AppColors.grey,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            outlet.address,
                            style: TextStyle(
                              fontSize: 14,
                              color: AppColors.grey,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    if (outlet.phone != null && outlet.phone!.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Icon(Icons.phone, size: 18, color: AppColors.grey),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              outlet.phone!,
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey.shade600,
                              ),
                              maxLines: 1,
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
              _CheckSquare(checked: selected),
            ],
          ),
        ),
      ),
    );
  }
}

class _CheckSquare extends StatelessWidget {
  const _CheckSquare({required this.checked});
  final bool checked;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: checked
            ? AppColors.primary.withValues(alpha: 0.1)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.primary, width: 2),
      ),
      alignment: Alignment.center,
      child: Icon(
        checked ? Icons.check : Icons.arrow_forward_ios_rounded,
        size: checked ? 20 : 22,
        color: checked
            ? AppColors.primary
            : AppColors.primary.withValues(alpha: 0.5),
      ),
    );
  }
}

class _AddOutletBottomSheet extends StatefulWidget {
  const _AddOutletBottomSheet({required this.onSubmit});

  final Function(String name, String address, String phone) onSubmit;

  @override
  State<_AddOutletBottomSheet> createState() => _AddOutletBottomSheetState();
}

class _AddOutletBottomSheetState extends State<_AddOutletBottomSheet> {
  late final TextEditingController _nameController;
  late final TextEditingController _addressController;
  late final TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _addressController = TextEditingController();
    _phoneController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
      child: Column(
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Tambah Outlet',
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
          ),
          // Form content
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(20, 24, 20, keyboardHeight + 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Nama Outlet',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textBlack,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _nameController,
                    textInputAction: TextInputAction.next,
                    decoration: _inputDecoration('Masukkan nama outlet'),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Alamat',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textBlack,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _addressController,
                    textInputAction: TextInputAction.next,
                    maxLines: 3,
                    decoration: _inputDecoration('Masukkan alamat outlet'),
                  ),
                  const SizedBox(height: 20),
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
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    textInputAction: TextInputAction.done,
                    decoration: _inputDecoration(
                      'Opsional: Masukkan nomor telepon',
                    ),
                  ),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: Button.filled(
                      label: 'Simpan',
                      onPressed: () {
                        final name = _nameController.text.trim();
                        final address = _addressController.text.trim();
                        final phone = _phoneController.text.trim();

                        if (name.isEmpty || address.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Nama dan alamat outlet wajib diisi',
                              ),
                              backgroundColor: Colors.red,
                            ),
                          );
                          return;
                        }

                        widget.onSubmit(name, address, phone);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  static InputDecoration _inputDecoration(String hint) {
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
