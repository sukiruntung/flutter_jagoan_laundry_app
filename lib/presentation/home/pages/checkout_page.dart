import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_jagoan_laundry_app/core/assets/assets.gen.dart';
import 'package:flutter_jagoan_laundry_app/core/components/buttons.dart';
import 'package:flutter_jagoan_laundry_app/core/components/custom_appbar.dart';
import 'package:flutter_jagoan_laundry_app/core/components/spaces.dart';
import 'package:flutter_jagoan_laundry_app/core/constants/colors.dart';
import 'package:flutter_jagoan_laundry_app/core/extensions/build_context_ext.dart';
import 'package:flutter_jagoan_laundry_app/core/extensions/string_ext.dart';
import 'package:flutter_jagoan_laundry_app/presentation/checkout/bloc/checkout_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/checkout/bloc/checkout_event.dart';
import 'package:flutter_jagoan_laundry_app/presentation/checkout/bloc/checkout_state.dart';
import 'package:flutter_jagoan_laundry_app/presentation/home/pages/order_detail_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/home/pages/search_customer_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/outlet/bloc/outlet_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/outlet/bloc/outlet_state.dart';
import 'package:flutter_jagoan_laundry_app/presentation/services/pages/service_selection_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/perfume/bloc/perfume_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/perfume/bloc/perfume_event.dart';
import 'package:flutter_jagoan_laundry_app/presentation/perfume/bloc/perfume_state.dart';
import 'package:flutter_jagoan_laundry_app/presentation/discount/bloc/discount_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/discount/bloc/discount_event.dart';
import 'package:flutter_jagoan_laundry_app/presentation/discount/bloc/discount_state.dart';
import 'package:flutter_jagoan_laundry_app/data/service/auth_service.dart';
import 'package:flutter_jagoan_laundry_app/data/model/perfume_model.dart';
import 'package:flutter_jagoan_laundry_app/data/model/discount_model.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final TextEditingController _notesController = TextEditingController();
  final AuthService _authService = AuthService();
  int? _activeOutletId;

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
        _loadPerfumesAndDiscounts(activeOutletId);
      }
    });

    _notesController.addListener(() {
      context.read<CheckoutBloc>().add(
        CheckoutEvent.updateNotes(_notesController.text),
      );
    });
  }

  int? _extractActiveOutletId(OutletState state) {
    return state.maybeWhen(
      listSuccess: (outlets, activeOutlet, message, navigateToHome) =>
          activeOutlet?.id,
      orElse: () => null,
    );
  }

  Future<void> _loadPerfumesAndDiscounts(int outletId) async {
    final token = await _authService.getAuthToken();
    if (token != null && mounted) {
      context.read<PerfumeBloc>().add(
        PerfumeFetch(token: token, outletId: outletId),
      );
      context.read<DiscountBloc>().add(
        DiscountFetch(token: token, outletId: outletId),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CheckoutBloc, CheckoutState>(
      listener: (context, state) {
        if (state.error != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.error!), backgroundColor: Colors.red),
          );
        }

        if (state.createdOrder != null) {
          context.push(
            OrderDetailPage.fromOrder(
              order: state.createdOrder!,
              checkoutState: state,
            ),
          );
        }
      },
      builder: (context, state) {
        return _buildContent(context, state);
      },
    );
  }

  Widget _buildContent(BuildContext context, CheckoutState state) {
    double subtotal = _calculateSubtotal(state.serviceItems, state.selectedDiscount);

    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        // Clear checkout state when back gesture/button is used
        if (didPop) {
          context.read<CheckoutBloc>().add(const CheckoutEvent.reset());
        }
      },
      child: Scaffold(
        backgroundColor: Colors.grey.shade50,
        appBar: CustomAppBar(
          title: 'Checkout',
          onBackPressed: () {
            // Clear checkout state when back button is pressed
            context.read<CheckoutBloc>().add(const CheckoutEvent.reset());
            Navigator.pop(context);
          },
        ),
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Customer Section
                    _buildCustomerSection(state),

                    SpaceHeight(30),

                    // Order Details Section
                    _buildOrderDetailsSection(state),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),

            // Bottom Section with Subtotal and Checkout Button
            _buildBottomSection(context, state, subtotal),
          ],
        ),
      ),
    );
  }

  double _calculateSubtotal(List<CheckoutServiceItem> items, [DiscountModel? discount]) {
    double subtotal = items.fold(0.0, (sum, item) {
      final price = double.tryParse(item.serviceVariant.pricePerUnit) ?? 0.0;
      return sum + (price * item.quantity);
    });

    if (discount != null) {
      if (discount.isPercentType) {
        subtotal -= subtotal * (discount.numericValue / 100);
      } else {
        subtotal -= discount.numericValue;
      }
    }

    return subtotal < 0 ? 0 : subtotal;
  }

  Widget _buildCustomerSection(CheckoutState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Pelanggan',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.textBlack,
          ),
        ),
        SpaceHeight(10),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Color(0xff000000).withValues(alpha: 0.20),
                spreadRadius: -4,
                blurRadius: 20,
                offset: const Offset(3, 3),
              ),
            ],
          ),
          child: state.selectedCustomer != null
              ? Row(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: Colors.blue.shade100,
                      child: Icon(
                        Icons.person,
                        color: Colors.blue.shade700,
                        size: 24,
                      ),
                    ),
                    SpaceWidth(10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            state.selectedCustomer!.name,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            state.selectedCustomer!.phone,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 70,
                      height: 32,
                      child: ElevatedButton(
                        onPressed: () => _navigateToCustomerSelection(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: AppColors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          padding: EdgeInsets.zero,
                          elevation: 0,
                        ),
                        child: const Text(
                          'Ubah',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              : Row(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: Colors.grey.shade200,
                      child: Icon(
                        Icons.person_add,
                        color: Colors.grey.shade600,
                        size: 24,
                      ),
                    ),
                    SpaceWidth(10),
                    Expanded(
                      child: Text(
                        'Pilih pelanggan',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 70,
                      height: 32,
                      child: ElevatedButton(
                        onPressed: () => _navigateToCustomerSelection(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: AppColors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          padding: EdgeInsets.zero,
                          elevation: 0,
                        ),
                        child: const Text(
                          'Cari',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
        ),
      ],
    );
  }

  void _navigateToCustomerSelection() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SearchCustomerPage()),
    );

    if (result != null && mounted) {
      context.read<CheckoutBloc>().add(CheckoutEvent.selectCustomer(result));
    }
  }

  Widget _buildOrderDetailsSection(CheckoutState state) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Detail Pesanan',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textBlack,
              ),
            ),
            GestureDetector(
              onTap: () => _navigateToServiceSelection(),
              child: const Text(
                'Tambah Layanan',
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xff4D736B),
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
        SpaceHeight(18),
        Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColors.grey.withValues(alpha: 0.1),
                spreadRadius: 1,
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: [
              SpaceHeight(8),
              if (state.serviceItems.isNotEmpty)
                ...state.serviceItems.asMap().entries.map((entry) {
                  final index = entry.key;
                  final item = entry.value;
                  return _buildOrderItem(item, index);
                }),
              if (state.serviceItems.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'Belum ada layanan dipilih',
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                  ),
                ),
              _buildPerfumeSection(state),
              _buildNotesSection(state),
              _buildDiscountSection(state),
            ],
          ),
        ),
      ],
    );
  }

  void _navigateToServiceSelection() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ServiceSelectionPage()),
    );

    if (result != null && mounted) {
      // Expecting result to contain service, variant, and quantity from ServiceSelectionPage
      final Map<String, dynamic> serviceData = result as Map<String, dynamic>;
      final service = serviceData['service'];
      final variant = serviceData['variant'];
      final quantity = serviceData['quantity'] ?? 1.0;

      context.read<CheckoutBloc>().add(
        CheckoutEvent.addServiceItem(
          serviceId: service.id,
          serviceVariant: variant,
          quantity: quantity,
        ),
      );
    }
  }

  Widget _buildOrderItem(CheckoutServiceItem item, int index) {
    final price = double.tryParse(item.serviceVariant.pricePerUnit) ?? 0.0;
    final total = price * item.quantity;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(color: AppColors.white, boxShadow: []),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Color(0xff90D3C5).withValues(alpha: 0.3),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Image.asset(
                    Assets.images.washingMachine.path,
                    width: 28.0,
                    height: 28.0,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SpaceWidth(16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.serviceVariant.name,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textBlack,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Rp ${price.toStringAsFixed(0)} / ${item.serviceVariant.unit}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Durasi: ${_formatDuration(item.serviceVariant.tatDurationHours)}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.primary,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      if (item.quantity > 1) {
                        context.read<CheckoutBloc>().add(
                          CheckoutEvent.updateServiceItemQuantity(
                            index: index,
                            quantity: item.quantity - 1,
                          ),
                        );
                      } else {
                        context.read<CheckoutBloc>().add(
                          CheckoutEvent.removeServiceItem(index),
                        );
                      }
                    },
                    icon: Icon(Icons.remove_circle, color: Colors.red.shade400),
                    iconSize: 20,
                  ),
                  Text(
                    item.quantity % 1 == 0
                        ? '${item.quantity.toInt()}'
                        : '${item.quantity}',
                  ),
                  IconButton(
                    onPressed: () {
                      context.read<CheckoutBloc>().add(
                        CheckoutEvent.updateServiceItemQuantity(
                          index: index,
                          quantity: item.quantity + 1,
                        ),
                      );
                    },
                    icon: Icon(Icons.add_circle, color: Colors.green.shade400),
                    iconSize: 20,
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    total.toStringAsFixed(0).toIdrFormat(),
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textBlack,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Qty : ${item.quantity % 1 == 0 ? item.quantity.toInt() : item.quantity} ${item.serviceVariant.unit}',
                    style: const TextStyle(fontSize: 13, color: AppColors.grey),
                  ),
                ],
              ),
            ],
          ),
          SpaceHeight(12),
          Divider(color: Color(0xffE0DADA), thickness: 1, height: 20),
        ],
      ),
    );
  }

  Widget _buildPerfumeSection(CheckoutState state) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Pilih Parfum',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 8),
          BlocBuilder<PerfumeBloc, PerfumeState>(
            builder: (context, perfumeState) {
              if (perfumeState is PerfumeSuccess) {
                return Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.primary),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<PerfumeModel>(
                      value: state.selectedPerfume,
                      hint: Text(
                        'Pilih parfum',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      isExpanded: true,
                      items: perfumeState.perfumes.map((perfume) {
                        return DropdownMenuItem<PerfumeModel>(
                          value: perfume,
                          child: Text(
                            perfume.name,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.black,
                            ),
                          ),
                        );
                      }).toList(),
                      onChanged: (PerfumeModel? selectedPerfume) {
                        if (selectedPerfume != null) {
                          context.read<CheckoutBloc>().add(
                            CheckoutEvent.selectPerfume(selectedPerfume),
                          );
                        }
                      },
                    ),
                  ),
                );
              } else if (perfumeState is PerfumeLoading) {
                return Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.primary),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Memuat parfum...',
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                  ),
                );
              } else {
                return Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.primary),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Gagal memuat parfum',
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                  ),
                );
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildNotesSection(CheckoutState state) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Catatan',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.primary),
              borderRadius: BorderRadius.circular(12),
            ),
            child: TextField(
              controller: _notesController,
              maxLines: 2,
              decoration: const InputDecoration(
                hintText: 'Masukkan catatan pesanan',
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDiscountSection(CheckoutState state) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Diskon',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 8),
          BlocBuilder<DiscountBloc, DiscountState>(
            builder: (context, discountState) {
              if (discountState is DiscountSuccess) {
                return Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.primary),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<DiscountModel>(
                      value: state.selectedDiscount,
                      hint: Text(
                        'Tidak ada diskon',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      isExpanded: true,
                      items: [
                        // Add "No discount" option
                        const DropdownMenuItem<DiscountModel>(
                          value: null,
                          child: Text(
                            'Tidak ada diskon',
                            style: TextStyle(fontSize: 14, color: Colors.black),
                          ),
                        ),
                        // Add actual discounts
                        ...discountState.discounts.map((discount) {
                          return DropdownMenuItem<DiscountModel>(
                            value: discount,
                            child: Text(
                              '${discount.name} (${discount.value}${discount.type == 'percent' ? '%' : ''})',
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.black,
                              ),
                            ),
                          );
                        }),
                      ],
                      onChanged: (DiscountModel? selectedDiscount) {
                        context.read<CheckoutBloc>().add(
                          CheckoutEvent.selectDiscount(selectedDiscount),
                        );
                      },
                    ),
                  ),
                );
              } else if (discountState is DiscountLoading) {
                return Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.primary),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Memuat diskon...',
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                  ),
                );
              } else {
                return Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.primary),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Tidak ada diskon',
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                  ),
                );
              }
            },
          ),
          SpaceHeight(12),
        ],
      ),
    );
  }

  Widget _buildBottomSection(
    BuildContext context,
    CheckoutState state,
    double subtotal,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            height: 48,
            width: 130,
            child: Button.filled(
              label: "Lanjut",
              onPressed: () {
                if (_activeOutletId != null &&
                    state.selectedCustomer != null &&
                    state.serviceItems.isNotEmpty) {
                  // Submit order to API
                  context.read<CheckoutBloc>().add(
                    CheckoutEvent.submitOrder(_activeOutletId!),
                  );
                } else {
                  String message = '';
                  if (state.selectedCustomer == null) {
                    message = 'Pilih pelanggan terlebih dahulu';
                  } else if (state.serviceItems.isEmpty) {
                    message = 'Pilih layanan terlebih dahulu';
                  } else {
                    message = 'Data tidak lengkap';
                  }

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(message),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
            ),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Subtotal',
                style: TextStyle(fontSize: 14, color: AppColors.grey),
              ),
              Text(
                subtotal.toStringAsFixed(0).toIdrFormat(),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textBlack,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatDuration(int hours) {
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

  @override
  void dispose() {
    _notesController.dispose();
    _authService.dispose();
    super.dispose();
  }
}
