import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:flutter_jagoan_laundry_app/data/datasource/outlet_local_datasource.dart';
import 'package:flutter_jagoan_laundry_app/data/model/outlet_model.dart';
import 'package:flutter_jagoan_laundry_app/presentation/finance/pages/finance_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/report/pages/consumer_report_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/report/pages/transaction_report_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/report/bloc/report_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/report/bloc/report_event.dart';
import 'package:flutter_jagoan_laundry_app/presentation/report/bloc/report_state.dart';

class ReportPage extends StatefulWidget {
  const ReportPage({super.key});

  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {
  final OutletLocalDatasource _outletLocalDatasource = OutletLocalDatasource();
  OutletModel? _activeOutlet;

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
          context.read<ReportBloc>().add(
            ReportEvent.fetchDailyReport(outletId: outlet.id),
          );
        }
      },
    );
  }

  Future<void> _loadDailyReport() async {
    if (_activeOutlet != null) {
      context.read<ReportBloc>().add(
        ReportEvent.fetchDailyReport(outletId: _activeOutlet!.id),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _AppColors.bg,
      appBar: AppBar(
        automaticallyImplyLeading: false, // Menghilangkan icon back
        elevation: 0,
        backgroundColor: _AppColors.bg,
        foregroundColor: _AppColors.text,
        centerTitle: true, // Header di tengah
        title: const Text(
          'Report',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 22),
        ),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - 16, // Account for padding
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _OutletCard(
                      title: _activeOutlet?.name ?? 'Loading...',
                      subtitle: _activeOutlet?.address ?? 'Loading...',
                      onTap: () {}, // ganti dengan action
                    ),
                    const SizedBox(height: 20),
                    const _SectionHeader('Laporan Harian'),
                    const SizedBox(height: 12),

                    // Grid 3 kolom x 2 baris dengan aspect ratio yang lebih baik
                    BlocBuilder<ReportBloc, ReportState>(
                      builder: (context, state) {
                        if (state.isLoading) {
                          return const Center(
                            child: Padding(
                              padding: EdgeInsets.all(32),
                              child: CircularProgressIndicator(
                                color: _AppColors.primary,
                              ),
                            ),
                          );
                        }

                        if (state.error != null) {
                          return Center(
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: Column(
                                children: [
                                  Icon(
                                    CupertinoIcons.exclamationmark_circle,
                                    size: 48,
                                    color: Colors.red.withValues(alpha: 0.7),
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    'Gagal memuat laporan',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: _AppColors.text,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    state.error!,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: _AppColors.muted,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  ElevatedButton(
                                    onPressed: _loadDailyReport,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: _AppColors.primary,
                                      foregroundColor: Colors.white,
                                    ),
                                    child: const Text('Coba Lagi'),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }

                        final report = state.dailyReport;
                        return GridView.count(
                          shrinkWrap: true,
                          crossAxisCount: 3,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.85, // Membuat card lebih proporsional
                          physics: const NeverScrollableScrollPhysics(),
                          children: [
                            _MetricCard(
                              icon: CupertinoIcons.clock,
                              value: report != null ? '${report.totalTransaksiMasuk}' : '0',
                              label: 'Transaksi\nMasuk',
                            ),
                            _MetricCard(
                              icon: CupertinoIcons.check_mark_circled,
                              value: report != null ? '${report.totalTransaksiSelesai}' : '0',
                              label: 'Transaksi\nSelesai',
                            ),
                            _MetricCard(
                              icon: CupertinoIcons.xmark_circle,
                              value: report != null ? '${report.totalTransaksiBatal}' : '0',
                              label: 'Transaksi\nBatal',
                            ),
                            _MetricCard(
                              icon: CupertinoIcons.arrow_up_circle,
                              value: report != null ? _formatCurrency(report.totalPendapatan) : 'Rp 0',
                              label: 'Pendapatan',
                            ),
                            _MetricCard(
                              icon: CupertinoIcons.chart_bar_alt_fill,
                              value: report != null ? _formatCurrency(report.totalOmset) : 'Rp 0',
                              label: 'Omset',
                            ),
                            _MetricCard(
                              icon: CupertinoIcons.arrow_down_circle,
                              value: report != null ? _formatCurrency(report.totalPengeluaran) : 'Rp 0',
                              label: 'Pengeluaran',
                            ),
                          ],
                        );
                      },
                    ),

                    const SizedBox(height: 24),
                    const _SectionHeader('Laporan Keseluruhan'),
                    const SizedBox(height: 12),

                    _ListTileCard(
                      icon: CupertinoIcons.chart_pie,
                      title: 'Transaksi',
                      subtitle: 'Semua data transaksi',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => TransactionReportPage(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                    _ListTileCard(
                      icon: CupertinoIcons.chart_bar_square,
                      title: 'Keuangan',
                      subtitle: 'Semua laporan keuangan',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => FinancePage(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                    _ListTileCard(
                      icon: CupertinoIcons.person_2,
                      title: 'Pelanggan',
                      subtitle: 'Pertumbuhan pelanggan',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ConsumerReportPage(
                              outletId: _activeOutlet?.id ?? 1,
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 24), // Bottom padding
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// ====== UI Pieces ======

class _OutletCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const _OutletCard({required this.title, required this.subtitle, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: _AppDims.radius2xl,
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: _AppDims.radius2xl,
          boxShadow: _AppShadows.soft,
        ),
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: _AppColors.primary.withValues(alpha: 0.12),
              child: const Icon(
                CupertinoIcons.tag, // ganti ke logo outlet jika ada
                color: _AppColors.primary,
                size: 28,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                      color: _AppColors.text,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        CupertinoIcons.location_solid,
                        size: 16,
                        color: _AppColors.muted,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 14,
                            color: _AppColors.muted,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Icon(
              CupertinoIcons.chevron_right,
              size: 18,
              color: _AppColors.muted,
            ),
          ],
        ),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _MetricCard({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: _AppDims.radius2xl,
        boxShadow: _AppShadows.soft,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Flexible(
            flex: 2,
            child: CircleAvatar(
              radius: 20,
              backgroundColor: _AppColors.primary.withValues(alpha: 0.15),
              child: Icon(icon, color: _AppColors.primary, size: 20),
            ),
          ),
          const SizedBox(height: 8),
          Flexible(
            flex: 1,
            child: Text(
              value,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 14,
                color: _AppColors.text,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Flexible(
            flex: 1,
            child: Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 11,
                height: 1.1,
                color: _AppColors.muted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ListTileCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const _ListTileCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: _AppDims.radius2xl,
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: _AppDims.radius2xl,
          boxShadow: _AppShadows.soft,
        ),
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: _AppColors.primary.withValues(alpha: 0.14),
              child: Icon(icon, color: _AppColors.primary, size: 24),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                      color: _AppColors.text,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 14,
                      color: _AppColors.muted,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              CupertinoIcons.chevron_right,
              size: 18,
              color: _AppColors.muted,
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String text;
  const _SectionHeader(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontWeight: FontWeight.w800,
        fontSize: 20,
        color: _AppColors.text,
      ),
    );
  }
}

/// ====== Design Tokens ======

class _AppColors {
  static const bg = Color(0xFFF6F8F7);
  static const primary = Color(0xFF1FA092); // teal/mint seperti desain
  static const text = Color(0xFF0F1A1A);
  static const muted = Color(0xFF7B8B8B);
}

class _AppDims {
  static final radius2xl = BorderRadius.circular(22);
}

class _AppShadows {
  static final soft = [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.03),
      offset: const Offset(0, 8),
      blurRadius: 24,
      spreadRadius: 0,
    ),
  ];
}
