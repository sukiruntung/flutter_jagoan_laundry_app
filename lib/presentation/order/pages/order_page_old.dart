import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/colors.dart';
import '../../../data/model/transaction_model.dart';
import 'order_detail_page.dart';
import '../../../core/components/custom_appbar.dart';

class OrderPageOld extends StatefulWidget {
  const OrderPageOld({super.key});

  @override
  State<OrderPageOld> createState() => _OrderPageOldState();
}

class _OrderPageOldState extends State<OrderPageOld> with TickerProviderStateMixin {
  late TabController _tabController;
  List<Transaction> allOrders = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
    _loadMockData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _loadMockData() {
    // Mock data dari JSON response yang diberikan
    final mockData = {
      "success": true,
      "message": "Daftar pesanan berhasil diambil",
      "data": {
        "data": [
          {
            "id": 15,
            "outlet_id": 1,
            "customer_id": 1,
            "invoice_no": "JL-2509090004",
            "status": "ANTRIAN",
            "payment_status": "UNPAID",
            "payment_method_id": null,
            "perfume_id": null,
            "discount_id": null,
            "discount_value_snapshot": "0.00",
            "subtotal": "35000.00",
            "total": "35000.00",
            "notes": null,
            "checkin_at": "2025-09-09T16:14:37.000000Z",
            "eta_at": "2025-09-10T16:14:37.000000Z",
            "finished_at": null,
            "canceled_at": null,
            "collected_at": null,
            "items": [
              {
                "id": 4,
                "service_variant_id": 1,
                "name": null,
                "unit": null,
                "qty": "5.00",
                "price_per_unit_snapshot": "7000.00",
                "line_total": "35000.00",
                "note": null,
              },
            ],
          },
          {
            "id": 14,
            "outlet_id": 1,
            "customer_id": 1,
            "invoice_no": "JL-2509090003",
            "status": "ANTRIAN",
            "payment_status": "UNPAID",
            "payment_method_id": null,
            "perfume_id": null,
            "discount_id": null,
            "discount_value_snapshot": "0.00",
            "subtotal": "35000.00",
            "total": "35000.00",
            "notes": null,
            "checkin_at": "2025-09-09T16:14:33.000000Z",
            "eta_at": "2025-09-10T16:14:33.000000Z",
            "finished_at": null,
            "canceled_at": null,
            "collected_at": null,
            "items": [
              {
                "id": 3,
                "service_variant_id": 1,
                "name": null,
                "unit": null,
                "qty": "5.00",
                "price_per_unit_snapshot": "7000.00",
                "line_total": "35000.00",
                "note": null,
              },
            ],
          },
          {
            "id": 8,
            "outlet_id": 1,
            "customer_id": 1,
            "invoice_no": "JL-TEST-UNDERPAY",
            "status": "PROSES",
            "payment_status": "PAID",
            "payment_method_id": null,
            "perfume_id": null,
            "discount_id": null,
            "discount_value_snapshot": "0.00",
            "subtotal": "25000.00",
            "total": "25000.00",
            "notes": null,
            "checkin_at": "2025-09-09T16:11:21.000000Z",
            "eta_at": null,
            "finished_at": null,
            "canceled_at": null,
            "collected_at": null,
            "items": [],
          },
          {
            "id": 7,
            "outlet_id": 1,
            "customer_id": 1,
            "invoice_no": "JL-2509090002",
            "status": "PROSES",
            "payment_status": "PAID",
            "payment_method_id": null,
            "perfume_id": null,
            "discount_id": null,
            "discount_value_snapshot": "0.00",
            "subtotal": "35000.00",
            "total": "35000.00",
            "notes": null,
            "checkin_at": "2025-09-09T16:05:29.000000Z",
            "eta_at": "2025-09-10T16:05:29.000000Z",
            "finished_at": null,
            "canceled_at": null,
            "collected_at": null,
            "items": [
              {
                "id": 2,
                "service_variant_id": 1,
                "name": null,
                "unit": null,
                "qty": "5.00",
                "price_per_unit_snapshot": "7000.00",
                "line_total": "35000.00",
                "note": null,
              },
            ],
          },
          {
            "id": 1,
            "outlet_id": 1,
            "customer_id": 1,
            "invoice_no": "JL-2509090001",
            "status": "SIAP_DIAMBIL",
            "payment_status": "PAID",
            "payment_method_id": null,
            "perfume_id": null,
            "discount_id": null,
            "discount_value_snapshot": "0.00",
            "subtotal": "14000.00",
            "total": "14000.00",
            "notes": null,
            "checkin_at": "2025-09-09T15:46:37.000000Z",
            "eta_at": null,
            "finished_at": null,
            "canceled_at": null,
            "collected_at": null,
            "items": [
              {
                "id": 1,
                "service_variant_id": 1,
                "name": null,
                "unit": null,
                "qty": "2.00",
                "price_per_unit_snapshot": "7000.00",
                "line_total": "14000.00",
                "note": null,
              },
            ],
          },
        ],
        "links": {
          "first": "http://127.0.0.1:8000/api/v1/outlets/1/orders?page=1",
          "last": "http://127.0.0.1:8000/api/v1/outlets/1/orders?page=1",
          "prev": null,
          "next": null,
        },
        "meta": {
          "current_page": 1,
          "from": 1,
          "last_page": 1,
          "links": [],
          "path": "http://127.0.0.1:8000/api/v1/outlets/1/orders",
          "per_page": 15,
          "to": 5,
          "total": 5,
        },
      },
      "errors": null,
      "meta": null,
    };

    final response = TransactionResponse.fromJson(mockData);
    setState(() {
      allOrders = response.data.data;
    });
  }

