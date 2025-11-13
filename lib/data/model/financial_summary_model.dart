class FinancialSummaryResponse {
  final bool success;
  final String message;
  final FinancialSummaryData data;
  final dynamic errors;
  final dynamic meta;

  FinancialSummaryResponse({
    required this.success,
    required this.message,
    required this.data,
    this.errors,
    this.meta,
  });

  factory FinancialSummaryResponse.fromJson(Map<String, dynamic> json) {
    return FinancialSummaryResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: FinancialSummaryData.fromJson(json['data'] ?? {}),
      errors: json['errors'],
      meta: json['meta'],
    );
  }
}

class FinancialSummaryData {
  final String date;
  final int totalKeuangan;
  final int pendapatan;
  final int pengeluaran;
  final List<RecentTransaction> transaksiTerakhir;

  FinancialSummaryData({
    required this.date,
    required this.totalKeuangan,
    required this.pendapatan,
    required this.pengeluaran,
    required this.transaksiTerakhir,
  });

  factory FinancialSummaryData.fromJson(Map<String, dynamic> json) {
    return FinancialSummaryData(
      date: json['date'] ?? '',
      totalKeuangan: json['total_keuangan'] ?? 0,
      pendapatan: json['pendapatan'] ?? 0,
      pengeluaran: json['pengeluaran'] ?? 0,
      transaksiTerakhir: (json['transaksi_terakhir'] as List<dynamic>? ?? [])
          .map((item) => RecentTransaction.fromJson(item))
          .toList(),
    );
  }
}

class RecentTransaction {
  final String namaService;
  final String namaPelanggan;
  final int totalHarga;
  final String statusPembayaran;
  final String tipe;
  final String waktu;
  final String description;

  RecentTransaction({
    required this.namaService,
    required this.namaPelanggan,
    required this.totalHarga,
    required this.statusPembayaran,
    required this.tipe,
    required this.waktu,
    required this.description,
  });

  factory RecentTransaction.fromJson(Map<String, dynamic> json) {
    return RecentTransaction(
      namaService: json['nama_service'] ?? '',
      namaPelanggan: json['nama_pelanggan'] ?? '',
      totalHarga: json['total_harga'] ?? 0,
      statusPembayaran: json['status_pembayaran'] ?? '',
      tipe: json['tipe'] ?? '',
      waktu: json['waktu'] ?? '',
      description: json['description'] ?? '',
    );
  }
}