import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:flutter_jagoan_laundry_app/core/constants/colors.dart';
import 'package:flutter_jagoan_laundry_app/core/components/custom_appbar.dart';
import 'package:flutter_jagoan_laundry_app/data/datasource/outlet_local_datasource.dart';
import 'package:flutter_jagoan_laundry_app/data/model/outlet_model.dart';
import 'package:flutter_jagoan_laundry_app/data/model/revenue_summary_model.dart';
import '../bloc/omset_bloc.dart';
import '../bloc/omset_event.dart';
import '../bloc/omset_state.dart';

class OmsetPage extends StatefulWidget {
  const OmsetPage({super.key});

  @override
  State<OmsetPage> createState() => _OmsetPageState();
}

class _OmsetPageState extends State<OmsetPage> {
  final OutletLocalDatasource _outletLocalDatasource = OutletLocalDatasource();
  OutletModel? _activeOutlet;
  String selectedPeriod = 'Hari Ini';
  final List<String> periods = ['Hari Ini', 'Bulan Ini', 'Tahun Ini'];

  @override
  void initState() {
    super.initState();
    _loadOutletData();
  }

  Future<void> _loadOutletData() async {
    final result = await _outletLocalDatasource.getActiveOutlet();
    result.fold((error) => print('Error loading outlet: $error'), (outlet) {
      if (outlet != null && mounted) {
        setState(() {
          _activeOutlet = outlet;
        });
        // Load revenue summary
        _loadRevenueSummary();
      }
    });
  }

  Future<void> _loadRevenueSummary() async {
    if (_activeOutlet != null) {
      context.read<OmsetBloc>().add(
        OmsetFetchSummary(outletId: _activeOutlet!.id),
      );
    } else {
      _loadOutletData();
    }
  }

