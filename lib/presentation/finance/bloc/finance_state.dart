import '../../../data/model/financial_summary_model.dart';

class FinanceState {
  final bool isLoading;
  final FinancialSummaryData? financialSummary;
  final String? message;
  final String? error;

  const FinanceState({
    this.isLoading = false,
    this.financialSummary,
    this.message,
    this.error,
  });

  FinanceState copyWith({
    bool? isLoading,
    FinancialSummaryData? financialSummary,
    String? message,
    String? error,
  }) {
    return FinanceState(
      isLoading: isLoading ?? this.isLoading,
      financialSummary: financialSummary ?? this.financialSummary,
      message: message ?? this.message,
      error: error ?? this.error,
    );
  }
}