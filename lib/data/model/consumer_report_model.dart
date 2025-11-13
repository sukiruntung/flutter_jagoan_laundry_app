class ConsumerReportResponse {
  final bool success;
  final String message;
  final ConsumerReportData data;
  final dynamic errors;
  final dynamic meta;

  ConsumerReportResponse({
    required this.success,
    required this.message,
    required this.data,
    this.errors,
    this.meta,
  });

  factory ConsumerReportResponse.fromJson(Map<String, dynamic> json) {
    return ConsumerReportResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: ConsumerReportData.fromJson(json['data'] ?? {}),
      errors: json['errors'],
      meta: json['meta'],
    );
  }
}

class ConsumerReportData {
  final TotalPelanggan totalPelanggan;
  final List<ConsumerReportCustomer> customers;
  final ConsumerReportMeta meta;
  final ConsumerReportFilter filter;

  ConsumerReportData({
    required this.totalPelanggan,
    required this.customers,
    required this.meta,
    required this.filter,
  });

  factory ConsumerReportData.fromJson(Map<String, dynamic> json) {
    return ConsumerReportData(
      totalPelanggan: TotalPelanggan.fromJson(json['total_pelanggan'] ?? {}),
      customers: (json['data'] as List<dynamic>? ?? [])
          .map((item) => ConsumerReportCustomer.fromJson(item))
          .toList(),
      meta: ConsumerReportMeta.fromJson(json['meta'] ?? {}),
      filter: ConsumerReportFilter.fromJson(json['filter'] ?? {}),
    );
  }
}

class TotalPelanggan {
  final int semua;
  final int aktif;
  final int nonAktif;

  TotalPelanggan({
    required this.semua,
    required this.aktif,
    required this.nonAktif,
  });

  factory TotalPelanggan.fromJson(Map<String, dynamic> json) {
    return TotalPelanggan(
      semua: json['semua'] ?? 0,
      aktif: json['aktif'] ?? 0,
      nonAktif: json['non_aktif'] ?? 0,
    );
  }
}

class ConsumerReportCustomer {
  final int id;
  final String nama;
  final String nomorTelepon;
  final String email;
  final String status;
  final String alamat;
  final String tanggalBergabung;

  ConsumerReportCustomer({
    required this.id,
    required this.nama,
    required this.nomorTelepon,
    required this.email,
    required this.status,
    required this.alamat,
    required this.tanggalBergabung,
  });

  factory ConsumerReportCustomer.fromJson(Map<String, dynamic> json) {
    return ConsumerReportCustomer(
      id: json['id'] ?? 0,
      nama: json['nama'] ?? '',
      nomorTelepon: json['nomor_telepon'] ?? '',
      email: json['email'] ?? '',
      status: json['status'] ?? '',
      alamat: json['alamat'] ?? '',
      tanggalBergabung: json['tanggal_bergabung'] ?? '',
    );
  }
}

class ConsumerReportMeta {
  final int currentPage;
  final int from;
  final int lastPage;
  final String path;
  final int perPage;
  final int to;
  final int total;

  ConsumerReportMeta({
    required this.currentPage,
    required this.from,
    required this.lastPage,
    required this.path,
    required this.perPage,
    required this.to,
    required this.total,
  });

  factory ConsumerReportMeta.fromJson(Map<String, dynamic> json) {
    return ConsumerReportMeta(
      currentPage: json['current_page'] ?? 1,
      from: json['from'] ?? 1,
      lastPage: json['last_page'] ?? 1,
      path: json['path'] ?? '',
      perPage: json['per_page'] ?? 15,
      to: json['to'] ?? 1,
      total: json['total'] ?? 0,
    );
  }
}

class ConsumerReportFilter {
  final String search;
  final String status;
  final String dateFrom;
  final String dateTo;

  ConsumerReportFilter({
    required this.search,
    required this.status,
    required this.dateFrom,
    required this.dateTo,
  });

  factory ConsumerReportFilter.fromJson(Map<String, dynamic> json) {
    return ConsumerReportFilter(
      search: json['search'] ?? '',
      status: json['status'] ?? '',
      dateFrom: json['date_from'] ?? '',
      dateTo: json['date_to'] ?? '',
    );
  }
}