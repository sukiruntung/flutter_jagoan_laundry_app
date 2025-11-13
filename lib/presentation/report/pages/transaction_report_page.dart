import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/colors.dart';
import '../../../core/components/custom_appbar.dart';
import '../../../data/model/transaction_report_model.dart';
import '../../../data/datasource/outlet_local_datasource.dart';
import '../../../data/model/outlet_model.dart';
import '../bloc/transaction_report_bloc.dart';
import '../bloc/transaction_report_event.dart';
import '../bloc/transaction_report_state.dart';

class TransactionReportPage extends StatefulWidget {
  const TransactionReportPage({super.key});

  @override
  State<TransactionReportPage> createState() => _TransactionReportPageState();
}

class _TransactionReportPageState extends State<TransactionReportPage> {
  String selectedStatus = 'Semua';
  String selectedPaymentStatus = 'Semua';
  DateTime? startDate;
  DateTime? endDate;
  List<TransactionReportItem> transactions = [];
  bool isLoading = false;

  final OutletLocalDatasource _outletLocalDatasource = OutletLocalDatasource();
  OutletModel? _activeOutlet;

  final List<String> statusOptions = [
    'Semua',
    'ANTRIAN',
    'PROSES',
    'SIAP_DIAMBIL',
    'SELESAI',
    'DIBATALKAN',
  ];

  final List<String> paymentStatusOptions = [
    'Semua',
    'PAID',
    'UNPAID',
    'PARTIAL',
  ];

  @override
  void initState() {
    super.initState();
    _loadOutletData();
  }

  Future<void> _loadOutletData() async {
    final result = await _outletLocalDatasource.getActiveOutlet();
    result.fold(
      (error) => print('Error loading outlet: $error'),
      (outlet) {
        if (outlet != null && mounted) {
          setState(() {
            _activeOutlet = outlet;
          });
          // Load initial data without filters
          _loadTransactionReport();
        }
      },
    );
  }

