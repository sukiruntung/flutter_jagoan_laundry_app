import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../data/model/expense_model.dart';

part 'expense_event.freezed.dart';

@freezed
class ExpenseEvent with _$ExpenseEvent {
  const factory ExpenseEvent.create({
    required int outletId,
    required ExpenseRequestModel request,
  }) = ExpenseCreate;

  const factory ExpenseEvent.reset() = ExpenseReset;
}