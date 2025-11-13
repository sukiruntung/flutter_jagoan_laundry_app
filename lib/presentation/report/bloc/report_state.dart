import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../data/model/daily_report_model.dart';

part 'report_state.freezed.dart';

@freezed
abstract class ReportState with _$ReportState {
  const factory ReportState({
    @Default(false) bool isLoading,
    DailyReportData? dailyReport,
    String? message,
    String? error,
  }) = _ReportState;

  const ReportState._();
}