  Future<void> _loadTransactionReport() async {
    if (_activeOutlet != null) {
      context.read<TransactionReportBloc>().add(
        TransactionReportFetchTransactionReport(
          outletId: _activeOutlet!.id,
        ),
      );
    } else {
      _loadOutletData();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F7),
      appBar: const CustomAppBar(title: 'Laporan Transaksi'),
      resizeToAvoidBottomInset: false,
      body: Column(
        children: [
          // Filter Section
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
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
                    Icon(Icons.filter_alt, color: AppColors.primary, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      'Filter Transaksi',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Status Filter
                LayoutBuilder(
                  builder: (context, constraints) {
                    // Use Column on small screens, Row on larger screens
                    if (constraints.maxWidth < 500) {
                      return Column(
                        children: [
                          _buildDropdownField(
                            'Status Pesanan',
                            selectedStatus,
                            statusOptions,
                            (value) {
                              setState(() {
                                selectedStatus = value!;
                              });
                            },
                          ),
                          const SizedBox(height: 12),
                          _buildDropdownField(
                            'Status Pembayaran',
                            selectedPaymentStatus,
                            paymentStatusOptions,
                            (value) {
                              setState(() {
                                selectedPaymentStatus = value!;
                              });
                            },
                          ),
                        ],
                      );
                    } else {
                      return Row(
                        children: [
                          Expanded(
                            child: _buildDropdownField(
                              'Status Pesanan',
                              selectedStatus,
                              statusOptions,
                              (value) {
                                setState(() {
                                  selectedStatus = value!;
                                });
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildDropdownField(
                              'Status Pembayaran',
                              selectedPaymentStatus,
                              paymentStatusOptions,
                              (value) {
                                setState(() {
                                  selectedPaymentStatus = value!;
                                });
                              },
                            ),
                          ),
                        ],
                      );
                    }
                  },
                ),
                const SizedBox(height: 16),
                // Date Range Filter
                LayoutBuilder(
                  builder: (context, constraints) {
                    // Use Column on small screens, Row on larger screens
                    if (constraints.maxWidth < 400) {
                      return Column(
                        children: [
                          _buildDateField(
                            'Tanggal Mulai',
                            startDate,
                            () => _selectDate(context, true),
                          ),
                          const SizedBox(height: 12),
                          _buildDateField(
                            'Tanggal Akhir',
                            endDate,
                            () => _selectDate(context, false),
                          ),
                        ],
                      );
                    } else {
                      return Row(
                        children: [
                          Expanded(
                            child: _buildDateField(
                              'Tanggal Mulai',
                              startDate,
                              () => _selectDate(context, true),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildDateField(
                              'Tanggal Akhir',
                              endDate,
                              () => _selectDate(context, false),
                            ),
                          ),
                        ],
                      );
                    }
                  },
                ),
                const SizedBox(height: 16),
                // Apply Filter Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _applyFilter,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      'Terapkan Filter',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // const SizedBox(height: 16),

          // Transaction List
          Expanded(
            child: BlocBuilder<TransactionReportBloc, TransactionReportState>(
              builder: (context, state) {
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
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
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Icon(Icons.history, color: AppColors.primary, size: 20),
                            const SizedBox(width: 8),
                            Text(
                              'Daftar Transaksi',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primary,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              '${state.transactionReport?.data.length ?? 0} transaksi',
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Divider(height: 1),
                      Expanded(
                        child: state.isLoading
                            ? const Center(
                                child: CircularProgressIndicator(
                                  color: AppColors.primary,
                                ),
                              )
                            : state.error != null
                                ? _buildErrorState(state.error!)
                                : state.transactionReport == null || state.transactionReport!.data.isEmpty
                                    ? _buildEmptyState()
                                    : ListView.builder(
                                        padding: const EdgeInsets.symmetric(vertical: 8),
                                        itemCount: state.transactionReport!.data.length,
                                        itemBuilder: (context, index) {
                                          return _buildTransactionCard(state.transactionReport!.data[index]);
                                        },
                                      ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 16),
        ],
      ),
    );
  }


  Widget _buildTransactionCard(TransactionReportItem transaction) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
        borderRadius: BorderRadius.circular(8),
        color: Colors.grey.withValues(alpha: 0.02),
      ),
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
                      transaction.invoiceNo,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      DateFormat(
                        'dd MMM yyyy, HH:mm',
                      ).format(transaction.checkinAt),
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _buildStatusChip(transaction.status),
                  const SizedBox(height: 4),
                  _buildPaymentStatusChip(transaction.paymentStatus),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Items:',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    if (transaction.items.isNotEmpty)
                      ...transaction.items.map(
                        (item) => Text(
                          '${item.qty} unit × ${_formatCurrency(double.parse(item.pricePerUnitSnapshot))}',
                          style: const TextStyle(
                            fontSize: 11,
                            color: Colors.grey,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      )
                    else
                      const Text(
                        'Tidak ada item',
                        style: TextStyle(fontSize: 11, color: Colors.grey),
                      ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text(
                    'Total:',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _formatCurrency(double.parse(transaction.total)),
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
          if (transaction.etaAt != null) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.schedule, size: 14, color: Colors.orange),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    'ETA: ${DateFormat('dd MMM yyyy, HH:mm').format(transaction.etaAt!)}',
                    style: const TextStyle(fontSize: 11, color: Colors.orange),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ],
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
              'Tidak ada transaksi',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Transaksi akan muncul di sini setelah ada pesanan masuk',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState(String error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 48,
              color: Colors.red.withValues(alpha: 0.7),
            ),
            const SizedBox(height: 16),
            const Text(
              'Gagal memuat data',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.red,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              error,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _loadTransactionReport,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
              ),
              child: const Text('Coba Lagi'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _selectDate(BuildContext context, bool isStartDate) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(primary: AppColors.primary),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        if (isStartDate) {
          startDate = picked;
        } else {
          endDate = picked;
        }
      });
    }
  }

  void _applyFilter() {
    if (_activeOutlet == null) {
      _loadOutletData();
      return;
    }

    // Format dates to dd/MM/yyyy for API processing
    String? formattedStartDate;
    String? formattedEndDate;

    if (startDate != null) {
      formattedStartDate = DateFormat('dd/MM/yyyy').format(startDate!);
    }

    if (endDate != null) {
      formattedEndDate = DateFormat('dd/MM/yyyy').format(endDate!);
    }

    context.read<TransactionReportBloc>().add(
      TransactionReportFetchTransactionReport(
        outletId: _activeOutlet!.id,
        statusPesanan: selectedStatus != 'Semua' ? selectedStatus : null,
        statusPembayaran: selectedPaymentStatus != 'Semua' ? selectedPaymentStatus : null,
        tanggalMulai: formattedStartDate,
        tanggalAkhir: formattedEndDate,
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

  Widget _buildDropdownField(
    String label,
    String value,
    List<String> options,
    void Function(String?) onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.grey.withValues(alpha: 0.3),
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              items: options.map((status) {
                return DropdownMenuItem(
                  value: status,
                  child: Text(
                    status,
                    style: const TextStyle(fontSize: 14),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDateField(
    String label,
    DateTime? date,
    VoidCallback onTap,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 4),
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(
                color: Colors.grey.withValues(alpha: 0.3),
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.calendar_today,
                  size: 16,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    date != null
                        ? DateFormat('dd/MM/yyyy').format(date)
                        : label,
                    style: TextStyle(
                      fontSize: 14,
                      color: date != null ? Colors.black : Colors.grey,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
