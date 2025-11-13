import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/service/auth_service.dart';
import '../../../data/service/report_service.dart';
import 'report_event.dart';
import 'report_state.dart';

class ReportBloc extends Bloc<ReportEvent, ReportState> {
  ReportBloc({ReportService? reportService, AuthService? authService})
      : _reportService = reportService ?? ReportService(),
        _authService = authService ?? AuthService(),
        super(const ReportState()) {
    on<ReportFetchDailyReport>(_onFetchDailyReport);
    on<ReportReset>(_onReset);
  }

  final ReportService _reportService;
  final AuthService _authService;

  String? _token;

  Future<void> _onFetchDailyReport(
    ReportFetchDailyReport event,
    Emitter<ReportState> emit,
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

    final result = await _reportService.getDailyReport(
      token: token,
      outletId: event.outletId,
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
            dailyReport: reportResponse.data,
            message: reportResponse.message,
            error: null,
          ),
        );
      },
    );
  }

  Future<void> _onReset(
    ReportReset event,
    Emitter<ReportState> emit,
  ) async {
    emit(const ReportState());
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