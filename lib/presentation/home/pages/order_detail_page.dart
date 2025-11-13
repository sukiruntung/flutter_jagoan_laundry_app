import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:flutter_jagoan_laundry_app/core/assets/assets.gen.dart';
import 'package:flutter_jagoan_laundry_app/core/components/buttons.dart';
import 'package:flutter_jagoan_laundry_app/core/components/custom_appbar.dart';
import 'package:flutter_jagoan_laundry_app/core/components/spaces.dart';
import 'package:flutter_jagoan_laundry_app/core/constants/colors.dart';
import 'package:flutter_jagoan_laundry_app/core/extensions/build_context_ext.dart';
import 'package:flutter_jagoan_laundry_app/core/extensions/int_ext.dart';
import 'package:flutter_jagoan_laundry_app/core/utils/whatsapp_launcher.dart';
import 'package:flutter_jagoan_laundry_app/data/datasource/outlet_local_datasource.dart';
import 'package:flutter_jagoan_laundry_app/presentation/home/pages/payment_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/checkout/bloc/checkout_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/checkout/bloc/checkout_event.dart';
import 'package:flutter_jagoan_laundry_app/presentation/checkout/bloc/checkout_state.dart';
import 'package:flutter_jagoan_laundry_app/data/model/order_response_model.dart';
import 'package:flutter_jagoan_laundry_app/presentation/order_detail/bloc/order_detail_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/order_detail/bloc/order_detail_event.dart';
import 'package:flutter_jagoan_laundry_app/presentation/order_detail/bloc/order_detail_state.dart';
import 'package:flutter_jagoan_laundry_app/presentation/setting/print/print_service.dart';

class OrderDetailPage extends StatefulWidget {
  final CheckoutState? checkoutState;
  final int? outletId;
  final Order? order;

  const OrderDetailPage({
    super.key,
    required this.checkoutState,
    required this.outletId,
  }) : order = null;

  const OrderDetailPage.fromOrder({
    super.key,
    required this.order,
    this.checkoutState,
  }) : outletId = null;

  @override
  State<OrderDetailPage> createState() => _OrderDetailPageState();
}

class _OrderDetailPageState extends State<OrderDetailPage> {
  final PrintService _printService = PrintService.instance;

  late Customer customer;
  late OrderDetail orderDetail;
  bool _isPrinting = false;
  Order? _activeOrder;

