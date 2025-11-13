import '../../../data/model/revenue_summary_model.dart';

class OmsetState {
  final bool isLoading;
  final RevenueSummaryData? revenueSummary;
  final String? message;
  final String? error;

  const OmsetState({
    this.isLoading = false,
    this.revenueSummary,
    this.message,
    this.error,
  });

  OmsetState copyWith({
    bool? isLoading,
    RevenueSummaryData? revenueSummary,
    String? message,
    String? error,
  }) {
    return OmsetState(
      isLoading: isLoading ?? this.isLoading,
      revenueSummary: revenueSummary ?? this.revenueSummary,
      message: message ?? this.message,
      error: error ?? this.error,
    );
  }
}