  List<Transaction> _getFilteredOrders(String status) {
    if (status == 'SEMUA') {
      return allOrders;
    }
    return allOrders.where((order) => order.status == status).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F7),
      appBar: const CustomAppBar(title: 'Manajemen Pesanan'),
      body: Column(
        children: [
          // TabBar container to match white header style
          Container(
            margin: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withValues(alpha: 0.08),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: TabBar(
              controller: _tabController,
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              padding: EdgeInsets.zero,
              indicatorColor: AppColors.primary,
              dividerColor: Colors.transparent,
              indicatorWeight: 2.0,
              labelColor: AppColors.primary,
              unselectedLabelColor: AppColors.grey,
              labelStyle: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
              unselectedLabelStyle: const TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
              labelPadding: const EdgeInsets.symmetric(horizontal: 12),
              tabs: [
                Tab(text: 'Semua (${allOrders.length})'),
                Tab(text: 'Antrian (${_getFilteredOrders('ANTRIAN').length})'),
                Tab(text: 'Proses (${_getFilteredOrders('PROSES').length})'),
                Tab(
                  text:
                      'Siap Diambil (${_getFilteredOrders('SIAP_DIAMBIL').length})',
                ),
                Tab(text: 'Selesai (${_getFilteredOrders('SELESAI').length})'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildOrderList(_getFilteredOrders('SEMUA')),
                _buildOrderList(_getFilteredOrders('ANTRIAN')),
                _buildOrderList(_getFilteredOrders('PROSES')),
                _buildOrderList(_getFilteredOrders('SIAP_DIAMBIL')),
                _buildOrderList(_getFilteredOrders('SELESAI')),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderList(List<Transaction> orders) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (orders.isEmpty) {
      return _buildEmptyState();
    }

    return RefreshIndicator(
      onRefresh: () async {
        setState(() {
          isLoading = true;
        });

        await Future.delayed(const Duration(seconds: 1));

        setState(() {
          isLoading = false;
        });
      },
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: orders.length,
        itemBuilder: (context, index) {
          return _buildOrderCard(orders[index]);
        },
      ),
    );
  }

  Widget _buildOrderCard(Transaction order) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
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
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => OrderDetailPage(order: order),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            order.invoiceNo,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'ID: ${order.id} • Customer: ${order.customerId}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        _buildStatusChip(order.status),
                        const SizedBox(height: 4),
                        _buildPaymentStatusChip(order.paymentStatus),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Icon(Icons.access_time, size: 14, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(
                      'Check-in: ${DateFormat('dd MMM yyyy, HH:mm').format(order.checkinAt)}',
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
                if (order.etaAt != null) ...[
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.schedule, size: 14, color: Colors.orange),
                      const SizedBox(width: 4),
                      Text(
                        'ETA: ${DateFormat('dd MMM yyyy, HH:mm').format(order.etaAt!)}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.orange,
                        ),
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Items: ${order.items.length}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                          if (order.items.isNotEmpty) ...[
                            const SizedBox(height: 2),
                            Text(
                              order.items
                                  .map((item) => '${item.qty} unit')
                                  .join(', '),
                              style: const TextStyle(
                                fontSize: 11,
                                color: Colors.grey,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text(
                          'Total:',
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                        Text(
                          _formatCurrency(double.parse(order.total)),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    if (order.status == 'ANTRIAN') ...[
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _updateOrderStatus(order, 'PROSES'),
                          icon: const Icon(Icons.play_arrow, size: 16),
                          label: const Text('Mulai Proses'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.primary,
                            side: BorderSide(color: AppColors.primary),
                            padding: const EdgeInsets.symmetric(vertical: 8),
                          ),
                        ),
                      ),
                    ],
                    if (order.status == 'PROSES') ...[
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () =>
                              _updateOrderStatus(order, 'SIAP_DIAMBIL'),
                          icon: const Icon(Icons.check, size: 16),
                          label: const Text('Selesai'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 8),
                          ),
                        ),
                      ),
                    ],
                    if (order.status == 'SIAP_DIAMBIL') ...[
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _updateOrderStatus(order, 'SELESAI'),
                          icon: const Icon(
                            Icons.assignment_turned_in,
                            size: 16,
                          ),
                          label: const Text('Diambil'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 8),
                          ),
                        ),
                      ),
                    ],
                    if (order.paymentStatus == 'UNPAID' &&
                        order.status != 'SELESAI') ...[
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _processPayment(order),
                          icon: const Icon(Icons.payment, size: 16),
                          label: const Text('Bayar'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.red,
                            side: const BorderSide(color: Colors.red),
                            padding: const EdgeInsets.symmetric(vertical: 8),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.receipt_long_outlined,
              size: 64,
              color: Colors.grey.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 16),
            const Text(
              'Tidak ada pesanan',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Pesanan akan muncul di sini setelah ada yang masuk',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ],
        ),
      ),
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
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        displayStatus,
        style: TextStyle(
          fontSize: 9,
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  void _updateOrderStatus(Transaction order, String newStatus) {
    setState(() {
      final index = allOrders.indexWhere((o) => o.id == order.id);
      if (index != -1) {
        // Update status in the list
        // Note: In real app, this would be done via API call
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Status pesanan ${order.invoiceNo} diubah menjadi $newStatus',
        ),
        backgroundColor: AppColors.primary,
      ),
    );
  }

  void _processPayment(Transaction order) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Proses pembayaran untuk ${order.invoiceNo}'),
        backgroundColor: AppColors.primary,
      ),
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
