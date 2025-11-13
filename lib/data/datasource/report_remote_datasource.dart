import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;

import '../../core/constants/config.dart';
import '../model/daily_report_model.dart';
import '../model/transaction_report_model.dart';
import '../model/financial_summary_model.dart';
import '../model/revenue_summary_model.dart';
import '../model/profit_loss_model.dart';

class ReportRemoteDatasource {
  ReportRemoteDatasource({http.Client? client})
      : _client = client ?? http.Client();

  final http.Client _client;

  Future<Either<String, DailyReportResponseModel>> getDailyReport({
    required String token,
    required int outletId,
  }) async {
    try {
      final uri = Uri.parse('${Config.apiUrl}/outlets/$outletId/dashboard/daily-report');

      final response = await _client.get(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        return Right(DailyReportResponseModel.fromJson(responseData));
      } else {
        final errorData = jsonDecode(response.body);
        final errorMessage = errorData['message'] ?? 'Terjadi kesalahan';
        return Left(errorMessage);
      }
    } catch (e) {
      return Left('Gagal mengambil laporan harian: ${e.toString()}');
    }
  }

  Future<Either<String, TransactionReportResponse>> getTransactionReport({
    required String token,
    required int outletId,
    String? statusPesanan,
    String? statusPembayaran,
    String? tanggalMulai,
    String? tanggalAkhir,
    int? page,
  }) async {
    try {
      final queryParams = <String, String>{
        if (statusPesanan != null && statusPesanan.isNotEmpty && statusPesanan != 'Semua')
          'status_pesanan': statusPesanan,
        if (statusPembayaran != null && statusPembayaran.isNotEmpty && statusPembayaran != 'Semua')
          'status_pembayaran': statusPembayaran,
        if (tanggalMulai != null && tanggalMulai.isNotEmpty)
          'tanggal_mulai': tanggalMulai,
        if (tanggalAkhir != null && tanggalAkhir.isNotEmpty)
          'tanggal_akhir': tanggalAkhir,
        if (page != null)
          'page': page.toString(),
      };

      final uri = Uri.parse('${Config.apiUrl}/outlets/$outletId/reports/transactions')
          .replace(queryParameters: queryParams);

      final response = await _client.get(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        return Right(TransactionReportResponse.fromJson(responseData));
      } else {
        final errorData = jsonDecode(response.body);
        final errorMessage = errorData['message'] ?? 'Terjadi kesalahan';
        return Left(errorMessage);
      }
    } catch (e) {
      return Left('Gagal mengambil laporan transaksi: ${e.toString()}');
    }
  }

  Future<Either<String, FinancialSummaryResponse>> getFinancialSummary({
    required String token,
    required int outletId,
  }) async {
    try {
      final uri = Uri.parse('${Config.apiUrl}/outlets/$outletId/dashboard/financial-summary');

      final response = await _client.get(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        return Right(FinancialSummaryResponse.fromJson(responseData));
      } else {
        final errorData = jsonDecode(response.body);
        final errorMessage = errorData['message'] ?? 'Terjadi kesalahan';
        return Left(errorMessage);
      }
    } catch (e) {
      return Left('Gagal mengambil ringkasan keuangan: ${e.toString()}');
    }
  }

  Future<Either<String, RevenueSummaryResponse>> getRevenueSummary({
    required String token,
    required int outletId,
  }) async {
    try {
      final uri = Uri.parse('${Config.apiUrl}/outlets/$outletId/dashboard/revenue-summary');

      final response = await _client.get(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        return Right(RevenueSummaryResponse.fromJson(responseData));
      } else {
        final errorData = jsonDecode(response.body);
        final errorMessage = errorData['message'] ?? 'Terjadi kesalahan';
        return Left(errorMessage);
      }
    } catch (e) {
      return Left('Gagal mengambil ringkasan omset: ${e.toString()}');
    }
  }

  Future<Either<String, ProfitLossModel>> getProfitLossSummary({
    required String token,
    required int outletId,
  }) async {
    try {
      final uri = Uri.parse('${Config.apiUrl}/outlets/$outletId/dashboard/profit-loss-summary');

      final response = await _client.get(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        return Right(ProfitLossModel.fromJson(responseData));
      } else {
        final errorData = jsonDecode(response.body);
        final errorMessage = errorData['message'] ?? 'Terjadi kesalahan';
        return Left(errorMessage);
      }
    } catch (e) {
      return Left('Gagal mengambil ringkasan laba rugi: ${e.toString()}');
    }
  }

  void dispose() {
    _client.close();
  }
}