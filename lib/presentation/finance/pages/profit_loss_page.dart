import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_jagoan_laundry_app/core/constants/colors.dart';
import 'package:flutter_jagoan_laundry_app/core/components/custom_appbar.dart';
import 'package:flutter_jagoan_laundry_app/data/datasource/outlet_local_datasource.dart';
import 'package:flutter_jagoan_laundry_app/data/model/outlet_model.dart';
import 'package:flutter_jagoan_laundry_app/data/model/profit_loss_model.dart';
import 'package:flutter_jagoan_laundry_app/presentation/finance/bloc/profit_loss_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/finance/bloc/profit_loss_event.dart';
import 'package:flutter_jagoan_laundry_app/presentation/finance/bloc/profit_loss_state.dart';

class ProfitLossPage extends StatefulWidget {
  const ProfitLossPage({super.key});

  @override
  State<ProfitLossPage> createState() => _ProfitLossPageState();
}

class _ProfitLossPageState extends State<ProfitLossPage> {
  final OutletLocalDatasource _outletLocalDatasource = OutletLocalDatasource();
  OutletModel? _activeOutlet;
  String selectedPeriod = 'Bulan Ini';
  final List<String> periods = ['Hari Ini', 'Bulan Ini', 'Tahun Ini'];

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
          // Load profit loss summary
          _loadProfitLossSummary();
        }
      },
    );
  }

  Future<void> _loadProfitLossSummary() async {
    if (_activeOutlet != null) {
      context.read<ProfitLossBloc>().add(
        ProfitLossFetchSummary(outletId: _activeOutlet!.id),
      );
    } else {
      _loadOutletData();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F7),
      appBar: const CustomAppBar(
        title: 'Laba/Rugi',
      ),
      body: BlocBuilder<ProfitLossBloc, ProfitLossState>(
        builder: (context, state) {
          if (state is ProfitLossInitial || state is ProfitLossLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is ProfitLossError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Error: ${state.error}'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _loadProfitLossSummary,
                    child: const Text('Coba Lagi'),
                  ),
                ],
              ),
            );
          }

          if (state is ProfitLossLoaded) {
            return _buildProfitLossContent(state.profitLossData);
          }

          return const Center(
            child: Text('Data tidak tersedia'),
          );
        },
      ),
    );
  }

  Widget _buildProfitLossContent(ProfitLossData data) {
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
                        color: isSelected ? AppColors.primary : Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        period,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.black87,
                          fontSize: 12,
                          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          // Profit/Loss Summary
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: _getProfitLoss(data) >= 0
                    ? [Colors.green.shade600, Colors.green.shade400]
                    : [Colors.red.shade600, Colors.red.shade400],
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: (_getProfitLoss(data) >= 0 ? Colors.green : Colors.red).withValues(alpha: 0.3),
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
                      child: Icon(
                        _getProfitLoss(data) >= 0 ? Icons.trending_up : Icons.trending_down,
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
                            '${_getProfitLoss(data) >= 0 ? "Laba" : "Rugi"} $selectedPeriod',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            _formatCurrency(_getProfitLoss(data).abs()),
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
                        'Margin',
                        '${_getProfitMargin(data).toStringAsFixed(1)}%',
                        Icons.percent,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildSummaryItem(
                        'ROI',
                        '${_getROI(data).toStringAsFixed(1)}%',
                        Icons.assessment,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Revenue vs Expense Summary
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
                  'Ringkasan Keuangan',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 20),
                _buildFinancialItem(
                  'Pendapatan',
                  _getRevenue(data),
                  Colors.green,
                  Icons.arrow_upward,
                ),
                const SizedBox(height: 12),
                _buildFinancialItem(
                  'Pengeluaran',
                  _getExpenses(data),
                  Colors.red,
                  Icons.arrow_downward,
                ),
                const SizedBox(height: 16),
                const Divider(),
                const SizedBox(height: 16),
                _buildFinancialItem(
                  _getProfitLoss(data) >= 0 ? 'Laba Bersih' : 'Rugi Bersih',
                  _getProfitLoss(data).abs(),
                  _getProfitLoss(data) >= 0 ? Colors.green : Colors.red,
                  _getProfitLoss(data) >= 0 ? Icons.trending_up : Icons.trending_down,
                  isTotal: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Expense Breakdown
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
                  'Rincian Pengeluaran',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
                ..._buildExpenseBreakdown(data),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Monthly Comparison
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
                  'Perbandingan Bulanan',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
                ..._buildMonthlyComparison(data),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Key Metrics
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
                  'Metrik Utama',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _buildMetricCard(
                        'Break Even Point',
                        'Rp ${_formatNumber(data.metrikUtama.breakEventPointNominal.round())}',
                        Icons.balance,
                        Colors.orange,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildMetricCard(
                        'Cost per Transaction',
                        'Rp ${_formatNumber(data.metrikUtama.costPerTransactionNominal.round())}',
                        Icons.receipt,
                        Colors.purple,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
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

  Widget _buildFinancialItem(String title, double amount, Color color, IconData icon, {bool isTotal = false}) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 16),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              fontSize: isTotal ? 16 : 14,
              fontWeight: isTotal ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        ),
        Text(
          _formatCurrency(amount),
          style: TextStyle(
            fontSize: isTotal ? 16 : 14,
            fontWeight: FontWeight.w600,
            color: isTotal ? color : Colors.black87,
          ),
        ),
      ],
    );
  }

  List<Widget> _buildExpenseBreakdown(ProfitLossData data) {
    // Get expense data based on selected period
    List<PengeluaranDetail> expenses;
    switch (selectedPeriod) {
      case 'Hari Ini':
        expenses = data.rincianPengeluaran.hariIni;
        break;
      case 'Minggu Ini':
        // API doesn't have weekly data, use daily as approximation
        expenses = data.rincianPengeluaran.hariIni;
        break;
      case 'Bulan Ini':
        expenses = data.rincianPengeluaran.bulanIni;
        break;
      case 'Tahun Ini':
        expenses = data.rincianPengeluaran.tahunIni;
        break;
      default:
        expenses = data.rincianPengeluaran.bulanIni;
    }

    // Calculate total for percentage calculation
    final totalExpenses = expenses.fold(0, (sum, expense) => sum + expense.total);

    return expenses.map((expense) {
      final percentage = totalExpenses > 0 ? expense.total / totalExpenses : 0.0;
      
      return Container(
        margin: const EdgeInsets.only(bottom: 12),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    expense.kategori,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Text(
                  _formatCurrency(expense.total.toDouble()),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            LinearProgressIndicator(
              value: percentage,
              backgroundColor: Colors.grey.shade200,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.red.shade400),
              minHeight: 4,
            ),
          ],
        ),
      );
    }).toList();
  }

  List<Widget> _buildMonthlyComparison(ProfitLossData data) {
    // Use data from API
    final months = data.perbandinganBulanan;

    return months.map((month) {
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
              width: 60,
              padding: const EdgeInsets.symmetric(vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                month.bulanTahun,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                _formatCurrency(month.nominal.toDouble()),
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: month.persentase >= 0
                    ? Colors.green.withValues(alpha: 0.1)
                    : Colors.red.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    month.persentase >= 0 ? Icons.arrow_upward : Icons.arrow_downward,
                    size: 12,
                    color: month.persentase >= 0 ? Colors.green : Colors.red,
                  ),
                  const SizedBox(width: 2),
                  Text(
                    '${month.persentase.abs().toStringAsFixed(1)}%',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: month.persentase >= 0 ? Colors.green : Colors.red,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }).toList();
  }

  Widget _buildMetricCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 12),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  // Data calculation methods
  double _getRevenue(ProfitLossData data) {
    // Use data from API
    switch (selectedPeriod) {
      case 'Hari Ini':
        return data.ringkasanKeuangan.hariIni.pendapatan.toDouble();
      case 'Minggu Ini':
        // API doesn't have weekly data, use daily * 7 as approximation
        return data.ringkasanKeuangan.hariIni.pendapatan.toDouble() * 7;
      case 'Bulan Ini':
        return data.ringkasanKeuangan.bulanIni.pendapatan.toDouble();
      case 'Tahun Ini':
        return data.ringkasanKeuangan.tahunIni.pendapatan.toDouble();
      default:
        return data.ringkasanKeuangan.bulanIni.pendapatan.toDouble();
    }
  }

  double _getExpenses(ProfitLossData data) {
    // Use data from API
    switch (selectedPeriod) {
      case 'Hari Ini':
        return data.ringkasanKeuangan.hariIni.pengeluaran.toDouble();
      case 'Minggu Ini':
        // API doesn't have weekly data, use daily * 7 as approximation
        return data.ringkasanKeuangan.hariIni.pengeluaran.toDouble() * 7;
      case 'Bulan Ini':
        return data.ringkasanKeuangan.bulanIni.pengeluaran.toDouble();
      case 'Tahun Ini':
        return data.ringkasanKeuangan.tahunIni.pengeluaran.toDouble();
      default:
        return data.ringkasanKeuangan.bulanIni.pengeluaran.toDouble();
    }
  }

  double _getProfitLoss(ProfitLossData data) {
    // Use data from API
    switch (selectedPeriod) {
      case 'Hari Ini':
        return data.laba.hariIni.toDouble();
      case 'Minggu Ini':
        // API doesn't have weekly data, use daily * 7 as approximation
        return data.laba.hariIni.toDouble() * 7;
      case 'Bulan Ini':
        return data.laba.bulanIni.toDouble();
      case 'Tahun Ini':
        return data.laba.tahunIni.toDouble();
      default:
        return data.laba.bulanIni.toDouble();
    }
  }

  double _getProfitMargin(ProfitLossData data) {
    // Use data from API
    switch (selectedPeriod) {
      case 'Hari Ini':
        return data.marginPersen.hariIni;
      case 'Minggu Ini':
        // API doesn't have weekly data, use daily as approximation
        return data.marginPersen.hariIni;
      case 'Bulan Ini':
        return data.marginPersen.bulanIni;
      case 'Tahun Ini':
        return data.marginPersen.tahunIni;
      default:
        return data.marginPersen.bulanIni;
    }
  }

  double _getROI(ProfitLossData data) {
    // Use data from API
    switch (selectedPeriod) {
      case 'Hari Ini':
        return data.roiPersen.hariIni;
      case 'Minggu Ini':
        // API doesn't have weekly data, use daily as approximation
        return data.roiPersen.hariIni;
      case 'Bulan Ini':
        return data.roiPersen.bulanIni;
      case 'Tahun Ini':
        return data.roiPersen.tahunIni;
      default:
        return data.roiPersen.bulanIni;
    }
  }

  double _getBreakEvenPoint(ProfitLossData data) {
    return data.metrikUtama.breakEventPointNominal.toDouble();
  }

  double _getCostPerTransaction(ProfitLossData data) {
    return data.metrikUtama.costPerTransactionNominal;
  }

  String _formatCurrency(double amount) {
    return 'Rp ${_formatNumber(amount.round())}';
  }

  String _formatNumber(int number) {
    return number.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    );
  }
}
