import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/colors.dart';
import '../../../core/utils/whatsapp_launcher.dart';
import '../../../data/model/order_response_model.dart';
import '../../../data/model/transaction_model.dart';
import 'order_detail_page.dart';
import '../../../core/components/custom_appbar.dart';
import '../bloc/order_list_bloc.dart';
import '../bloc/order_list_event.dart';
import '../bloc/order_list_state.dart';
import '../../../data/datasource/outlet_local_datasource.dart';
import '../../../data/service/auth_service.dart';
import '../../../data/service/order_service.dart';
import '../../../data/service/order_list_service.dart';
import '../../home/pages/payment_page.dart';
import '../../home/pages/order_detail_page.dart' as home_order;

class OrderPage extends StatefulWidget {
  const OrderPage({super.key});

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  late TabController _tabController;
  final OutletLocalDatasource _outletLocalDatasource = OutletLocalDatasource();
  final AuthService _authService = AuthService();
  final OrderService _orderService = OrderService();
  final OrderListService _orderListService = OrderListService();
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  Timer? _searchDebounce;
  int? _outletId;
  bool _isLoading = false;
  bool _isSearchMode = false;
  bool _isLoadingMore = false;
  List<Order> _searchResults = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
    _tabController.addListener(_onTabChanged);
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addObserver(this);
    _loadOutletData();
  }

  @override
  void dispose() {
    _tabController.removeListener(_onTabChanged);
    _tabController.dispose();
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    WidgetsBinding.instance.removeObserver(this);
    _searchController.dispose();
    _searchDebounce?.cancel();
    _authService.dispose();
    _orderService.dispose();
    _orderListService.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.resumed) {
      // Refresh orders when returning to this page
      _fetchOrders();
    }
  }

  Future<void> _loadOutletData() async {
    final result = await _outletLocalDatasource.getActiveOutlet();
    result.fold((error) => null, (outlet) {
      if (outlet != null) {
        _outletId = outlet.id;
        _fetchOrders();
      }
    });
  }

  void _onTabChanged() {
    // Fixed: No need to refetch data on tab change since we always have all orders
    // This prevents tab counts from becoming inconsistent when switching between tabs
    // The UI will automatically filter and display the correct data for the selected tab
  }

  void _onScroll() {
    if (_isSearchMode) return;
    if (_isLoadingMore) return;

    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;
    final delta = 200.0;

    if (maxScroll - currentScroll <= delta) {
      final state = context.read<OrderListBloc>().state;
      if (state.hasMore && !state.isLoading) {
        setState(() {
          _isLoadingMore = true;
        });

        _loadMoreOrders();
      }
    }
  }

  void _fetchOrders() {
    if (_outletId == null) return;

    // If in search mode, don't use regular fetch
    if (_isSearchMode) return;

    // Always fetch ALL orders to maintain accurate counts across tabs
    // Client-side filtering will handle showing the correct orders per tab
    context.read<OrderListBloc>().add(
      OrderListEvent.fetch(
        outletId: _outletId!,
        tab: 'ALL', // Don't filter on server-side, get all orders
        page: 1,
        showLoading: true,
        reset: true,
      ),
    );
  }

  void _loadMoreOrders() {
    if (_outletId == null) return;
    // if (_isLoadingMore) return;

    final state = context.read<OrderListBloc>().state;
    if (!state.hasMore) return;

    final nextPage = (state.meta?.currentPage ?? 1) + 1;

    context.read<OrderListBloc>().add(
      OrderListEvent.fetch(
        outletId: _outletId!,
        tab: 'ALL',
        page: nextPage,
        showLoading: false,
        reset: false,
      ),
    );
  }

  void _onSearchChanged(String query) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 500), () {
      if (query.trim().isEmpty) {
        setState(() {
          _isSearchMode = false;
          _searchResults = [];
        });
        _fetchOrders();
      } else {
        _performSearch(query.trim());
      }
    });
  }

  Future<void> _performSearch(String query) async {
    if (_outletId == null) return;

    setState(() {
      _isSearchMode = true;
      _isLoading = true;
    });

    final token = await _authService.getAuthToken();
    if (token == null || token.isEmpty) {
      setState(() {
        _isLoading = false;
      });
      return;
    }

    final result = await _orderListService.searchOrders(
      token: token,
      outletId: _outletId!,
      query: query,
    );

    result.fold(
      (error) {
        setState(() {
          _isLoading = false;
          _searchResults = [];
        });
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error searching: $error'),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      (orderResponse) {
        setState(() {
          _isLoading = false;
          _searchResults = orderResponse.data.data;
        });
      },
    );
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() {
      _isSearchMode = false;
      _searchResults = [];
    });
    _fetchOrders();
  }

  List<Order> _getFilteredOrders(List<Order> allOrders, String status) {
    print('Filtering orders for status: $status');
    if (status == 'SEMUA') {
      return allOrders;
    }
    print('All Orders Count: ${allOrders.length}');
    return allOrders.where((order) => order.status == status).toList();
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F7),
      appBar: CustomAppBar(
        title: 'Manajemen Pesanan',
        onBackPressed: () {
          Navigator.of(
            context,
          ).pushNamedAndRemoveUntil('/home', (route) => false);
        },
      ),
      body: BlocBuilder<OrderListBloc, OrderListState>(
        builder: (context, state) {
          return Column(
            children: [
              // Search Bar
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
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.search, color: AppColors.grey, size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          decoration: const InputDecoration(
                            hintText:
                                'Cari pesanan (nama customer, invoice, dll)',
                            border: InputBorder.none,
                            hintStyle: TextStyle(
                              color: AppColors.grey,
                              fontSize: 14,
                            ),
                          ),
                          style: const TextStyle(fontSize: 14),
                          onChanged: _onSearchChanged,
                        ),
                      ),
                      if (_isSearchMode) ...[
                        const SizedBox(width: 8),
                        IconButton(
                          onPressed: _clearSearch,
                          icon: const Icon(Icons.clear, size: 20),
                          color: AppColors.grey,
                          constraints: const BoxConstraints(
                            minWidth: 32,
                            minHeight: 32,
                          ),
                          padding: EdgeInsets.zero,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              // TabBar container to match white header style
              if (!_isSearchMode)
                Container(
                  margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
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
                      Tab(text: 'Semua (${state.orders.length})'),
                      Tab(
                        text:
                            'Antrian (${_getFilteredOrders(state.orders, 'ANTRIAN').length})',
                      ),
                      Tab(
                        text:
                            'Proses (${_getFilteredOrders(state.orders, 'PROSES').length})',
                      ),
                      Tab(
                        text:
                            'Siap Diambil (${_getFilteredOrders(state.orders, 'SIAP_DIAMBIL').length})',
                      ),
                      Tab(
                        text:
                            'Selesai (${_getFilteredOrders(state.orders, 'SELESAI').length})',
                      ),
                    ],
                  ),
                ),
              Expanded(
                child: _isSearchMode
                    ? _buildOrderList(_searchResults, _isLoading, null)
                    : TabBarView(
                        controller: _tabController,
                        children: [
                          _buildOrderList(
                            _getFilteredOrders(state.orders, 'SEMUA'),
                            state.isLoading,
                            state.error,
                          ),
                          _buildOrderList(
                            _getFilteredOrders(state.orders, 'ANTRIAN'),
                            state.isLoading,
                            state.error,
                          ),
                          _buildOrderList(
                            _getFilteredOrders(state.orders, 'PROSES'),
                            state.isLoading,
                            state.error,
                          ),
                          _buildOrderList(
                            _getFilteredOrders(state.orders, 'SIAP_DIAMBIL'),
                            state.isLoading,
                            state.error,
                          ),
                          _buildOrderList(
                            _getFilteredOrders(state.orders, 'SELESAI'),
                            state.isLoading,
                            state.error,
                          ),
                        ],
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildOrderList(List<Order> orders, bool isLoading, String? error) {
    if (isLoading && orders.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (error != null && orders.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline,
                size: 64,
                color: Colors.red.withValues(alpha: 0.5),
              ),
              const SizedBox(height: 16),
              const Text(
                'Terjadi Kesalahan',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                error,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _fetchOrders,
                child: const Text('Coba Lagi'),
              ),
            ],
          ),
        ),
      );
    }

    if (orders.isEmpty) {
      return _buildEmptyState();
    }

    return BlocListener<OrderListBloc, OrderListState>(
      listener: (context, state) {
        // Ketika bloc sudah selesai loading (isLoading = false)
        if (!state.isLoading) {
          setState(() {
            _isLoadingMore = false;
          });
        }
      },
      child: BlocBuilder<OrderListBloc, OrderListState>(
        builder: (context, state) {
          return RefreshIndicator(
            onRefresh: () async {
              _fetchOrders();
            },
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount:
                  orders.length + (_isSearchMode ? 0 : (state.hasMore ? 1 : 0)),
              itemBuilder: (context, index) {
                if (index >= orders.length) {
                  return const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }

                debugPrint('Orders: ${orders.length}');
                debugPrint('Has more: ${state.hasMore}');
                debugPrint('Next meta: ${state.meta}');

                return _buildOrderCard(orders[index]);
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildOrderCard(Order order) {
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
                builder: (context) =>
                    OrderDetailPage(order: _convertOrderToTransaction(order)),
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
                            'Customer: ${order.customer?.name ?? 'ID ${order.customerId}'}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                          if (order.customer?.phone != null &&
                              order.customer!.phone.isNotEmpty) ...[
                            const SizedBox(height: 2),
                            Text(
                              '📱 ${order.customer!.phone}',
                              style: const TextStyle(
                                fontSize: 11,
                                color: Colors.grey,
                              ),
                            ),
                          ],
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
                      'Check-in: ${DateFormat('dd MMM yyyy, HH:mm').format(DateTime.parse(order.checkinAt))}',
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
                        'ETA: ${DateFormat('dd MMM yyyy, HH:mm').format(DateTime.parse(order.etaAt!))}',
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
                    // WhatsApp Icon
                    IconButton(
                      onPressed:
                          (order.customer?.phone != null &&
                              order.customer!.phone.isNotEmpty)
                          ? () => _sendWhatsAppMessage(order)
                          : null,
                      icon: Icon(
                        Icons.message,
                        color:
                            (order.customer?.phone != null &&
                                order.customer!.phone.isNotEmpty)
                            ? Colors.green
                            : Colors.grey,
                        size: 20,
                      ),
                      tooltip:
                          (order.customer?.phone != null &&
                              order.customer!.phone.isNotEmpty)
                          ? 'Kirim pesan WhatsApp'
                          : 'Nomor telepon tidak tersedia',
                      padding: EdgeInsets.zero,
                      constraints: BoxConstraints(minWidth: 32, minHeight: 32),
                    ),
                    const SizedBox(width: 8),
                    if (order.status == 'ANTRIAN') ...[
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _isLoading
                              ? null
                              : () => _updateOrderStatus(order, 'PROSES'),
                          icon: _isLoading
                              ? const SizedBox(
                                  height: 16,
                                  width: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.play_arrow, size: 16),
                          label: const Text('Proses'),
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
                          onPressed: _isLoading
                              ? null
                              : () => _updateOrderStatus(order, 'SIAP_DIAMBIL'),
                          icon: _isLoading
                              ? const SizedBox(
                                  height: 16,
                                  width: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white,
                                    ),
                                  ),
                                )
                              : const Icon(Icons.check, size: 16),
                          label: const Text('Siap Diambil'),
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
                          onPressed: _isLoading
                              ? null
                              : () => _updateOrderStatus(order, 'SELESAI'),
                          icon: _isLoading
                              ? const SizedBox(
                                  height: 16,
                                  width: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white,
                                    ),
                                  ),
                                )
                              : const Icon(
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
                    if (order.paymentStatus != 'PAID' &&
                        order.paymentStatus != 'LUNAS' &&
                        order.status != 'SELESAI') ...[
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _isLoading
                              ? null
                              : () => _processPayment(order),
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

  Future<void> _updateOrderStatus(Order order, String newStatus) async {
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

      if (_outletId == null) {
        _showErrorDialog(
          'Outlet tidak ditemukan. Pilih outlet terlebih dahulu.',
        );
        return;
      }

      final result = await _orderService.updateOrderStatus(
        token: token,
        outletId: _outletId!,
        orderId: order.id,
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
          // Refresh the orders list
          _fetchOrders();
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

  Future<void> _processPayment(Order order) async {
    // Show confirmation dialog
    final confirmed = await _showConfirmationDialog(
      'Apakah anda yakin ingin melakukan pembayaran untuk order ini?',
    );

    if (!confirmed) return;

    if (_outletId == null) {
      _showErrorDialog('Outlet tidak ditemukan. Pilih outlet terlebih dahulu.');
      return;
    }

    // Create OrderDetail object for payment page
    final orderDetail = home_order.OrderDetail(
      serviceName: order.items.isNotEmpty
          ? order.items.first.name ?? 'Layanan Laundry'
          : 'Layanan Laundry',
      quantity: order.items.length.toString(),
      invoice: order.invoiceNo,
      notes: order.notes ?? '',
      perfume: 'Default',
      orderDate: _formatDateTime(order.checkinAt),
      estimatedFinish: order.etaAt != null
          ? _formatDateTime(order.etaAt!)
          : '-',
      paymentStatus: order.paymentStatus,
      processStatus: order.status,
      totalPrice: double.parse(order.total).toInt(),
    );

    if (!mounted) return;

    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PaymentPage(
          orderDetail: orderDetail,
          order: order,
          outletId: _outletId!,
        ),
      ),
    );

    // If payment was successful (returns updated order or true), refresh orders
    if (result != null && mounted) {
      // Add small delay to ensure API has processed the payment
      await Future.delayed(const Duration(milliseconds: 500));
      _fetchOrders();
    }
  }

  String _getStatusLabel(String status) {
    switch (status.toUpperCase()) {
      case 'ANTRIAN':
        return 'Antrian';
      case 'PROSES':
        return 'Proses';
      case 'SIAP_DIAMBIL':
      case 'SIAP':
        return 'Siap Diambil';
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

  String _generateWhatsAppMessage(Order order) {
    final statusMessage = {
      'ANTRIAN': 'sudah masuk antrian',
      'PROSES': 'sedang diproses',
      'SIAP_DIAMBIL': 'sudah siap diambil',
      'SELESAI': 'sudah selesai',
    };

    final message = statusMessage[order.status] ?? 'telah diperbarui';
    final customerName = order.customer?.name ?? 'Customer';
    final itemsList = order.items
        .map(
          (item) =>
              '- ${item.name ?? 'Layanan'} (${item.qty} ${item.unit ?? 'unit'})',
        )
        .join('\n');
    final totalFormatted = _formatCurrency(double.parse(order.total));
    final orderDate = _formatDateTime(order.checkinAt);
    final etaText = order.etaAt != null
        ? _formatDateTime(order.etaAt!)
        : 'Belum ditentukan';

    return '''
Halo $customerName, saya dari Laundry Jagoan, pesanan Anda $message.

Detail Pesanan:
📄 Invoice: ${order.invoiceNo}
📅 Tanggal Masuk: $orderDate
⏰ Estimasi Selesai: $etaText
📋 Layanan:
$itemsList
💰 Total: $totalFormatted
📊 Status Pembayaran: ${order.paymentStatus == 'PAID' || order.paymentStatus == 'LUNAS' ? 'Lunas' : 'Belum Bayar'}

Terima kasih telah mempercayakan cucian Anda kepada kami! 🙏
''';
  }

  Future<void> _sendWhatsAppMessage(Order order) async {
    if (order.customer?.phone == null || order.customer!.phone.isEmpty) {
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

    final message = _generateWhatsAppMessage(order);

    await WhatsAppLauncher.sendMessage(
      phoneNumber: order.customer!.phone,
      message: message,
      context: context,
    );
  }
}
