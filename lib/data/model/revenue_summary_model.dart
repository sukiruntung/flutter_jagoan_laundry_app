class RevenueSummaryResponse {
  final bool success;
  final String message;
  final RevenueSummaryData data;
  final dynamic errors;
  final dynamic meta;

  RevenueSummaryResponse({
    required this.success,
    required this.message,
    required this.data,
    this.errors,
    this.meta,
  });

  factory RevenueSummaryResponse.fromJson(Map<String, dynamic> json) {
    return RevenueSummaryResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: RevenueSummaryData.fromJson(json['data'] ?? {}),
      errors: json['errors'],
      meta: json['meta'],
    );
  }
}

class RevenueSummaryData {
  final Periode periode;
  final Omset omset;
  final TotalTransaksi totalTransaksi;
  final RataRataTransaksi rataRataTransaksi;
  final Pertumbuhan pertumbuhan;
  final List<TopLayanan> topLayanan;
  final List<TopPelanggan> topPelanggan;

  RevenueSummaryData({
    required this.periode,
    required this.omset,
    required this.totalTransaksi,
    required this.rataRataTransaksi,
    required this.pertumbuhan,
    required this.topLayanan,
    required this.topPelanggan,
  });

  factory RevenueSummaryData.fromJson(Map<String, dynamic> json) {
    return RevenueSummaryData(
      periode: Periode.fromJson(json['periode'] ?? {}),
      omset: Omset.fromJson(json['omset'] ?? {}),
      totalTransaksi: TotalTransaksi.fromJson(json['total_transaksi'] ?? {}),
      rataRataTransaksi: RataRataTransaksi.fromJson(json['rata_rata_transaksi'] ?? {}),
      pertumbuhan: Pertumbuhan.fromJson(json['pertumbuhan'] ?? {}),
      topLayanan: (json['top_layanan'] as List<dynamic>? ?? [])
          .map((item) => TopLayanan.fromJson(item))
          .toList(),
      topPelanggan: (json['top_pelanggan'] as List<dynamic>? ?? [])
          .map((item) => TopPelanggan.fromJson(item))
          .toList(),
    );
  }
}

class Periode {
  final String hariIni;
  final String bulanIni;
  final String tahunIni;

  Periode({
    required this.hariIni,
    required this.bulanIni,
    required this.tahunIni,
  });

  factory Periode.fromJson(Map<String, dynamic> json) {
    return Periode(
      hariIni: json['hari_ini'] ?? '',
      bulanIni: json['bulan_ini'] ?? '',
      tahunIni: json['tahun_ini'] ?? '',
    );
  }
}

class Omset {
  final int hariIni;
  final int bulanIni;
  final int tahunIni;

  Omset({
    required this.hariIni,
    required this.bulanIni,
    required this.tahunIni,
  });

  factory Omset.fromJson(Map<String, dynamic> json) {
    return Omset(
      hariIni: json['hari_ini'] ?? 0,
      bulanIni: json['bulan_ini'] ?? 0,
      tahunIni: json['tahun_ini'] ?? 0,
    );
  }
}

class TotalTransaksi {
  final int hariIni;
  final int bulanIni;
  final int tahunIni;

  TotalTransaksi({
    required this.hariIni,
    required this.bulanIni,
    required this.tahunIni,
  });

  factory TotalTransaksi.fromJson(Map<String, dynamic> json) {
    return TotalTransaksi(
      hariIni: json['hari_ini'] ?? 0,
      bulanIni: json['bulan_ini'] ?? 0,
      tahunIni: json['tahun_ini'] ?? 0,
    );
  }
}

class RataRataTransaksi {
  final double hariIni;
  final double bulanIni;
  final double tahunIni;

  RataRataTransaksi({
    required this.hariIni,
    required this.bulanIni,
    required this.tahunIni,
  });

  factory RataRataTransaksi.fromJson(Map<String, dynamic> json) {
    return RataRataTransaksi(
      hariIni: (json['hari_ini'] ?? 0).toDouble(),
      bulanIni: (json['bulan_ini'] ?? 0).toDouble(),
      tahunIni: (json['tahun_ini'] ?? 0).toDouble(),
    );
  }
}

class Pertumbuhan {
  final PertumbuhanDetail hariIni;
  final PertumbuhanDetail bulanIni;
  final PertumbuhanDetail tahunIni;

  Pertumbuhan({
    required this.hariIni,
    required this.bulanIni,
    required this.tahunIni,
  });

  factory Pertumbuhan.fromJson(Map<String, dynamic> json) {
    return Pertumbuhan(
      hariIni: PertumbuhanDetail.fromJson(json['hari_ini'] ?? {}),
      bulanIni: PertumbuhanDetail.fromJson(json['bulan_ini'] ?? {}),
      tahunIni: PertumbuhanDetail.fromJson(json['tahun_ini'] ?? {}),
    );
  }
}

class PertumbuhanDetail {
  final int nominal;
  final double persentase;

  PertumbuhanDetail({
    required this.nominal,
    required this.persentase,
  });

  factory PertumbuhanDetail.fromJson(Map<String, dynamic> json) {
    return PertumbuhanDetail(
      nominal: json['nominal'] ?? 0,
      persentase: (json['persentase'] ?? 0).toDouble(),
    );
  }
}

class TopLayanan {
  final String namaLayanan;
  final int totalOmset;
  final int totalTransaksi;

  TopLayanan({
    required this.namaLayanan,
    required this.totalOmset,
    required this.totalTransaksi,
  });

  factory TopLayanan.fromJson(Map<String, dynamic> json) {
    return TopLayanan(
      namaLayanan: json['nama_layanan'] ?? '',
      totalOmset: json['total_omset'] ?? 0,
      totalTransaksi: json['total_transaksi'] ?? 0,
    );
  }
}

class TopPelanggan {
  final String namaPelanggan;
  final int totalOmset;
  final int totalTransaksi;

  TopPelanggan({
    required this.namaPelanggan,
    required this.totalOmset,
    required this.totalTransaksi,
  });

  factory TopPelanggan.fromJson(Map<String, dynamic> json) {
    return TopPelanggan(
      namaPelanggan: json['nama_pelanggan'] ?? '',
      totalOmset: json['total_omset'] ?? 0,
      totalTransaksi: json['total_transaksi'] ?? 0,
    );
  }
}