  @override
  void initState() {
    super.initState();
    _initializeData();
    _activeOrder = widget.order;

    // Load order into bloc if available
    if (widget.order != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.read<OrderDetailBloc>().add(
          OrderDetailEvent.loadOrder(order: widget.order!),
        );
      });
    }
  }

  void _initializeData() {
    if (widget.order != null) {
      // Use data from API response
      _initializeFromOrder(widget.order!);
    } else if (widget.checkoutState != null) {
      // Use data from checkout state
      _initializeFromCheckout(widget.checkoutState!);
    } else {
      // Fallback with dummy data
      _initializeDummyData();
    }
  }

  void _initializeFromOrder(Order order) {
    _activeOrder = order;
    // Use customer data from API if available, otherwise from checkout state
    if (order.customer != null) {
      final orderCustomer = order.customer!;
      customer = Customer(
        name: orderCustomer.name,
        phone: orderCustomer.phone,
        gender: Gender.male, // Default, could be determined by other logic
      );
    } else if (widget.checkoutState?.selectedCustomer != null) {
      final checkoutCustomer = widget.checkoutState!.selectedCustomer!;
      customer = Customer(
        name: checkoutCustomer.name,
        phone: checkoutCustomer.phone,
        gender: Gender.male, // Default, could be determined by other logic
      );
    } else {
      customer = Customer(
        name: "Customer", // Fallback if no customer data available
        phone: "Phone",
        gender: Gender.male,
      );
    }

    // Format service name
    String serviceName = "Mixed Services";
    String quantity = "";

    if (order.items.isNotEmpty) {
      if (order.items.length == 1) {
        final item = order.items.first;
        serviceName = item.name ?? "Layanan";
        quantity =
            "${double.tryParse(item.qty)?.toInt() ?? 0} ${item.unit ?? 'Unit'}";
      } else {
        serviceName = "${order.items.length} Layanan";
        quantity = "Multiple items";
      }
    }

    // Parse dates
    String orderDate = _formatDateTime(order.checkinAt);
    String estimatedFinish = order.etaAt != null
        ? _formatDateTime(order.etaAt!)
        : "Belum ditentukan";

    // Format payment status
    String paymentStatus = order.paymentStatus == 'PAID'
        ? 'Lunas'
        : 'Belum Bayar';
    String processStatus = _formatStatus(order.status);

    // Use notes and perfume from checkout state if available
    String notes = order.notes ?? "Tidak ada catatan";
    String perfume = "Tidak ada parfum";

    if (widget.checkoutState != null) {
      if (widget.checkoutState!.notes.isNotEmpty) {
        notes = widget.checkoutState!.notes;
      }
      if (widget.checkoutState!.selectedPerfume != null) {
        perfume = widget.checkoutState!.selectedPerfume!.name;
      }
    }

    orderDetail = OrderDetail(
      serviceName: serviceName,
      quantity: quantity,
      invoice: order.invoiceNo,
      notes: notes,
      perfume: perfume,
      orderDate: orderDate,
      estimatedFinish: estimatedFinish,
      paymentStatus: paymentStatus,
      processStatus: processStatus,
      totalPrice: double.tryParse(order.total)?.toInt() ?? 0,
    );
  }

  void _initializeFromCheckout(CheckoutState checkoutState) {
    // Convert checkout state to order detail data
    final checkoutCustomer = checkoutState.selectedCustomer;
    customer = Customer(
      name: checkoutCustomer?.name ?? "Unknown Customer",
      phone: checkoutCustomer?.phone ?? "Unknown Phone",
      gender: Gender
          .male, // Default, could be determined by name pattern or other logic
    );

    // Generate order detail from checkout state
    final serviceItems = checkoutState.serviceItems;
    String serviceName = "Mixed Services";
    String quantity = "";
    double totalPrice = 0.0;

    if (serviceItems.isNotEmpty) {
      if (serviceItems.length == 1) {
        serviceName = serviceItems.first.serviceVariant.name;
        quantity =
            "${serviceItems.first.quantity % 1 == 0 ? serviceItems.first.quantity.toInt() : serviceItems.first.quantity} ${serviceItems.first.serviceVariant.unit}";
      } else {
        serviceName = "${serviceItems.length} Layanan";
        quantity = "Multiple items";
      }

      // Calculate total
      for (var item in serviceItems) {
        final price = double.tryParse(item.serviceVariant.pricePerUnit) ?? 0.0;
        totalPrice += price * item.quantity;
      }
    }

    // Apply discount if any
    if (checkoutState.selectedDiscount != null) {
      final discount = checkoutState.selectedDiscount!;
      if (discount.type == 'percent') {
        final discountAmount =
            totalPrice * (double.tryParse(discount.value) ?? 0) / 100;
        totalPrice = totalPrice - discountAmount;
      } else {
        totalPrice = totalPrice - (double.tryParse(discount.value) ?? 0);
      }
    }

    final now = DateTime.now();
    final invoiceNo =
        "TRX-${now.millisecondsSinceEpoch.toString().substring(0, 10)}";

    orderDetail = OrderDetail(
      serviceName: serviceName,
      quantity: quantity,
      invoice: invoiceNo,
      notes: checkoutState.notes.isNotEmpty
          ? checkoutState.notes
          : "Tidak ada catatan",
      perfume: checkoutState.selectedPerfume?.name ?? "Tidak ada parfum",
      orderDate:
          "${now.day}/${now.month}/${now.year} - ${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}",
      estimatedFinish:
          "${(now.add(const Duration(days: 2))).day}/${(now.add(const Duration(days: 2))).month}/${(now.add(const Duration(days: 2))).year} - ${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}",
      paymentStatus: "Belum Bayar",
      processStatus: "Antrian",
      totalPrice: totalPrice.toInt(),
    );
  }

  void _initializeDummyData() {
    customer = Customer(
      name: "Unknown Customer",
      phone: "Unknown Phone",
      gender: Gender.male,
    );

    orderDetail = OrderDetail(
      serviceName: "Unknown Service",
      quantity: "0 Unit",
      invoice: "TRX-000000",
      notes: "Tidak ada catatan",
      perfume: "Tidak ada parfum",
      orderDate: "Unknown",
      estimatedFinish: "Unknown",
      paymentStatus: "Belum Bayar",
      processStatus: "Antrian",
      totalPrice: 0,
    );
  }

  String _formatDateTime(String dateTimeString) {
    try {
      final dateTime = DateTime.parse(dateTimeString);
      return "${dateTime.day}/${dateTime.month}/${dateTime.year} - ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}";
    } catch (e) {
      return dateTimeString; // Return original if parsing fails
    }
  }

  String _formatStatus(String status) {
    switch (status.toUpperCase()) {
      case 'ANTRIAN':
        return 'Antrian';
      case 'PROSES':
        return 'Proses';
      case 'SELESAI':
        return 'Selesai';
      case 'DIAMBIL':
        return 'Diambil';
      case 'BATAL':
        return 'Batal';
      default:
        return status;
    }
  }

  DateTime? _tryParseDisplayedDate(String value) {
    try {
      final parts = value.split('-');
      if (parts.length < 2) return null;

      final dateParts = parts[0].trim().split('/');
      final timeParts = parts[1].trim().split(':');

      if (dateParts.length < 3 || timeParts.length < 2) return null;

      final day = int.tryParse(dateParts[0]);
      final month = int.tryParse(dateParts[1]);
      final year = int.tryParse(dateParts[2]);
      final hour = int.tryParse(timeParts[0]);
      final minute = int.tryParse(timeParts[1]);

      if ([day, month, year, hour, minute].any((element) => element == null)) {
        return null;
      }

      return DateTime(year!, month!, day!, hour!, minute!);
    } catch (_) {
      return null;
    }
  }

  List<ReceiptItem> _buildReceiptItemsFromCheckout() {
    final checkoutItems = widget.checkoutState?.serviceItems ?? [];
    if (checkoutItems.isEmpty) {
      final total = orderDetail.totalPrice.toDouble();
      final quantityParts = orderDetail.quantity.split(' ');
      final quantityValue =
          double.tryParse(
            quantityParts.isNotEmpty
                ? quantityParts.first.replaceAll(',', '.')
                : '',
          ) ??
          1;
      final unit = quantityParts.length > 1
          ? quantityParts.sublist(1).join(' ').trim()
          : null;
      final price = quantityValue > 0 ? total / quantityValue : total;

      return [
        ReceiptItem(
          name: orderDetail.serviceName,
          quantity: quantityValue,
          unit: unit?.isEmpty == true ? null : unit,
          price: price,
          total: total,
        ),
      ];
    }

    return checkoutItems.map((item) {
      final price = double.tryParse(item.serviceVariant.pricePerUnit) ?? 0;
      final total = price * item.quantity;
      return ReceiptItem(
        name: item.serviceVariant.name,
        quantity: item.quantity,
        unit: item.serviceVariant.unit,
        price: price,
        total: total,
      );
    }).toList();
  }

  ReceiptData _buildReceiptData() {
    final order = _activeOrder;
    if (order != null) {
      final baseData = ReceiptData.fromOrder(order);
      return baseData.copyWith(
        customerName: customer.name,
        customerPhone: customer.phone,
        notes: orderDetail.notes.isNotEmpty
            ? orderDetail.notes
            : baseData.notes,
        perfume: orderDetail.perfume != 'Tidak ada parfum'
            ? orderDetail.perfume
            : baseData.perfume,
        paymentStatus: orderDetail.paymentStatus,
        finishedAt:
            _tryParseDisplayedDate(orderDetail.estimatedFinish) ??
            baseData.finishedAt,
      );
    }

    final items = _buildReceiptItemsFromCheckout();
    final subtotal = items.fold<double>(0, (sum, item) => sum + item.total);
    final total = orderDetail.totalPrice.toDouble();
    final resolvedSubtotal = subtotal > 0 ? subtotal : total;
    final discount = resolvedSubtotal > total ? resolvedSubtotal - total : 0.0;

    return ReceiptData(
      invoiceNumber: orderDetail.invoice,
      createdAt: DateTime.now(),
      finishedAt: _tryParseDisplayedDate(orderDetail.estimatedFinish),
      customerName: customer.name,
      customerPhone: customer.phone,
      notes: orderDetail.notes.isNotEmpty ? orderDetail.notes : null,
      perfume: orderDetail.perfume != 'Tidak ada parfum'
          ? orderDetail.perfume
          : null,
      items: items,
      subtotal: resolvedSubtotal,
      discount: discount,
      total: total,
      paymentStatus: orderDetail.paymentStatus,
      storeName: null,
      cashierName: null,
    );
  }

  Future<void> _handlePrint() async {
    if (_isPrinting) return;

    setState(() {
      _isPrinting = true;
    });

    try {
      final receiptData = _buildReceiptData();
      await _printService.printReceipt(receiptData);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Struk berhasil dicetak'),
          backgroundColor: Colors.green,
        ),
      );
    } on PrintServiceException catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error.message), backgroundColor: Colors.red),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal mencetak struk: $error'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isPrinting = false;
        });
      }
    }
  }

  void _updateLocalOrderFromBloc(Order order) {
    setState(() {
      _activeOrder = order;
      // Update the orderDetail with new status from the API response
      orderDetail = OrderDetail(
        serviceName: orderDetail.serviceName,
        quantity: orderDetail.quantity,
        invoice: order.invoiceNo,
        notes: order.notes ?? orderDetail.notes,
        perfume: orderDetail.perfume,
        orderDate: orderDetail.orderDate,
        estimatedFinish: orderDetail.estimatedFinish,
        paymentStatus: order.paymentStatus == 'PAID' ? 'Lunas' : 'Belum Bayar',
        processStatus: _formatStatus(order.status),
        totalPrice:
            double.tryParse(order.total)?.toInt() ?? orderDetail.totalPrice,
      );
    });
  }

  String _generateWhatsAppMessage() {
    final statusMessage = {
      'Antrian': 'sudah masuk antrian',
      'Proses': 'sedang diproses',
      'Siap Diambil': 'sudah siap diambil',
      'Selesai': 'sudah selesai',
    };

    final message =
        statusMessage[orderDetail.processStatus] ?? 'telah diperbarui';
    final customerName = customer.name;
    final totalFormatted = _formatCurrency(orderDetail.totalPrice.toDouble());

    return '''
Halo $customerName, saya dari Laundry Jagoan, pesanan Anda $message.

Detail Pesanan:
📄 Invoice: ${orderDetail.invoice}
📅 Tanggal Masuk: ${orderDetail.orderDate}
⏰ Estimasi Selesai: ${orderDetail.estimatedFinish}
📋 Layanan: ${orderDetail.serviceName} (${orderDetail.quantity})
🌸 Parfum: ${orderDetail.perfume}
💰 Total: $totalFormatted
📊 Status Pembayaran: ${orderDetail.paymentStatus}

Terima kasih telah mempercayakan cucian Anda kepada kami! 🙏
''';
  }

  String _formatCurrency(double amount) {
    final formatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );
    return formatter.format(amount);
  }

  Future<void> _sendWhatsAppMessage() async {
    if (customer.phone.isEmpty || customer.phone == "Unknown Phone") {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Nomor telepon customer tidak tersedia.'),
            backgroundColor: Colors.red,
          ),
        );
      }
      return;
    }

    final message = _generateWhatsAppMessage();

    await WhatsAppLauncher.sendMessage(
      phoneNumber: customer.phone,
      message: message,
      context: context,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: const CustomAppBar(title: 'Pembayaran'),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Customer Section
                  _buildCustomerSection(),

                  const SpaceHeight(24),

                  // Order Details Section
                  _buildOrderDetailsSection(),

                  const SpaceHeight(24),

                  // Action Buttons
                  _buildActionButtons(),

                  const SpaceHeight(24),
                ],
              ),
            ),
          ),

          // Bottom Payment Section
          _buildBottomPaymentSection(),
        ],
      ),
    );
  }

  Widget _buildCustomerSection() {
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
                color: const Color(0xff000000).withValues(alpha: 0.20),
                spreadRadius: -4,
                blurRadius: 20,
                offset: const Offset(3, 3),
              ),
            ],
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: customer.gender == Gender.male
                    ? Colors.green.shade100
                    : Colors.pink.shade100,
                child: Icon(
                  customer.gender == Gender.male ? Icons.man : Icons.woman,
                  color: customer.gender == Gender.male
                      ? Colors.green.shade700
                      : Colors.pink.shade700,
                  size: 24,
                ),
              ),
              SpaceWidth(10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      customer.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      customer.phone,
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: _sendWhatsAppMessage,
                child: Container(
                  width: 50,
                  height: 50,
                  padding: const EdgeInsets.all(12.0),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Image.asset(
                    Assets.icons.bxlWhatsapp.path,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOrderDetailsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Detail Pesanan',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.textBlack,
          ),
        ),
        const SpaceHeight(12),

        // Service Item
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
              Row(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    padding: const EdgeInsets.all(10.0),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.3),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Image.asset(
                        Assets.images.washingMachine.path,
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
                          orderDetail.serviceName,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textBlack,
                          ),
                        ),
                        const SpaceHeight(4),
                        Text(
                          orderDetail.quantity,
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
              SpaceHeight(16),
              _buildInfoRow('Invoice', orderDetail.invoice),
              const SpaceHeight(12),
              _buildInfoRow('Keterangan', orderDetail.notes),
              const SpaceHeight(12),
              _buildInfoRow('Parfum', orderDetail.perfume),
              const SpaceHeight(12),
              _buildInfoRow('Tanggal Pesanan', orderDetail.orderDate),
              const SpaceHeight(12),
              _buildInfoRow('Estimasi Selesai', orderDetail.estimatedFinish),
              const SpaceHeight(12),
              _buildInfoRow('Status Pembayaran', orderDetail.paymentStatus),
              const SpaceHeight(12),
              _buildInfoRow('Status Proses', orderDetail.processStatus),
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

  Widget _buildActionButtons() {
    return Column(
      children: [
        // Status Update Button
        SizedBox(
          width: context.deviceWidth,
          height: 48,
          child: BlocConsumer<OrderDetailBloc, OrderDetailState>(
            listener: (context, state) {
              if (state.error != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.error!),
                    backgroundColor: Colors.red,
                  ),
                );
              } else if (state.message != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message!),
                    backgroundColor: Colors.green,
                  ),
                );
              }

              // Always update local order detail when state.order changes
              if (state.order != null) {
                _updateLocalOrderFromBloc(state.order!);
              }
            },
            builder: (context, state) {
              final currentOrder = state.order ?? widget.order;
              final currentStatus =
                  currentOrder?.status ?? orderDetail.processStatus;

              // Determine button text and next status based on current status
              String buttonText;
              String nextStatus;
              bool showButton = true;

              switch (currentStatus.toUpperCase()) {
                case 'ANTRIAN':
                  buttonText = 'Proses Pesanan';
                  nextStatus = 'PROSES';
                  break;
                case 'PROSES':
                  buttonText = 'Siap Diambil';
                  nextStatus = 'SIAP_DIAMBIL';
                  break;
                case 'SIAP_DIAMBIL':
                  buttonText = 'Selesai';
                  nextStatus = 'SELESAI';
                  break;
                default:
                  showButton = false;
                  buttonText = '';
                  nextStatus = '';
                  break;
              }

              if (!showButton) {
                return const SizedBox.shrink();
              }

              return ElevatedButton(
                onPressed: state.isUpdatingStatus
                    ? null
                    : () async {
                        if (currentOrder != null) {
                          final bloc = context.read<OrderDetailBloc>();
                          final outlet = await OutletLocalDatasource()
                              .getActiveOutletId();
                          if (!mounted) return;
                          bloc.add(
                            OrderDetailEvent.updateStatus(
                              outletId: outlet ?? widget.outletId ?? 0,
                              orderId: currentOrder.id,
                              status: nextStatus,
                            ),
                          );
                        }
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: state.isUpdatingStatus
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            Assets.icons.icon.path,
                            width: 20.0,
                            height: 20.0,
                            fit: BoxFit.fill,
                          ),
                          const SpaceWidth(6),
                          Text(
                            buttonText,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
              );
            },
          ),
        ),

        const SpaceHeight(12),

        // Print Struk Button
        SizedBox(
          width: context.deviceWidth,
          height: 48,
          child: ElevatedButton(
            onPressed: _isPrinting ? null : _handlePrint,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
            child: _isPrinting
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        Assets.icons.bxsPrinter.path,
                        width: 20.0,
                        height: 20.0,
                        fit: BoxFit.fill,
                      ),
                      const SpaceWidth(6),
                      const Text(
                        'Print Struk',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
          ),
        ),

        const SpaceHeight(12),

        // Batal Button
        SizedBox(
          width: context.deviceWidth,
          height: 48,
          child: ElevatedButton(
            onPressed: () {
              // Handle batal
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xff68A397),
              foregroundColor: AppColors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  Assets.icons.x.path,
                  width: 20.0,
                  height: 20.0,
                  fit: BoxFit.fill,
                ),
                const SpaceWidth(6),
                const Text(
                  'Batal',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ),

        const SpaceHeight(12),

        // Kembali ke Home Button
        SizedBox(
          width: context.deviceWidth,
          height: 48,
          child: ElevatedButton(
            onPressed: () {
              // Clear order detail state and checkout state, then navigate to home
              context.read<OrderDetailBloc>().add(
                const OrderDetailEvent.reset(),
              );
              context.read<CheckoutBloc>().add(const CheckoutEvent.reset());
              Navigator.of(context).pushNamedAndRemoveUntil(
                '/home',
                (Route<dynamic> route) => false,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.home, size: 20.0),
                const SpaceWidth(6),
                const Text(
                  'Kembali ke Home',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomPaymentSection() {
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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            height: 48,
            width: 130,
            child: orderDetail.paymentStatus == 'Lunas'
                ? Button.filled(
                    label: "Kembali",
                    onPressed: () {
                      //clear states and go to home
                      context.read<OrderDetailBloc>().add(
                        const OrderDetailEvent.reset(),
                      );
                      context.read<CheckoutBloc>().add(
                        const CheckoutEvent.reset(),
                      );
                      Navigator.of(context).pushNamedAndRemoveUntil(
                        '/home',
                        (Route<dynamic> route) => false,
                      );
                    },
                  )
                : Button.filled(
                    label: "Bayar",
                    onPressed: () async {
                      //go to payment page
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return PaymentPage(
                              orderDetail: orderDetail,
                              order: widget.order,
                              outletId: widget.outletId,
                            );
                          },
                        ),
                      );

                      // If payment was successful, update local order detail and bloc state
                      if (result != null && result is Order) {
                        _updateLocalOrderFromBloc(result);
                        // Also update OrderDetailBloc state with the new order
                        if (mounted) {
                          context.read<OrderDetailBloc>().add(
                            OrderDetailEvent.loadOrder(order: result),
                          );
                        }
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
                'Total Pembayaran',
                style: TextStyle(fontSize: 14, color: AppColors.grey),
              ),
              Text(
                orderDetail.totalPrice.toIdrFormat(),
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
}

// Models
enum Gender { male, female }

class Customer {
  final String name;
  final String phone;
  final Gender gender;

  Customer({required this.name, required this.phone, required this.gender});
}

class OrderDetail {
  final String serviceName;
  final String quantity;
  final String invoice;
  final String notes;
  final String perfume;
  final String orderDate;
  final String estimatedFinish;
  final String paymentStatus;
  final String processStatus;
  final int totalPrice;

  OrderDetail({
    required this.serviceName,
    required this.quantity,
    required this.invoice,
    required this.notes,
    required this.perfume,
    required this.orderDate,
    required this.estimatedFinish,
    required this.paymentStatus,
    required this.processStatus,
    required this.totalPrice,
  });
}