  String _formatCurrency(int amount) {
    final formatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );
    return formatter.format(amount);
  }

  String _formatCurrencyDouble(double amount) {
    final formatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );
    return formatter.format(amount);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F7),
      appBar: const CustomAppBar(title: 'Omset'),
      body: BlocBuilder<OmsetBloc, OmsetState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.error != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Error: ${state.error}'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _loadRevenueSummary,
                    child: const Text('Coba Lagi'),
                  ),
                ],
              ),
            );
          }

          return SingleChildScrollView(
            child: Column(
              children: [
                // Period Selector
                Container(
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: periods.map((period) {
                      final isSelected = selectedPeriod == period;
                      return Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedPeriod = period;
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.primary
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              period,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: isSelected
                                    ? Colors.white
                                    : Colors.black87,
                                fontSize: 12,
                                fontWeight: isSelected
                                    ? FontWeight.w600
                                    : FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),

                // Omset Summary Card
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Colors.green.shade600, Colors.green.shade400],
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.green.withValues(alpha: 0.3),
                        spreadRadius: 1,
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.trending_up,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Total Omset $selectedPeriod',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  _getTotalOmset(state.revenueSummary),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 28,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: _buildSummaryItem(
                              'Total Transaksi',
                              _getTotalTransactions(state.revenueSummary),
                              Icons.receipt_long,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildSummaryItem(
                              'Rata-rata/Transaksi',
                              _getAveragePerTransaction(state.revenueSummary),
                              Icons.analytics,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Growth Card
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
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
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.blue.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.show_chart,
                          color: Colors.blue,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Pertumbuhan vs Periode Sebelumnya',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Icon(
                                  Icons.arrow_upward,
                                  color: Colors.green,
                                  size: 16,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  _getGrowthPercentage(state.revenueSummary),
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.green,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Service Performance
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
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
                      const Text(
                        'Performa Layanan',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ..._buildServicePerformance(state.revenueSummary),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Top Customers
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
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
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Pelanggan Teratas',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: Text(
                              'Lihat Semua',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ..._buildTopCustomers(state.revenueSummary),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Hourly Performance (for today only)
                // // if (selectedPeriod == 'Hari Ini') ...[
                // //   Container(
                // //     margin: const EdgeInsets.symmetric(horizontal: 16),
                // //     padding: const EdgeInsets.all(20),
                // //     decoration: BoxDecoration(
                // //       color: Colors.white,
                // //       borderRadius: BorderRadius.circular(12),
                // //       boxShadow: [
                // //         BoxShadow(
                // //           color: Colors.grey.withValues(alpha: 0.1),
                // //           spreadRadius: 1,
                // //           blurRadius: 4,
                // //           offset: const Offset(0, 2),
                // //         ),
                // //       ],
                // //     ),
                // //     child: Column(
                // //       crossAxisAlignment: CrossAxisAlignment.start,
                // //       children: [
                // //         const Text(
                // //           'Omset Per Jam',
                // //           style: TextStyle(
                // //             fontSize: 16,
                // //             fontWeight: FontWeight.w600,
                // //           ),
                // //         ),
                // //         const SizedBox(height: 16),
                // //         ..._buildHourlyPerformance(),
                // //       ],
                // //     ),
                // //   ),
                //   const SizedBox(height: 20),
                // ],
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSummaryItem(String title, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.white, size: 16),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildServicePerformance(RevenueSummaryData? revenueSummary) {
    if (revenueSummary == null) {
      return [const Text('Data tidak tersedia')];
    }

    return revenueSummary.topLayanan.map((service) {
      return Container(
        margin: const EdgeInsets.only(bottom: 12),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        service.namaLayanan,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        '${service.totalTransaksi} transaksi',
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
                Text(
                  _formatCurrency(service.totalOmset),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value:
                  service.totalOmset /
                  (revenueSummary.omset.hariIni > 0
                      ? revenueSummary.omset.hariIni
                      : 1),
              backgroundColor: Colors.grey.shade200,
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
              minHeight: 6,
            ),
          ],
        ),
      );
    }).toList();
  }

  List<Widget> _buildTopCustomers(RevenueSummaryData? revenueSummary) {
    if (revenueSummary == null) {
      return [const Text('Data tidak tersedia')];
    }

    return revenueSummary.topPelanggan.map((customer) {
      return Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Text(
                  customer.namaPelanggan
                      .split(' ')
                      .map((e) => e[0])
                      .take(2)
                      .join()
                      .toUpperCase(),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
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
                    customer.namaPelanggan,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    '${customer.totalTransaksi} transaksi',
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
            Text(
              _formatCurrency(customer.totalOmset),
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      );
    }).toList();
  }

  List<Widget> _buildHourlyPerformance() {
    final hours = [
      {'time': '08:00', 'amount': 'Rp 150.000', 'transactions': '6'},
      {'time': '10:00', 'amount': 'Rp 280.000', 'transactions': '11'},
      {'time': '12:00', 'amount': 'Rp 420.000', 'transactions': '17'},
      {'time': '14:00', 'amount': 'Rp 380.000', 'transactions': '15'},
      {'time': '16:00', 'amount': 'Rp 320.000', 'transactions': '13'},
      {'time': '18:00', 'amount': 'Rp 230.000', 'transactions': '9'},
    ];

    return hours.map((hour) {
      return Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Container(
              width: 50,
              padding: const EdgeInsets.symmetric(vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                hour['time']!,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                '${hour['transactions']} transaksi',
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ),
            Text(
              hour['amount']!,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      );
    }).toList();
  }

  String _getTotalOmset(RevenueSummaryData? revenueSummary) {
    if (revenueSummary == null) return 'Rp 0';

    switch (selectedPeriod) {
      case 'Hari Ini':
        return _formatCurrency(revenueSummary.omset.hariIni);
      case 'Bulan Ini':
        return _formatCurrency(revenueSummary.omset.bulanIni);
      case 'Tahun Ini':
        return _formatCurrency(revenueSummary.omset.tahunIni);
      default:
        return _formatCurrency(revenueSummary.omset.hariIni);
    }
  }

  String _getTotalTransactions(RevenueSummaryData? revenueSummary) {
    if (revenueSummary == null) return '0 transaksi';

    switch (selectedPeriod) {
      case 'Hari Ini':
        return '${revenueSummary.totalTransaksi.hariIni} transaksi';
      case 'Bulan Ini':
        return '${revenueSummary.totalTransaksi.bulanIni} transaksi';
      case 'Tahun Ini':
        return '${revenueSummary.totalTransaksi.tahunIni} transaksi';
      default:
        return '${revenueSummary.totalTransaksi.hariIni} transaksi';
    }
  }

  String _getAveragePerTransaction(RevenueSummaryData? revenueSummary) {
    if (revenueSummary == null) return 'Rp 0';

    switch (selectedPeriod) {
      case 'Hari Ini':
        return _formatCurrencyDouble(revenueSummary.rataRataTransaksi.hariIni);
      case 'Bulan Ini':
        return _formatCurrencyDouble(revenueSummary.rataRataTransaksi.bulanIni);
      case 'Tahun Ini':
        return _formatCurrencyDouble(revenueSummary.rataRataTransaksi.tahunIni);
      default:
        return _formatCurrencyDouble(revenueSummary.rataRataTransaksi.hariIni);
    }
  }

  String _getGrowthPercentage(RevenueSummaryData? revenueSummary) {
    if (revenueSummary == null) return '0% (Rp 0)';

    PertumbuhanDetail growth;
    switch (selectedPeriod) {
      case 'Hari Ini':
        growth = revenueSummary.pertumbuhan.hariIni;
        break;
      case 'Bulan Ini':
        growth = revenueSummary.pertumbuhan.bulanIni;
        break;
      case 'Tahun Ini':
        growth = revenueSummary.pertumbuhan.tahunIni;
        break;
      default:
        growth = revenueSummary.pertumbuhan.hariIni;
    }

    final sign = growth.persentase >= 0 ? '+' : '';
    return '$sign${growth.persentase.toStringAsFixed(1)}% (${_formatCurrency(growth.nominal)})';
  }
}
