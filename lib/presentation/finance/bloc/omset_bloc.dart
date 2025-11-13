import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/service/auth_service.dart';
import '../../../data/service/report_service.dart';
import 'omset_event.dart';
import 'omset_state.dart';

class OmsetBloc extends Bloc<OmsetEvent, OmsetState> {
  OmsetBloc({ReportService? reportService, AuthService? authService})
      : _reportService = reportService ?? ReportService(),
        _authService = authService ?? AuthService(),
        super(const OmsetState()) {
    on<OmsetFetchSummary>(_onFetchSummary);
    on<OmsetReset>(_onReset);
  }

  final ReportService _reportService;
  final AuthService _authService;

  String? _token;

  Future<void> _onFetchSummary(
    OmsetFetchSummary event,
    Emitter<OmsetState> emit,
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

    final result = await _reportService.getRevenueSummary(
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
      (summaryResponse) {
        emit(
          state.copyWith(
            isLoading: false,
            revenueSummary: summaryResponse.data,
            message: summaryResponse.message,
            error: null,
          ),
        );
      },
    );
  }

  Future<void> _onReset(
    OmsetReset event,
    Emitter<OmsetState> emit,
  ) async {
    emit(const OmsetState());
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