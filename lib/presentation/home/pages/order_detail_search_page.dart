import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/components/custom_appbar.dart';
import '../../../core/constants/colors.dart';
import '../../../data/model/order_response_model.dart';
import '../../../data/service/auth_service.dart';
import '../../../data/service/order_service.dart';
import '../../../data/datasource/outlet_local_datasource.dart';
import 'payment_page.dart';
import 'order_detail_page.dart';

class OrderDetailSearchPage extends StatefulWidget {
  final Order order;

  const OrderDetailSearchPage({super.key, required this.order});

  @override
  State<OrderDetailSearchPage> createState() => _OrderDetailSearchPageState();
}

class _OrderDetailSearchPageState extends State<OrderDetailSearchPage> {
  final AuthService _authService = AuthService();
  final OrderService _orderService = OrderService();
  final OutletLocalDatasource _outletLocalDatasource = OutletLocalDatasource();
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: CustomAppBar(title: 'Detail Pesanan'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInvoiceCard(),
            const SizedBox(height: 16),
            _buildOrderInfo(),
            const SizedBox(height: 16),
            _buildItemsList(),
            const SizedBox(height: 16),
            _buildPriceBreakdown(),
            const SizedBox(height: 16),
            _buildActionButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildInvoiceCard() {
    return Container(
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                child: Icon(
                  Icons.receipt_long,
                  color: AppColors.primary,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.order.invoiceNo,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textBlack,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: _getStatusColor(
                          widget.order.status,
                        ).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        _getStatusLabel(widget.order.status),
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: _getStatusColor(widget.order.status),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOrderInfo() {
    return Container(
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Informasi Pesanan',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.textBlack,
            ),
          ),
          const SizedBox(height: 16),
          _buildInfoRow('Customer ID', '#${widget.order.customerId}'),
          const SizedBox(height: 12),
          _buildInfoRow('Check-in', _formatDateTime(widget.order.checkinAt)),
          const SizedBox(height: 12),
          if (widget.order.etaAt != null)
            _buildInfoRow(
              'Estimasi Selesai',
              _formatDateTime(widget.order.etaAt!),
            ),
          if (widget.order.etaAt != null) const SizedBox(height: 12),
          _buildInfoRow('Status Pembayaran', widget.order.paymentStatus),
          const SizedBox(height: 12),
          if (widget.order.notes != null && widget.order.notes!.isNotEmpty)
            _buildInfoRow('Catatan', widget.order.notes!),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 120,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: AppColors.grey,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Text(
          ': ',
          style: TextStyle(
            fontSize: 14,
            color: AppColors.grey,
            fontWeight: FontWeight.w500,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.textBlack,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildItemsList() {
    return Container(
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Daftar Layanan',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.textBlack,
            ),
          ),
          const SizedBox(height: 16),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: widget.order.items.length,
            separatorBuilder: (context, index) => const Divider(height: 24),
            itemBuilder: (context, index) {
              final item = widget.order.items[index];
              return _buildServiceItem(item);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildServiceItem(OrderItem item) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.name ?? 'Layanan ${item.serviceVariantId}',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textBlack,
                ),
              ),
              if (item.note != null && item.note!.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    item.note!,
                    style: TextStyle(fontSize: 12, color: AppColors.grey),
                  ),
                ),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '${item.qty} ${item.unit ?? 'pcs'}',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.textBlack,
              ),
            ),
            Text(
              _formatCurrency(double.parse(item.lineTotal)),
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPriceBreakdown() {
    return Container(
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Rincian Pembayaran',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.textBlack,
            ),
          ),
          const SizedBox(height: 16),
          _buildPriceRow('Subtotal', double.parse(widget.order.subtotal)),
          const SizedBox(height: 8),
          if (double.parse(widget.order.discountValueSnapshot) > 0)
            _buildPriceRow(
              'Diskon',
              -double.parse(widget.order.discountValueSnapshot),
            ),
          if (double.parse(widget.order.discountValueSnapshot) > 0)
            const SizedBox(height: 8),
          const Divider(),
          const SizedBox(height: 8),
          _buildPriceRow(
            'Total',
            double.parse(widget.order.total),
            isTotal: true,
          ),
        ],
      ),
    );
  }

  Widget _buildPriceRow(String label, double amount, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isTotal ? 16 : 14,
            fontWeight: isTotal ? FontWeight.w600 : FontWeight.w500,
            color: isTotal ? AppColors.textBlack : AppColors.grey,
          ),
        ),
        Text(
          _formatCurrency(amount),
          style: TextStyle(
            fontSize: isTotal ? 18 : 14,
            fontWeight: isTotal ? FontWeight.w700 : FontWeight.w600,
            color: isTotal ? AppColors.primary : AppColors.textBlack,
          ),
        ),
      ],
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toUpperCase()) {
      case 'ANTRIAN':
        return Colors.orange;
      case 'PROSES':
        return Colors.blue;
      case 'SIAP':
        return Colors.green;
      case 'SELESAI':
        return AppColors.primary;
      case 'BATAL':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  String _getStatusLabel(String status) {
    switch (status.toUpperCase()) {
      case 'ANTRIAN':
        return 'Antrian';
      case 'PROSES':
        return 'Proses';
      case 'SIAP':
        return 'Siap';
      case 'SELESAI':
        return 'Selesai';
      case 'BATAL':
        return 'Batal';
      default:
        return status;
    }
  }

  String _formatDateTime(String dateTimeStr) {
    try {
      final dateTime = DateTime.parse(dateTimeStr);
      final formatter = DateFormat('dd MMM yyyy, HH:mm');
      return formatter.format(dateTime);
    } catch (e) {
      return dateTimeStr;
    }
  }

  String _formatCurrency(double amount) {
    final formatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );
    return formatter.format(amount);
  }

  Widget _buildActionButtons() {
    return Container(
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
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Aksi',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.textBlack,
            ),
          ),
          const SizedBox(height: 16),
          if (_shouldShowStatusButton())
            Column(
              children: [_buildStatusButton(), const SizedBox(height: 12)],
            ),
          if (_shouldShowPaymentButton()) _buildPaymentButton(),
        ],
      ),
    );
  }

  bool _shouldShowStatusButton() {
    final status = widget.order.status.toUpperCase();
    return status == 'ANTRIAN' || status == 'PROSES' || status == 'SIAP';
  }

  bool _shouldShowPaymentButton() {
    final paymentStatus = widget.order.paymentStatus.toUpperCase();
    return paymentStatus != 'PAID' && paymentStatus != 'LUNAS';
  }

  Widget _buildStatusButton() {
    final status = widget.order.status.toUpperCase();
    String buttonText;
    String nextStatus;

    switch (status) {
      case 'ANTRIAN':
        buttonText = 'Proses';
        nextStatus = 'PROSES';
        break;
      case 'PROSES':
        buttonText = 'Siap Diambil';
        nextStatus = 'SIAP';
        break;
      case 'SIAP':
        buttonText = 'Selesai';
        nextStatus = 'SELESAI';
        break;
      default:
        return const SizedBox.shrink();
    }

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _isLoading ? null : () => _updateOrderStatus(nextStatus),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: _isLoading
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : Text(
                buttonText,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
      ),
    );
  }

  Widget _buildPaymentButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _isLoading ? null : _navigateToPayment,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: const Text(
          'Bayar',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  Future<void> _updateOrderStatus(String newStatus) async {
    // Show confirmation dialog
    final confirmed = await _showConfirmationDialog(
      'Apakah anda yakin ingin mengubah status order ini menjadi ${_getStatusLabel(newStatus)}?',
    );

    if (!confirmed) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final token = await _authService.getAuthToken();
      if (token == null || token.isEmpty) {
        _showErrorDialog('Token tidak ditemukan. Silakan login ulang.');
        return;
      }

      final outletId = await _outletLocalDatasource.getActiveOutletId();
      if (outletId == null) {
        _showErrorDialog(
          'Outlet tidak ditemukan. Pilih outlet terlebih dahulu.',
        );
        return;
      }

      final result = await _orderService.updateOrderStatus(
        token: token,
        outletId: outletId,
        orderId: widget.order.id,
        status: newStatus,
      );

      result.fold(
        (error) {
          _showErrorDialog(error);
        },
        (orderResponse) {
          _showSuccessDialog(
            'Status order berhasil diubah menjadi ${_getStatusLabel(newStatus)}',
          );
        },
      );
    } catch (e) {
      _showErrorDialog('Terjadi kesalahan: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _navigateToPayment() async {
    // Show confirmation dialog
    final confirmed = await _showConfirmationDialog(
      'Apakah anda yakin ingin melakukan pembayaran untuk order ini?',
    );

    if (!confirmed) return;

    final outletId = await _outletLocalDatasource.getActiveOutletId();
    if (outletId == null) {
      _showErrorDialog('Outlet tidak ditemukan. Pilih outlet terlebih dahulu.');
      return;
    }

    // Create OrderDetail object for payment page
    final orderDetail = OrderDetail(
      serviceName: widget.order.items.isNotEmpty
          ? widget.order.items.first.name ?? 'Layanan Laundry'
          : 'Layanan Laundry',
      quantity: widget.order.items.length.toString(),
      invoice: widget.order.invoiceNo,
      notes: widget.order.notes ?? '',
      perfume: 'Default',
      orderDate: _formatDateTime(widget.order.checkinAt),
      estimatedFinish: widget.order.etaAt != null
          ? _formatDateTime(widget.order.etaAt!)
          : '-',
      paymentStatus: widget.order.paymentStatus,
      processStatus: widget.order.status,
      totalPrice: double.parse(widget.order.total).toInt(),
    );

    if (!mounted) return;

    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PaymentPage(
          orderDetail: orderDetail,
          order: widget.order,
          outletId: outletId,
        ),
      ),
    );

    // If payment was successful, navigate back to home
    if (result == true && mounted) {
      Navigator.of(context).popUntil((route) => route.isFirst);
    }
  }

  Future<bool> _showConfirmationDialog(String message) async {
    return await showDialog<bool>(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext context) {
            return AlertDialog(
              title: const Text('Konfirmasi'),
              content: Text(message),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: const Text('Batal'),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  child: const Text('Ya'),
                ),
              ],
            );
          },
        ) ??
        false;
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Error'),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  void _showSuccessDialog(String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Sukses'),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                // Navigate back to home
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _authService.dispose();
    _orderService.dispose();
    super.dispose();
  }
}
