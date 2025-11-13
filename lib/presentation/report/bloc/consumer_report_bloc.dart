import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/service/auth_service.dart';
import '../../../data/service/consumer_report_service.dart';
import 'consumer_report_event.dart';
import 'consumer_report_state.dart';

class ConsumerReportBloc extends Bloc<ConsumerReportEvent, ConsumerReportState> {
  ConsumerReportBloc({
    ConsumerReportService? consumerReportService,
    AuthService? authService,
  }) : _consumerReportService = consumerReportService ?? ConsumerReportService(),
       _authService = authService ?? AuthService(),
       super(const ConsumerReportState()) {
    on<ConsumerReportFetch>(_onFetchConsumerReport);
    on<ConsumerReportReset>(_onReset);
  }

  final ConsumerReportService _consumerReportService;
  final AuthService _authService;

  String? _token;

  Future<void> _onFetchConsumerReport(
    ConsumerReportFetch event,
    Emitter<ConsumerReportState> emit,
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

    final result = await _consumerReportService.fetchConsumerReport(
      token: token,
      outletId: event.outletId,
      search: event.search,
      status: event.status,
      dateFrom: event.dateFrom,
      dateTo: event.dateTo,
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
            consumerReportResponse: reportResponse,
            message: reportResponse.message,
            error: null,
          ),
        );
      },
    );
  }

  Future<void> _onReset(
    ConsumerReportReset event,
    Emitter<ConsumerReportState> emit,
  ) async {
    emit(const ConsumerReportState());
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
    _consumerReportService.dispose();
    _authService.dispose();
    return super.close();
  }
}