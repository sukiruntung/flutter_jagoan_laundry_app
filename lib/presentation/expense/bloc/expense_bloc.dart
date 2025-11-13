import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/service/auth_service.dart';
import '../../../data/service/expense_service.dart';
import 'expense_event.dart';
import 'expense_state.dart';

class ExpenseBloc extends Bloc<ExpenseEvent, ExpenseState> {
  ExpenseBloc({ExpenseService? expenseService, AuthService? authService})
      : _expenseService = expenseService ?? ExpenseService(),
        _authService = authService ?? AuthService(),
        super(const ExpenseState()) {
    on<ExpenseCreate>(_onCreateExpense);
    on<ExpenseReset>(_onReset);
  }

  final ExpenseService _expenseService;
  final AuthService _authService;

  String? _token;

  Future<void> _onCreateExpense(
    ExpenseCreate event,
    Emitter<ExpenseState> emit,
  ) async {
    emit(
      state.copyWith(
        isLoading: true,
        message: null,
        error: null,
        isSuccess: false,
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

    final result = await _expenseService.createExpense(
      token: token,
      outletId: event.outletId,
      request: event.request,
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
      (expenseResponse) {
        emit(
          state.copyWith(
            isLoading: false,
            expense: expenseResponse,
            message: expenseResponse.message,
            isSuccess: true,
            error: null,
          ),
        );
      },
    );
  }

  Future<void> _onReset(
    ExpenseReset event,
    Emitter<ExpenseState> emit,
  ) async {
    emit(const ExpenseState());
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
    _expenseService.dispose();
    _authService.dispose();
    return super.close();
  }
}