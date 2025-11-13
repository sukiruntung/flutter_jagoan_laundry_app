import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../data/model/expense_model.dart';

part 'expense_state.freezed.dart';

@freezed
abstract class ExpenseState with _$ExpenseState {
  const factory ExpenseState({
    @Default(false) bool isLoading,
    ExpenseResponseModel? expense,
    String? message,
    String? error,
    @Default(false) bool isSuccess,
  }) = _ExpenseState;

  const ExpenseState._();
}