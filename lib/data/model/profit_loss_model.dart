class ProfitLossModel {
  final bool success;
  final String message;
  final ProfitLossData data;
  final dynamic errors;
  final dynamic meta;

  ProfitLossModel({
    required this.success,
    required this.message,
    required this.data,
    this.errors,
    this.meta,
  });

  factory ProfitLossModel.fromJson(Map<String, dynamic> json) {
    return ProfitLossModel(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: ProfitLossData.fromJson(json['data'] ?? {}),
      errors: json['errors'],
      meta: json['meta'],
    );
  }
}

class ProfitLossData {
  final Laba laba;
  final MarginPersen marginPersen;
  final RoiPersen roiPersen;
  final RingkasanKeuangan ringkasanKeuangan;
  final RincianPengeluaran rincianPengeluaran;
  final List<PerbandinganBulanan> perbandinganBulanan;
  final MetrikUtama metrikUtama;

  ProfitLossData({
    required this.laba,
    required this.marginPersen,
    required this.roiPersen,
    required this.ringkasanKeuangan,
    required this.rincianPengeluaran,
    required this.perbandinganBulanan,
    required this.metrikUtama,
  });

  factory ProfitLossData.fromJson(Map<String, dynamic> json) {
    return ProfitLossData(
      laba: Laba.fromJson(json['laba'] ?? {}),
      marginPersen: MarginPersen.fromJson(json['margin_persen'] ?? {}),
      roiPersen: RoiPersen.fromJson(json['roi_persen'] ?? {}),
      ringkasanKeuangan: RingkasanKeuangan.fromJson(json['ringkasan_keuangan'] ?? {}),
      rincianPengeluaran: RincianPengeluaran.fromJson(json['rincian_pengeluaran'] ?? {}),
      perbandinganBulanan: (json['perbandingan_bulanan'] as List?)
              ?.map((e) => PerbandinganBulanan.fromJson(e))
              .toList() ??
          [],
      metrikUtama: MetrikUtama.fromJson(json['metrik_utama'] ?? {}),
    );
  }
}

class Laba {
  final int hariIni;
  final int bulanIni;
  final int tahunIni;

  Laba({
    required this.hariIni,
    required this.bulanIni,
    required this.tahunIni,
  });

  factory Laba.fromJson(Map<String, dynamic> json) {
    return Laba(
      hariIni: json['hari_ini'] ?? 0,
      bulanIni: json['bulan_ini'] ?? 0,
      tahunIni: json['tahun_ini'] ?? 0,
    );
  }
}

class MarginPersen {
  final double hariIni;
  final double bulanIni;
  final double tahunIni;

  MarginPersen({
    required this.hariIni,
    required this.bulanIni,
    required this.tahunIni,
  });

  factory MarginPersen.fromJson(Map<String, dynamic> json) {
    return MarginPersen(
      hariIni: (json['hari_ini'] ?? 0).toDouble(),
      bulanIni: (json['bulan_ini'] ?? 0).toDouble(),
      tahunIni: (json['tahun_ini'] ?? 0).toDouble(),
    );
  }
}

class RoiPersen {
  final double hariIni;
  final double bulanIni;
  final double tahunIni;

  RoiPersen({
    required this.hariIni,
    required this.bulanIni,
    required this.tahunIni,
  });

  factory RoiPersen.fromJson(Map<String, dynamic> json) {
    return RoiPersen(
      hariIni: (json['hari_ini'] ?? 0).toDouble(),
      bulanIni: (json['bulan_ini'] ?? 0).toDouble(),
      tahunIni: (json['tahun_ini'] ?? 0).toDouble(),
    );
  }
}

class RingkasanKeuangan {
  final KeuanganDetail hariIni;
  final KeuanganDetail bulanIni;
  final KeuanganDetail tahunIni;

  RingkasanKeuangan({
    required this.hariIni,
    required this.bulanIni,
    required this.tahunIni,
  });

  factory RingkasanKeuangan.fromJson(Map<String, dynamic> json) {
    return RingkasanKeuangan(
      hariIni: KeuanganDetail.fromJson(json['hari_ini'] ?? {}),
      bulanIni: KeuanganDetail.fromJson(json['bulan_ini'] ?? {}),
      tahunIni: KeuanganDetail.fromJson(json['tahun_ini'] ?? {}),
    );
  }
}

class KeuanganDetail {
  final int pendapatan;
  final int pengeluaran;
  final int labaBersih;

  KeuanganDetail({
    required this.pendapatan,
    required this.pengeluaran,
    required this.labaBersih,
  });

  factory KeuanganDetail.fromJson(Map<String, dynamic> json) {
    return KeuanganDetail(
      pendapatan: json['pendapatan'] ?? 0,
      pengeluaran: json['pengeluaran'] ?? 0,
      labaBersih: json['laba_bersih'] ?? 0,
    );
  }
}

class RincianPengeluaran {
  final List<PengeluaranDetail> hariIni;
  final List<PengeluaranDetail> bulanIni;
  final List<PengeluaranDetail> tahunIni;

  RincianPengeluaran({
    required this.hariIni,
    required this.bulanIni,
    required this.tahunIni,
  });

  factory RincianPengeluaran.fromJson(Map<String, dynamic> json) {
    return RincianPengeluaran(
      hariIni: (json['hari_ini'] as List?)
              ?.map((e) => PengeluaranDetail.fromJson(e))
              .toList() ??
          [],
      bulanIni: (json['bulan_ini'] as List?)
              ?.map((e) => PengeluaranDetail.fromJson(e))
              .toList() ??
          [],
      tahunIni: (json['tahun_ini'] as List?)
              ?.map((e) => PengeluaranDetail.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class PengeluaranDetail {
  final String kategori;
  final int total;

  PengeluaranDetail({
    required this.kategori,
    required this.total,
  });

  factory PengeluaranDetail.fromJson(Map<String, dynamic> json) {
    return PengeluaranDetail(
      kategori: json['kategori'] ?? '',
      total: json['total'] ?? 0,
    );
  }
}

class PerbandinganBulanan {
  final String bulanTahun;
  final int nominal;
  final double persentase;

  PerbandinganBulanan({
    required this.bulanTahun,
    required this.nominal,
    required this.persentase,
  });

  factory PerbandinganBulanan.fromJson(Map<String, dynamic> json) {
    return PerbandinganBulanan(
      bulanTahun: json['bulan_tahun'] ?? '',
      nominal: json['nominal'] ?? 0,
      persentase: (json['persentase'] ?? 0).toDouble(),
    );
  }
}

class MetrikUtama {
  final int breakEventPointNominal;
  final double costPerTransactionNominal;

  MetrikUtama({
    required this.breakEventPointNominal,
    required this.costPerTransactionNominal,
  });

  factory MetrikUtama.fromJson(Map<String, dynamic> json) {
    return MetrikUtama(
      breakEventPointNominal: json['break_event_point_nominal'] ?? 0,
      costPerTransactionNominal: (json['cost_per_transaction_nominal'] ?? 0).toDouble(),
    );
  }
}