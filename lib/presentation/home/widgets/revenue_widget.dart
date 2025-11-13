import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:flutter_jagoan_laundry_app/core/components/spaces.dart';
import 'package:flutter_jagoan_laundry_app/core/constants/colors.dart';
import 'package:flutter_jagoan_laundry_app/presentation/report/bloc/report_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/report/bloc/report_state.dart';
import 'package:flutter_jagoan_laundry_app/presentation/report/bloc/report_event.dart';
import 'package:flutter_jagoan_laundry_app/data/datasource/outlet_local_datasource.dart';
import 'package:flutter_jagoan_laundry_app/core/services/revenue_update_service.dart';

class RevenueWidget extends StatefulWidget {
  const RevenueWidget({super.key});

  @override
  State<RevenueWidget> createState() => _RevenueWidgetState();
}

class _RevenueWidgetState extends State<RevenueWidget> {
  final OutletLocalDatasource _outletLocalDatasource = OutletLocalDatasource();
  final RevenueUpdateService _revenueUpdateService = RevenueUpdateService();
  StreamSubscription<bool>? _revenueUpdateSubscription;

  @override
  void initState() {
    super.initState();
    _loadDailyReport();
    _setupRevenueUpdateListener();
  }

  void _setupRevenueUpdateListener() {
    _revenueUpdateSubscription = _revenueUpdateService.revenueUpdateStream.listen((_) {
      if (mounted) {
        _loadDailyReport();
      }
    });
  }

  @override
  void dispose() {
    _revenueUpdateSubscription?.cancel();
    super.dispose();
  }

  Future<void> _loadDailyReport() async {
    final result = await _outletLocalDatasource.getActiveOutlet();
    result.fold(
      (error) => {},
      (outlet) {
        if (outlet != null && mounted) {
          context.read<ReportBloc>().add(
            ReportEvent.fetchDailyReport(outletId: outlet.id),
          );
        }
      },
    );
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
    return BlocBuilder<ReportBloc, ReportState>(
      builder: (context, state) {
        final report = state.dailyReport;
        final isLoading = state.isLoading;

        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 24),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.secondary,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Pemasukan Hari Ini',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (isLoading)
                    const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(AppColors.white),
                      ),
                    )
                  else
                    Text(
                      report != null ? _formatCurrency(report.totalPendapatan) : 'Rp 0',
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                ],
              ),
              const SpaceHeight(18),
              Container(height: 1, color: AppColors.white),
              const SpaceHeight(20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Text(
                        isLoading ? '-' : (report?.totalTransaksiMasuk.toString() ?? '0'),
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SpaceHeight(7),
                      const Text(
                        'Masuk\nHari ini',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        isLoading ? '-' : (report?.totalTransaksiSelesai.toString() ?? '0'),
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SpaceHeight(7),
                      const Text(
                        'Selesai\nHari ini',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        isLoading ? '-' : (report?.totalTransaksiBatal.toString() ?? '0'),
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SpaceHeight(7),
                      const Text(
                        'Batal\nHari ini',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
