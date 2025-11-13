abstract class ProfitLossEvent {}

class ProfitLossFetchSummary extends ProfitLossEvent {
  final int outletId;

  ProfitLossFetchSummary({required this.outletId});
}