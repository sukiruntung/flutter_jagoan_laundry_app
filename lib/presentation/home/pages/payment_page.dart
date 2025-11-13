import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_jagoan_laundry_app/core/components/buttons.dart';
import 'package:flutter_jagoan_laundry_app/core/components/custom_appbar.dart';
import 'package:flutter_jagoan_laundry_app/core/components/spaces.dart';
import 'package:flutter_jagoan_laundry_app/core/constants/colors.dart';
import 'package:flutter_jagoan_laundry_app/core/extensions/int_ext.dart';
import 'package:flutter_jagoan_laundry_app/data/model/order_response_model.dart';
import 'package:flutter_jagoan_laundry_app/data/datasource/outlet_local_datasource.dart';
import 'package:flutter_jagoan_laundry_app/presentation/home/pages/order_detail_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/payment/bloc/payment_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/payment/bloc/payment_event.dart';
import 'package:flutter_jagoan_laundry_app/presentation/payment/bloc/payment_state.dart';
import 'package:flutter_jagoan_laundry_app/presentation/payment_method/bloc/payment_method_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/payment_method/bloc/payment_method_event.dart';
import 'package:flutter_jagoan_laundry_app/presentation/payment_method/bloc/payment_method_state.dart';
import 'package:flutter_jagoan_laundry_app/data/model/payment_method_model.dart';
import 'package:flutter_jagoan_laundry_app/presentation/outlet/bloc/outlet_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/outlet/bloc/outlet_state.dart';
import 'package:flutter_jagoan_laundry_app/data/service/auth_service.dart';

class PaymentPage extends StatefulWidget {
  final OrderDetail orderDetail;
  final Order? order;
  final int? outletId;

  const PaymentPage({
    super.key,
    required this.orderDetail,
    this.order,
    this.outletId,
  });

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  PaymentMethodModel? selectedPaymentMethod;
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
      if (outletState is OutletListSuccess &&
          outletState.activeOutlet != null &&
          mounted) {
        context.read<PaymentMethodBloc>().add(
          PaymentMethodFetch(
            token: token,
            outletId: outletState.activeOutlet!.id,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _authService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: const CustomAppBar(title: 'Metode Pembayaran'),
      body: BlocListener<PaymentBloc, PaymentState>(
        listener: (context, state) {
          if (state.error != null) {
            // Close any open dialog first
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.error!),
                backgroundColor: Colors.red,
              ),
            );
          } else if (state.message != null) {
            // Close any open dialog first
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message!),
                backgroundColor: Colors.green,
              ),
            );

