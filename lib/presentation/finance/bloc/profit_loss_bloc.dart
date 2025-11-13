import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dartz/dartz.dart';

import '../../../data/model/profit_loss_model.dart';
import '../../../data/service/auth_service.dart';
import '../../../data/service/report_service.dart';
import 'profit_loss_event.dart';
import 'profit_loss_state.dart';

class ProfitLossBloc extends Bloc<ProfitLossEvent, ProfitLossState> {
  final AuthService authService;
  final ReportService reportService;

  ProfitLossBloc({
    required this.authService,
    required this.reportService,
  }) : super(ProfitLossInitial()) {
    on<ProfitLossFetchSummary>(_onProfitLossFetchSummary);
  }

  Future<void> _onProfitLossFetchSummary(
    ProfitLossFetchSummary event,
    Emitter<ProfitLossState> emit,
  ) async {
    emit(ProfitLossLoading());

    try {
      final tokenResult = await authService.getCurrentToken();
      
      final token = tokenResult.fold(
        (error) {
          emit(ProfitLossError(error: error));
          return null;
        },
        (token) {
          return token;
        },
      );

      if (token == null) return;

      final result = await reportService.getProfitLossSummary(
        token: token,
        outletId: event.outletId,
      );

      result.fold(
        (error) {
          emit(ProfitLossError(error: error));
        },
        (profitLossModel) {
          emit(ProfitLossLoaded(profitLossData: profitLossModel.data));
        },
      );
    } catch (e) {
      emit(ProfitLossError(error: 'Terjadi kesalahan: ${e.toString()}'));
    }
  }
}