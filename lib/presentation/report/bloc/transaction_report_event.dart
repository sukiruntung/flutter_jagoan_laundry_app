abstract class TransactionReportEvent {}

class TransactionReportFetchTransactionReport extends TransactionReportEvent {
  final int outletId;
  final String? statusPesanan;
  final String? statusPembayaran;
  final String? tanggalMulai;
  final String? tanggalAkhir;
  final int? page;

  TransactionReportFetchTransactionReport({
    required this.outletId,
    this.statusPesanan,
    this.statusPembayaran,
    this.tanggalMulai,
    this.tanggalAkhir,
    this.page,
  });
}

class TransactionReportReset extends TransactionReportEvent {}