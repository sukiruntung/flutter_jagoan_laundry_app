import '../../../data/model/profit_loss_model.dart';

abstract class ProfitLossState {}

class ProfitLossInitial extends ProfitLossState {}

class ProfitLossLoading extends ProfitLossState {}

class ProfitLossLoaded extends ProfitLossState {
  final ProfitLossData profitLossData;

  ProfitLossLoaded({required this.profitLossData});
}

class ProfitLossError extends ProfitLossState {
  final String error;

  ProfitLossError({required this.error});
}