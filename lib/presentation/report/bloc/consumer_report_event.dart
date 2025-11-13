abstract class ConsumerReportEvent {
  const ConsumerReportEvent();
}

class ConsumerReportFetch extends ConsumerReportEvent {
  final int outletId;
  final String? search;
  final String? status;
  final String? dateFrom;
  final String? dateTo;

  const ConsumerReportFetch({
    required this.outletId,
    this.search,
    this.status,
    this.dateFrom,
    this.dateTo,
  });
}

class ConsumerReportReset extends ConsumerReportEvent {}