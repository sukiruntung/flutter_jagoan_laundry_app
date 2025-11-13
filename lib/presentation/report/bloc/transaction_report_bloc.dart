import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../data/service/auth_service.dart';
import '../../../data/service/report_service.dart';
import 'transaction_report_event.dart';
import 'transaction_report_state.dart';

class TransactionReportBloc extends Bloc<TransactionReportEvent, TransactionReportState> {
  TransactionReportBloc({ReportService? reportService, AuthService? authService})
      : _reportService = reportService ?? ReportService(),
        _authService = authService ?? AuthService(),
        super(const TransactionReportState()) {
    on<TransactionReportFetchTransactionReport>(_onFetchTransactionReport);
    on<TransactionReportReset>(_onReset);
  }

  final ReportService _reportService;
  final AuthService _authService;

  String? _token;

  Future<void> _onFetchTransactionReport(
    TransactionReportFetchTransactionReport event,
    Emitter<TransactionReportState> emit,
  ) async {
    emit(
      state.copyWith(
        isLoading: true,
        message: null,
        error: null,
      ),
    );

    final token = await _ensureToken();
    if (token == null || token.isEmpty) {
      emit(
        state.copyWith(
          isLoading: false,
          error: 'Token tidak ditemukan. Silakan login ulang.',
        ),
      );
      return;
    }

    // Format dates to YYYY-MM-DD format for API
    String? formattedStartDate;
    String? formattedEndDate;

    if (event.tanggalMulai != null && event.tanggalMulai!.isNotEmpty) {
      try {
        final startDate = DateFormat('dd/MM/yyyy').parse(event.tanggalMulai!);
        formattedStartDate = DateFormat('yyyy-MM-dd').format(startDate);
      } catch (e) {
        // If parsing fails, use as is
        formattedStartDate = event.tanggalMulai;
      }
    }

    if (event.tanggalAkhir != null && event.tanggalAkhir!.isNotEmpty) {
      try {
        final endDate = DateFormat('dd/MM/yyyy').parse(event.tanggalAkhir!);
        formattedEndDate = DateFormat('yyyy-MM-dd').format(endDate);
      } catch (e) {
        // If parsing fails, use as is
        formattedEndDate = event.tanggalAkhir;
      }
    }

    final result = await _reportService.getTransactionReport(
      token: token,
      outletId: event.outletId,
      statusPesanan: event.statusPesanan,
      statusPembayaran: event.statusPembayaran,
      tanggalMulai: formattedStartDate,
      tanggalAkhir: formattedEndDate,
      page: event.page,
    );

    result.fold(
      (error) {
        emit(
          state.copyWith(
            isLoading: false,
            error: error,
          ),
        );
      },
      (reportResponse) {
        emit(
          state.copyWith(
            isLoading: false,
            transactionReport: reportResponse.data,
            message: reportResponse.message,
            error: null,
          ),
        );
      },
    );
  }

  Future<void> _onReset(
    TransactionReportReset event,
    Emitter<TransactionReportState> emit,
  ) async {
    emit(const TransactionReportState());
    _token = null;
  }

  Future<String?> _ensureToken() async {
    if (_token != null && _token!.isNotEmpty) {
      return _token;
    }

    final storedToken = await _authService.getAuthToken();
    if (storedToken != null && storedToken.isNotEmpty) {
      _token = storedToken;
      return _token;
    }

    return null;
  }

  @override
  Future<void> close() {
    _reportService.dispose();
    _authService.dispose();
    return super.close();
  }
}