            // Navigate back to order detail page with updated order
            Navigator.pop(context, state.order);
          }
        },
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Detail Pesanan Section
                    _buildDetailPesananSection(),

                    const SpaceHeight(24),

                    // Metode Pembayaran Section
                    BlocBuilder<PaymentMethodBloc, PaymentMethodState>(
                      builder: (context, state) {
                        if (state is PaymentMethodLoading) {
                          return const Center(child: CircularProgressIndicator());
                        } else if (state is PaymentMethodSuccess) {
                          final activePaymentMethods = state.paymentMethods
                              .where((method) => method.isActive)
                              .toList();
                          return _buildMetodePembayaranSection(activePaymentMethods);
                        } else if (state is PaymentMethodFailed) {
                          return Center(
                            child: Column(
                              children: [
                                Text(
                                  'Gagal memuat metode pembayaran',
                                  style: TextStyle(color: Colors.red),
                                ),
                                ElevatedButton(
                                  onPressed: _loadPaymentMethods,
                                  child: Text('Coba Lagi'),
                                ),
                              ],
                            ),
                          );
                        }
                        return _buildEmptyPaymentMethodsState();
                      },
                    ),
                  ],
                ),
              ),
            ),

            // Bottom Payment Button
            _buildBottomPaymentButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailPesananSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Detail Pesanan',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.textBlack,
          ),
        ),
        const SpaceHeight(12),
        Container(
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
          child: Column(
            children: [
              // Service Item with Icon
              Row(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    padding: const EdgeInsets.all(10.0),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.3),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.local_laundry_service,
                      color: AppColors.primary,
                      size: 24,
                    ),
                  ),
                  const SpaceWidth(16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.orderDetail.serviceName,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textBlack,
                          ),
                        ),
                        const SpaceHeight(4),
                        Text(
                          widget.orderDetail.quantity,
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppColors.grey,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SpaceHeight(16),

              // Order Details
              _buildInfoRow('Invoice', widget.orderDetail.invoice),
              const SpaceHeight(12),
              _buildInfoRow('Keterangan', widget.orderDetail.notes),
              const SpaceHeight(12),
              _buildInfoRow('Parfum', widget.orderDetail.perfume),
              const SpaceHeight(12),
              _buildInfoRow('Tanggal Pesanan', widget.orderDetail.orderDate),
              const SpaceHeight(12),
              _buildInfoRow(
                'Estimasi Selesai',
                widget.orderDetail.estimatedFinish,
              ),
              const SpaceHeight(12),
              _buildInfoRow(
                'Status Pembayaran',
                widget.orderDetail.paymentStatus,
              ),
              const SpaceHeight(12),
              _buildInfoRow('Status Proses', widget.orderDetail.processStatus),

              const SpaceHeight(16),

              // Total Harga
              Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: const BoxDecoration(
                  border: Border(
                    top: BorderSide(color: Colors.grey, width: 0.5),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Total Harga',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textBlack,
                      ),
                    ),
                    Text(
                      widget.orderDetail.totalPrice.toIdrFormat(),
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 140,
          child: Text(
            label,
            style: const TextStyle(fontSize: 12, color: AppColors.textBlack),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textBlack,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }

  Widget _buildMetodePembayaranSection(List<PaymentMethodModel> paymentMethods) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Metode Pembayaran',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.textBlack,
          ),
        ),
        const SpaceHeight(12),
        ...paymentMethods.map((method) {
          return Column(
            children: [
              _buildPaymentOption(
                method.name,
                _getCategoryIcon(method.category),
                method,
                _getCategoryColor(method.category),
              ),
              const SpaceHeight(12),
            ],
          );
        }).toList(),
      ],
    );
  }

  Widget _buildEmptyPaymentMethodsState() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Metode Pembayaran',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.textBlack,
          ),
        ),
        const SpaceHeight(12),
        Container(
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
          child: Center(
            child: Text(
              'Tidak ada metode pembayaran tersedia',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.grey,
              ),
            ),
          ),
        ),
      ],
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'cash':
        return Icons.money;
      case 'transfer':
        return Icons.credit_card;
      case 'e_wallet':
        return Icons.wallet;
      default:
        return Icons.payment;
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
        return AppColors.primary;
    }
  }

  Widget _buildPaymentOption(String title, IconData icon, PaymentMethodModel method, Color color) {
    final bool isSelected = selectedPaymentMethod?.id == method.id;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedPaymentMethod = method;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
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
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              padding: const EdgeInsets.all(12.0),
              decoration: BoxDecoration(
                color: color.withOpacity(0.3),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SpaceWidth(16),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textBlack,
                ),
              ),
            ),
            if (isSelected)
              const Icon(
                Icons.check_circle,
                color: AppColors.primary,
                size: 24,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomPaymentButton() {
    return Container(
      padding: const EdgeInsets.all(16),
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
      child: BlocBuilder<PaymentBloc, PaymentState>(
        builder: (context, state) {
          return Button.filled(
            label: state.isLoading ? "Memproses..." : "Bayar",
            onPressed: (selectedPaymentMethod != null && !state.isLoading)
                ? () {
                    _processPayment();
                  }
                : () {},
            disabled: selectedPaymentMethod == null || state.isLoading,
          );
        },
      ),
    );
  }

  void _processPayment() async {
    // Show confirmation dialog
    //final confirmed =
    await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Konfirmasi Pembayaran'),
        content: Text(
          'Anda akan melakukan pembayaran sebesar ${widget.orderDetail.totalPrice.toIdrFormat()} dengan metode ${selectedPaymentMethod?.name ?? ''}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          BlocBuilder<PaymentBloc, PaymentState>(
            builder: (context, state) {
              return ElevatedButton(
                onPressed: state.isLoading ? null : () async {
                  final currentContext = context;
                  int? outletId = await OutletLocalDatasource().getActiveOutletId();
                  //lakukan pembayaran
                  if (mounted) {
                    currentContext.read<PaymentBloc>().add(
                      PaymentEvent.payOrder(
                        outletId: outletId ?? 0,
                        orderId: widget.order?.id ?? 0,
                        paymentMethodId: selectedPaymentMethod?.id ?? 0,
                        amount: widget.orderDetail.totalPrice,
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
                child: state.isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Text(
                        'Bayar',
                        style: TextStyle(color: AppColors.white),
                      ),
              );
            },
          ),
        ],
      ),
    );

    // if (confirmed == true) {
    //   // Get outlet ID
    //   int? outletId = widget.outletId;
    //   if (outletId == null) {
    //     outletId = await OutletLocalDatasource().getActiveOutletId();
    //   }

    //   // Get order ID
    //   int? orderId = widget.order?.id;

    //   if (outletId != null && orderId != null) {
    //     // Trigger payment
    //     final paymentMethodId = selectedPaymentMethod == 'tunai' ? 1 : 2;

    //     context.read<PaymentBloc>().add(
    //       PaymentPayOrder(
    //         outletId: outletId,
    //         orderId: orderId,
    //         paymentMethodId: paymentMethodId,
    //         amount: widget.orderDetail.totalPrice,
    //       ),
    //     );
    //   } else {
    //     ScaffoldMessenger.of(context).showSnackBar(
    //       const SnackBar(
    //         content: Text('Data pesanan tidak lengkap'),
    //         backgroundColor: Colors.red,
    //       ),
    //     );
    //   }
    // }
  }
}
