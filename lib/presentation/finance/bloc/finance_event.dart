abstract class FinanceEvent {}

class FinanceFetchSummary extends FinanceEvent {
  final int outletId;

  FinanceFetchSummary({required this.outletId});
}

class FinanceReset extends FinanceEvent {}