import '../../../data/model/consumer_report_model.dart';

class ConsumerReportState {
  final bool isLoading;
  final ConsumerReportResponse? consumerReportResponse;
  final String? message;
  final String? error;

  const ConsumerReportState({
    this.isLoading = false,
    this.consumerReportResponse,
    this.message,
    this.error,
  });

  ConsumerReportState copyWith({
    bool? isLoading,
    ConsumerReportResponse? consumerReportResponse,
    String? message,
    String? error,
  }) {
    return ConsumerReportState(
      isLoading: isLoading ?? this.isLoading,
      consumerReportResponse: consumerReportResponse ?? this.consumerReportResponse,
      message: message ?? this.message,
      error: error ?? this.error,
    );
  }
}