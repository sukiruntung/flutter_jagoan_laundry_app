class DailyReportResponseModel {
  final bool success;
  final String message;
  final DailyReportData data;

  DailyReportResponseModel({
    required this.success,
    required this.message,
    required this.data,
  });

  factory DailyReportResponseModel.fromJson(Map<String, dynamic> json) {
    return DailyReportResponseModel(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: DailyReportData.fromJson(json['data'] ?? {}),
    );
  }
}

class DailyReportData {
  final String date;
  final int totalTransaksiMasuk;
  final int totalTransaksiSelesai;
  final int totalTransaksiBatal;
  final int totalPendapatan;
  final int totalOmset;
  final int totalPengeluaran;

  DailyReportData({
    required this.date,
    required this.totalTransaksiMasuk,
    required this.totalTransaksiSelesai,
    required this.totalTransaksiBatal,
    required this.totalPendapatan,
    required this.totalOmset,
    required this.totalPengeluaran,
  });

  factory DailyReportData.fromJson(Map<String, dynamic> json) {
    return DailyReportData(
      date: json['date'] ?? '',
      totalTransaksiMasuk: json['total_transaksi_masuk'] ?? 0,
      totalTransaksiSelesai: json['total_transaksi_selesai'] ?? 0,
      totalTransaksiBatal: json['total_transaksi_batal'] ?? 0,
      totalPendapatan: json['total_pendapatan'] ?? 0,
      totalOmset: json['total_omset'] ?? 0,
      totalPengeluaran: json['total_pengeluaran'] ?? 0,
    );
  }
}