import 'package:dartz/dartz.dart';

import '../datasource/report_remote_datasource.dart';
import '../model/daily_report_model.dart';
import '../model/transaction_report_model.dart';
import '../model/financial_summary_model.dart';
import '../model/revenue_summary_model.dart';
import '../model/profit_loss_model.dart';

class ReportService {
  ReportService({ReportRemoteDatasource? remoteDatasource})
      : _remoteDatasource = remoteDatasource ?? ReportRemoteDatasource();

  final ReportRemoteDatasource _remoteDatasource;

  Future<Either<String, DailyReportResponseModel>> getDailyReport({
    required String token,
    required int outletId,
  }) {
    return _remoteDatasource.getDailyReport(
      token: token,
      outletId: outletId,
    );
  }

  Future<Either<String, TransactionReportResponse>> getTransactionReport({
    required String token,
    required int outletId,
    String? statusPesanan,
    String? statusPembayaran,
    String? tanggalMulai,
    String? tanggalAkhir,
    int? page,
  }) {
    return _remoteDatasource.getTransactionReport(
      token: token,
      outletId: outletId,
      statusPesanan: statusPesanan,
      statusPembayaran: statusPembayaran,
      tanggalMulai: tanggalMulai,
      tanggalAkhir: tanggalAkhir,
      page: page,
    );
  }

  Future<Either<String, FinancialSummaryResponse>> getFinancialSummary({
    required String token,
    required int outletId,
  }) {
    return _remoteDatasource.getFinancialSummary(
      token: token,
      outletId: outletId,
    );
  }

  Future<Either<String, RevenueSummaryResponse>> getRevenueSummary({
    required String token,
    required int outletId,
  }) {
    return _remoteDatasource.getRevenueSummary(
      token: token,
      outletId: outletId,
    );
  }

  Future<Either<String, ProfitLossModel>> getProfitLossSummary({
    required String token,
    required int outletId,
  }) {
    return _remoteDatasource.getProfitLossSummary(
      token: token,
      outletId: outletId,
    );
  }

  void dispose() {
    _remoteDatasource.dispose();
  }
}