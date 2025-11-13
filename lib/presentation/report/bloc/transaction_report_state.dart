import '../../../data/model/transaction_report_model.dart';

class TransactionReportState {
  final bool isLoading;
  final TransactionReportData? transactionReport;
  final String? message;
  final String? error;

  const TransactionReportState({
    this.isLoading = false,
    this.transactionReport,
    this.message,
    this.error,
  });

  TransactionReportState copyWith({
    bool? isLoading,
    TransactionReportData? transactionReport,
    String? message,
    String? error,
  }) {
    return TransactionReportState(
      isLoading: isLoading ?? this.isLoading,
      transactionReport: transactionReport ?? this.transactionReport,
      message: message ?? this.message,
      error: error ?? this.error,
    );
  }
}