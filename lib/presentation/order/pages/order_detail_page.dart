import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/colors.dart';
import '../../../data/model/transaction_model.dart';
import '../../../data/model/order_response_model.dart';
import '../../order_detail/bloc/order_detail_bloc.dart';
import '../../order_detail/bloc/order_detail_event.dart';
import '../../order_detail/bloc/order_detail_state.dart';
import '../../../data/datasource/outlet_local_datasource.dart';
import '../../home/pages/payment_page.dart';
import '../../home/pages/order_detail_page.dart' as home_order;

class OrderDetailPage extends StatefulWidget {
  final Transaction order;

  const OrderDetailPage({super.key, required this.order});

  @override
  State<OrderDetailPage> createState() => _OrderDetailPageState();
}

class _OrderDetailPageState extends State<OrderDetailPage>
    with WidgetsBindingObserver {
  Transaction? _currentOrder;
  final OutletLocalDatasource _outletLocalDatasource = OutletLocalDatasource();

  @override
  void initState() {
    super.initState();
    _currentOrder = widget.order;
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.resumed) {
      // Force refresh when returning to this page
      setState(() {
        // This will trigger a rebuild with the current order data
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F7),
      appBar: AppBar(
        title: const Text(
          'Detail Pesanan',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onSelected: (value) => _handleMenuAction(value),
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'edit',
                child: Row(
                  children: [
                    Icon(Icons.edit, size: 18),
                    SizedBox(width: 8),
                    Text('Edit Pesanan'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'print',
                child: Row(
                  children: [
                    Icon(Icons.print, size: 18),
                    SizedBox(width: 8),
                    Text('Print Invoice'),
                  ],
                ),
              ),
              if ((_currentOrder ?? widget.order).status != 'DIBATALKAN')
                const PopupMenuItem(
                  value: 'cancel',
                  child: Row(
                    children: [
                      Icon(Icons.cancel, size: 18, color: Colors.red),
                      SizedBox(width: 8),
                      Text(
                        'Batalkan Pesanan',
                        style: TextStyle(color: Colors.red),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Card
            _buildHeaderCard(),
            const SizedBox(height: 16),

            // Customer Info Card
            _buildCustomerInfoCard(),
            const SizedBox(height: 16),

            // Items Card
            _buildItemsCard(),
            const SizedBox(height: 16),

            // Payment Summary Card
            _buildPaymentSummaryCard(),
            const SizedBox(height: 16),

            // Timeline Card
            _buildTimelineCard(),
            const SizedBox(height: 16),

            // Action Buttons
            BlocConsumer<OrderDetailBloc, OrderDetailState>(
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
                      content: Text('Status pesanan berhasil diubah'),
                      backgroundColor: Colors.green,
                    ),
                  );
                  // Update local order detail with new data
                  if (state.order != null) {
                    setState(() {
                      _currentOrder = _convertOrderToTransaction(state.order!);
                    });
                  }
                }
              },
              builder: (context, state) {
                return _buildActionButtons(state);
              },
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Transaction _convertOrderToTransaction(Order order) {
    return Transaction(
      id: order.id,
      outletId: order.outletId,
      customerId: order.customerId,
      invoiceNo: order.invoiceNo,
      status: order.status,
      paymentStatus: order.paymentStatus,
      paymentMethodId: order.paymentMethodId,
      perfumeId: order.perfumeId,
      discountId: order.discountId,
      discountValueSnapshot: order.discountValueSnapshot,
      subtotal: order.subtotal,
      total: order.total,
      notes: order.notes,
      checkinAt: DateTime.parse(order.checkinAt),
      etaAt: order.etaAt != null ? DateTime.parse(order.etaAt!) : null,
      finishedAt: order.finishedAt != null
          ? DateTime.parse(order.finishedAt!)
          : null,
      canceledAt: order.canceledAt != null
          ? DateTime.parse(order.canceledAt!)
          : null,
      collectedAt: order.collectedAt != null
          ? DateTime.parse(order.collectedAt!)
          : null,
      items: order.items
          .map(
            (item) => TransactionItem(
              id: item.id,
              serviceVariantId: item.serviceVariantId,
              name: item.name,
              unit: item.unit,
              qty: item.qty,
              pricePerUnitSnapshot: item.pricePerUnitSnapshot,
              lineTotal: item.lineTotal,
              note: item.note,
            ),
          )
          .toList(),
    );
  }

  Widget _buildHeaderCard() {
    final currentOrder = _currentOrder ?? widget.order;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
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
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.receipt_long,
                  color: AppColors.primary,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      currentOrder.invoiceNo,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'ID: ${currentOrder.id}',
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _buildStatusChip(currentOrder.status),
                  const SizedBox(height: 8),
                  _buildPaymentStatusChip(currentOrder.paymentStatus),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Divider(color: Colors.grey.withValues(alpha: 0.2)),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildInfoItem(
                  'Check-in',
                  DateFormat(
                    'dd MMM yyyy\nHH:mm',
                  ).format(widget.order.checkinAt),
                  Icons.login,
                ),
              ),
              if (widget.order.etaAt != null)
                Expanded(
                  child: _buildInfoItem(
                    'Estimasi Selesai',
                    DateFormat(
                      'dd MMM yyyy\nHH:mm',
                    ).format(widget.order.etaAt!),
                    Icons.schedule,
                  ),
                ),
              Expanded(
                child: _buildInfoItem(
                  'Total',
                  _formatCurrency(double.parse(widget.order.total)),
                  Icons.monetization_on,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerInfoCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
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
              Icon(Icons.person, color: AppColors.primary, size: 20),
              const SizedBox(width: 8),
              Text(
                'Informasi Pelanggan',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Center(
                  child: Text(
                    'C',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Customer ID: ${(_currentOrder ?? widget.order).customerId}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Outlet ID: ${(_currentOrder ?? widget.order).outletId}',
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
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

  Widget _buildItemsCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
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
              Icon(Icons.list_alt, color: AppColors.primary, size: 20),
              const SizedBox(width: 8),
              Text(
                'Item Pesanan',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${widget.order.items.length} item',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (widget.order.items.isEmpty)
            Container(
              padding: const EdgeInsets.all(24),
              child: Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.inbox_outlined,
                      size: 48,
                      color: Colors.grey.withValues(alpha: 0.5),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Tidak ada item',
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                  ],
                ),
              ),
            )
          else
            ...widget.order.items.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              return Column(
                children: [
                  _buildItemRow(item, index + 1),
                  if (index < widget.order.items.length - 1)
                    Divider(
                      color: Colors.grey.withValues(alpha: 0.2),
                      height: 24,
                    ),
                ],
              );
            }),
        ],
      ),
    );
  }

  Widget _buildItemRow(TransactionItem item, int index) {
    return Row(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: Colors.grey.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Center(
            child: Text(
              '$index',
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.name ?? 'Service Item',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Text(
                    'Qty: ${item.qty}',
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  if (item.unit != null) ...[
                    const Text(' • ', style: TextStyle(color: Colors.grey)),
                    Text(
                      'Unit: ${item.unit}',
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              _formatCurrency(double.parse(item.pricePerUnitSnapshot)),
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 4),
            Text(
              _formatCurrency(double.parse(item.lineTotal)),
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPaymentSummaryCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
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
              Icon(Icons.payment, color: AppColors.primary, size: 20),
              const SizedBox(width: 8),
              Text(
                'Ringkasan Pembayaran',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildPaymentRow('Subtotal', widget.order.subtotal),
          const SizedBox(height: 8),
          if (double.parse(widget.order.discountValueSnapshot) > 0) ...[
            _buildPaymentRow(
              'Diskon',
              '-${widget.order.discountValueSnapshot}',
              isDiscount: true,
            ),
            const SizedBox(height: 8),
          ],
          Divider(color: Colors.grey.withValues(alpha: 0.2)),
          const SizedBox(height: 8),
          Row(
            children: [
              const Text(
                'Total',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              Text(
                _formatCurrency(double.parse(widget.order.total)),
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          if (widget.order.notes != null) ...[
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Catatan:',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.order.notes!,
                    style: const TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTimelineCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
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
              Icon(Icons.timeline, color: AppColors.primary, size: 20),
              const SizedBox(width: 8),
              Text(
                'Timeline Pesanan',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildTimelineItem(
            'Check-in',
            DateFormat('dd MMM yyyy, HH:mm').format(widget.order.checkinAt),
            Icons.login,
            true,
          ),
          if (widget.order.etaAt != null)
            _buildTimelineItem(
              'Estimasi Selesai',
              DateFormat('dd MMM yyyy, HH:mm').format(widget.order.etaAt!),
              Icons.schedule,
              false,
            ),
          if (widget.order.finishedAt != null)
            _buildTimelineItem(
              'Selesai',
              DateFormat('dd MMM yyyy, HH:mm').format(widget.order.finishedAt!),
              Icons.check_circle,
              true,
            ),
          if (widget.order.collectedAt != null)
            _buildTimelineItem(
              'Diambil',
              DateFormat(
                'dd MMM yyyy, HH:mm',
              ).format(widget.order.collectedAt!),
              Icons.assignment_turned_in,
              true,
            ),
          if (widget.order.canceledAt != null)
            _buildTimelineItem(
              'Dibatalkan',
              DateFormat('dd MMM yyyy, HH:mm').format(widget.order.canceledAt!),
              Icons.cancel,
              true,
              isError: true,
            ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(OrderDetailState state) {
    final currentOrder = _currentOrder ?? widget.order;

    return Column(
      children: [
        if (currentOrder.status == 'ANTRIAN') ...[
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: state.isUpdatingStatus
                  ? null
                  : () => _showConfirmationDialog('PROSES', 'Proses Pesanan'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: state.isUpdatingStatus && currentOrder.status == 'ANTRIAN'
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
                        const Icon(Icons.play_arrow),
                        const SizedBox(width: 8),
                        const Text('Proses'),
                      ],
                    ),
            ),
          ),
        ],
        if (currentOrder.status == 'PROSES') ...[
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: state.isUpdatingStatus
                  ? null
                  : () =>
                        _showConfirmationDialog('SIAP_DIAMBIL', 'Siap Diambil'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: state.isUpdatingStatus && currentOrder.status == 'PROSES'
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
                        const Icon(Icons.check),
                        const SizedBox(width: 8),
                        const Text('Siap Diambil'),
                      ],
                    ),
            ),
          ),
        ],
        if (currentOrder.status == 'SIAP_DIAMBIL') ...[
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: state.isUpdatingStatus
                  ? null
                  : () => _showConfirmationDialog('SELESAI', 'Pesanan Diambil'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child:
                  state.isUpdatingStatus &&
                      currentOrder.status == 'SIAP_DIAMBIL'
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
                        const Icon(Icons.assignment_turned_in),
                        const SizedBox(width: 8),
                        const Text('Pesanan Diambil'),
                      ],
                    ),
            ),
          ),
        ],
        if (currentOrder.paymentStatus != 'PAID' &&
            currentOrder.paymentStatus != 'LUNAS') ...[
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => _processPayment(),
              icon: const Icon(Icons.payment),
              label: const Text('Proses Pembayaran'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: BorderSide(color: AppColors.primary),
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildInfoItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: AppColors.primary, size: 20),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            color: Colors.grey,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  Widget _buildStatusChip(String status) {
    Color color;
    String displayStatus;

    switch (status) {
      case 'ANTRIAN':
        color = Colors.orange;
        displayStatus = 'Antrian';
        break;
      case 'PROSES':
        color = Colors.blue;
        displayStatus = 'Proses';
        break;
      case 'SIAP_DIAMBIL':
        color = Colors.green;
        displayStatus = 'Siap Diambil';
        break;
      case 'SELESAI':
        color = Colors.grey;
        displayStatus = 'Selesai';
        break;
      case 'DIBATALKAN':
        color = Colors.red;
        displayStatus = 'Dibatalkan';
        break;
      default:
        color = Colors.grey;
        displayStatus = status;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        displayStatus,
        style: TextStyle(
          fontSize: 10,
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildPaymentStatusChip(String paymentStatus) {
    Color color;
    String displayStatus;

    switch (paymentStatus) {
      case 'PAID':
        color = Colors.green;
        displayStatus = 'Lunas';
        break;
      case 'UNPAID':
        color = Colors.red;
        displayStatus = 'Belum Bayar';
        break;
      case 'PARTIAL':
        color = Colors.orange;
        displayStatus = 'Sebagian';
        break;
      default:
        color = Colors.grey;
        displayStatus = paymentStatus;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        displayStatus,
        style: TextStyle(
          fontSize: 10,
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildPaymentRow(
    String label,
    String amount, {
    bool isDiscount = false,
  }) {
    return Row(
      children: [
        Text(label, style: const TextStyle(fontSize: 14, color: Colors.grey)),
        const Spacer(),
        Text(
          _formatCurrency(double.parse(amount)),
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: isDiscount ? Colors.red : Colors.black,
          ),
        ),
      ],
    );
  }

  Widget _buildTimelineItem(
    String title,
    String time,
    IconData icon,
    bool isCompleted, {
    bool isError = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: isCompleted
                  ? (isError ? Colors.red : AppColors.primary)
                  : Colors.grey.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              icon,
              size: 16,
              color: isCompleted ? Colors.white : Colors.grey,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isCompleted
                        ? (isError ? Colors.red : Colors.black)
                        : Colors.grey,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 12,
                    color: isCompleted
                        ? (isError ? Colors.red : Colors.grey)
                        : Colors.grey.withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _handleMenuAction(String action) {
    switch (action) {
      case 'edit':
        _editOrder();
        break;
      case 'print':
        _printInvoice();
        break;
      case 'cancel':
        _cancelOrder();
        break;
    }
  }

  void _editOrder() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Fitur edit pesanan akan segera tersedia')),
    );
  }

  void _printInvoice() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Mencetak invoice ${widget.order.invoiceNo}'),
        backgroundColor: AppColors.primary,
      ),
    );
  }

  void _cancelOrder() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Batalkan Pesanan'),
        content: Text(
          'Apakah Anda yakin ingin membatalkan pesanan ${widget.order.invoiceNo}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _showConfirmationDialog('DIBATALKAN', 'Batalkan Pesanan');
            },
            child: const Text(
              'Ya, Batalkan',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  void _showConfirmationDialog(String newStatus, String actionName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Konfirmasi $actionName'),
        content: Text(
          'Apakah Anda yakin ingin mengubah status pesanan ini ke $newStatus?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _updateOrderStatus(newStatus);
            },
            child: const Text('Ya, Ubah Status'),
          ),
        ],
      ),
    );
  }

  void _updateOrderStatus(String newStatus) {
    // munculkan debug
    final currentOrder = _currentOrder ?? widget.order;

    context.read<OrderDetailBloc>().add(
      OrderDetailEvent.updateStatus(
        outletId: currentOrder.outletId,
        orderId: currentOrder.id,
        status: newStatus,
      ),
    );
  }

  Future<void> _processPayment() async {
    // Show confirmation dialog
    final confirmed = await _showPaymentConfirmationDialog();
    if (!confirmed) return;

    final outletId = await _outletLocalDatasource.getActiveOutletId();
    if (outletId == null) {
      _showErrorDialog('Outlet tidak ditemukan. Pilih outlet terlebih dahulu.');
      return;
    }

    final currentOrder = _currentOrder ?? widget.order;

    // Convert Transaction to Order for payment page
    final order = Order(
      id: currentOrder.id,
      outletId: currentOrder.outletId,
      customerId: currentOrder.customerId,
      invoiceNo: currentOrder.invoiceNo,
      status: currentOrder.status,
      paymentStatus: currentOrder.paymentStatus,
      paymentMethodId: currentOrder.paymentMethodId,
      perfumeId: currentOrder.perfumeId,
      discountId: currentOrder.discountId,
      discountValueSnapshot: currentOrder.discountValueSnapshot,
      subtotal: currentOrder.subtotal,
      total: currentOrder.total,
      notes: currentOrder.notes,
      checkinAt: currentOrder.checkinAt.toIso8601String(),
      etaAt: currentOrder.etaAt?.toIso8601String(),
      finishedAt: currentOrder.finishedAt?.toIso8601String(),
      canceledAt: currentOrder.canceledAt?.toIso8601String(),
      collectedAt: currentOrder.collectedAt?.toIso8601String(),
      items: currentOrder.items
          .map(
            (item) => OrderItem(
              id: item.id,
              serviceVariantId: item.serviceVariantId,
              name: item.name,
              unit: item.unit,
              qty: item.qty,
              pricePerUnitSnapshot: item.pricePerUnitSnapshot,
              lineTotal: item.lineTotal,
              note: item.note,
            ),
          )
          .toList(),
    );

    // Create OrderDetail object for payment page
    final orderDetail = home_order.OrderDetail(
      serviceName: currentOrder.items.isNotEmpty
          ? currentOrder.items.first.name ?? 'Layanan Laundry'
          : 'Layanan Laundry',
      quantity: currentOrder.items.length.toString(),
      invoice: currentOrder.invoiceNo,
      notes: currentOrder.notes ?? '',
      perfume: 'Default',
      orderDate: _formatDateTime(currentOrder.checkinAt.toIso8601String()),
      estimatedFinish: currentOrder.etaAt != null
          ? _formatDateTime(currentOrder.etaAt!.toIso8601String())
          : '-',
      paymentStatus: currentOrder.paymentStatus,
      processStatus: currentOrder.status,
      totalPrice: double.parse(currentOrder.total).toInt(),
    );

    if (!mounted) return;

    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PaymentPage(
          orderDetail: orderDetail,
          order: order,
          outletId: outletId,
        ),
      ),
    );

    // If payment was successful, refresh order detail
    if (result != null && mounted) {
      // Add small delay to ensure payment is processed
      await Future.delayed(const Duration(milliseconds: 500));

      // Update payment status locally first
      setState(() {
        final baseOrder = _currentOrder ?? widget.order;
        _currentOrder = Transaction(
          id: baseOrder.id,
          outletId: baseOrder.outletId,
          customerId: baseOrder.customerId,
          invoiceNo: baseOrder.invoiceNo,
          status: baseOrder.status,
          paymentStatus: 'PAID', // Update to PAID
          paymentMethodId: baseOrder.paymentMethodId,
          perfumeId: baseOrder.perfumeId,
          discountId: baseOrder.discountId,
          discountValueSnapshot: baseOrder.discountValueSnapshot,
          subtotal: baseOrder.subtotal,
          total: baseOrder.total,
          notes: baseOrder.notes,
          checkinAt: baseOrder.checkinAt,
          etaAt: baseOrder.etaAt,
          finishedAt: baseOrder.finishedAt,
          canceledAt: baseOrder.canceledAt,
          collectedAt: baseOrder.collectedAt,
          items: baseOrder.items,
        );
      });

      // Create updated order with PAID status
      final updatedOrder = Order(
        id: order.id,
        outletId: order.outletId,
        customerId: order.customerId,
        invoiceNo: order.invoiceNo,
        status: order.status,
        paymentStatus: 'PAID', // Update to PAID
        paymentMethodId: order.paymentMethodId,
        perfumeId: order.perfumeId,
        discountId: order.discountId,
        discountValueSnapshot: order.discountValueSnapshot,
        subtotal: order.subtotal,
        total: order.total,
        notes: order.notes,
        checkinAt: order.checkinAt,
        etaAt: order.etaAt,
        finishedAt: order.finishedAt,
        canceledAt: order.canceledAt,
        collectedAt: order.collectedAt,
        items: order.items,
      );

      if (mounted) {
        // Then reload order detail by triggering bloc event
        context.read<OrderDetailBloc>().add(
          OrderDetailEvent.loadOrder(order: updatedOrder),
        );

        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Pembayaran berhasil!'),
            backgroundColor: Colors.green,
          ),
        );
      }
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

  Future<bool> _showPaymentConfirmationDialog() async {
    return await showDialog<bool>(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext context) {
            return AlertDialog(
              title: const Text('Konfirmasi Pembayaran'),
              content: const Text(
                'Apakah anda yakin ingin melakukan pembayaran untuk order ini?',
              ),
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

  String _formatCurrency(double amount) {
    final formatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );
    return formatter.format(amount);
  }
}
