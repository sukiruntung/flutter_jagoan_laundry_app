import 'package:dartz/dartz.dart';

import '../datasource/consumer_report_remote_datasource.dart';
import '../model/consumer_report_model.dart';

class ConsumerReportService {
  ConsumerReportService({ConsumerReportRemoteDatasource? remoteDatasource})
    : _remoteDatasource = remoteDatasource ?? ConsumerReportRemoteDatasource();

  final ConsumerReportRemoteDatasource _remoteDatasource;

  Future<Either<String, ConsumerReportResponse>> fetchConsumerReport({
    required String token,
    required int outletId,
    String? search,
    String? status,
    String? dateFrom,
    String? dateTo,
  }) {
    return _remoteDatasource.getConsumerReport(
      token: token,
      outletId: outletId,
      search: search,
      status: status,
      dateFrom: dateFrom,
      dateTo: dateTo,
    );
  }

  void dispose() {
    _remoteDatasource.dispose();
  }
}