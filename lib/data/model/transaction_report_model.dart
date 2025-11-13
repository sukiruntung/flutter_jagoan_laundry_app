class TransactionReportResponse {
  final bool success;
  final String message;
  final TransactionReportData data;
  final dynamic errors;
  final dynamic meta;

  TransactionReportResponse({
    required this.success,
    required this.message,
    required this.data,
    this.errors,
    this.meta,
  });

  factory TransactionReportResponse.fromJson(Map<String, dynamic> json) {
    return TransactionReportResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: TransactionReportData.fromJson(json['data'] ?? {}),
      errors: json['errors'],
      meta: json['meta'],
    );
  }
}

class TransactionReportData {
  final List<TransactionReportItem> data;
  final PaginationLinks links;
  final PaginationMeta meta;

  TransactionReportData({
    required this.data,
    required this.links,
    required this.meta,
  });

  factory TransactionReportData.fromJson(Map<String, dynamic> json) {
    return TransactionReportData(
      data: (json['data'] as List<dynamic>? ?? [])
          .map((item) => TransactionReportItem.fromJson(item))
          .toList(),
      links: PaginationLinks.fromJson(json['links'] ?? {}),
      meta: PaginationMeta.fromJson(json['meta'] ?? {}),
    );
  }
}

class TransactionReportItem {
  final int id;
  final int outletId;
  final int customerId;
  final String invoiceNo;
  final String status;
  final String paymentStatus;
  final int? paymentMethodId;
  final int? perfumeId;
  final int? discountId;
  final String discountValueSnapshot;
  final String subtotal;
  final String total;
  final String? notes;
  final DateTime checkinAt;
  final DateTime? etaAt;
  final DateTime? finishedAt;
  final DateTime? canceledAt;
  final DateTime? collectedAt;
  final List<TransactionReportItemDetail> items;

  TransactionReportItem({
    required this.id,
    required this.outletId,
    required this.customerId,
    required this.invoiceNo,
    required this.status,
    required this.paymentStatus,
    this.paymentMethodId,
    this.perfumeId,
    this.discountId,
    required this.discountValueSnapshot,
    required this.subtotal,
    required this.total,
    this.notes,
    required this.checkinAt,
    this.etaAt,
    this.finishedAt,
    this.canceledAt,
    this.collectedAt,
    required this.items,
  });

  factory TransactionReportItem.fromJson(Map<String, dynamic> json) {
    return TransactionReportItem(
      id: json['id'] ?? 0,
      outletId: json['outlet_id'] ?? 0,
      customerId: json['customer_id'] ?? 0,
      invoiceNo: json['invoice_no'] ?? '',
      status: json['status'] ?? '',
      paymentStatus: json['payment_status'] ?? '',
      paymentMethodId: json['payment_method_id'],
      perfumeId: json['perfume_id'],
      discountId: json['discount_id'],
      discountValueSnapshot: json['discount_value_snapshot'] ?? '0.00',
      subtotal: json['subtotal'] ?? '0.00',
      total: json['total'] ?? '0.00',
      notes: json['notes'],
      checkinAt: DateTime.parse(json['checkin_at']),
      etaAt: json['eta_at'] != null ? DateTime.parse(json['eta_at']) : null,
      finishedAt: json['finished_at'] != null ? DateTime.parse(json['finished_at']) : null,
      canceledAt: json['canceled_at'] != null ? DateTime.parse(json['canceled_at']) : null,
      collectedAt: json['collected_at'] != null ? DateTime.parse(json['collected_at']) : null,
      items: (json['items'] as List<dynamic>? ?? [])
          .map((item) => TransactionReportItemDetail.fromJson(item))
          .toList(),
    );
  }
}

class TransactionReportItemDetail {
  final int id;
  final int serviceVariantId;
  final String? name;
  final String? unit;
  final String qty;
  final String pricePerUnitSnapshot;
  final String lineTotal;
  final String? note;

  TransactionReportItemDetail({
    required this.id,
    required this.serviceVariantId,
    this.name,
    this.unit,
    required this.qty,
    required this.pricePerUnitSnapshot,
    required this.lineTotal,
    this.note,
  });

  factory TransactionReportItemDetail.fromJson(Map<String, dynamic> json) {
    return TransactionReportItemDetail(
      id: json['id'] ?? 0,
      serviceVariantId: json['service_variant_id'] ?? 0,
      name: json['name'],
      unit: json['unit'],
      qty: json['qty'] ?? '0.00',
      pricePerUnitSnapshot: json['price_per_unit_snapshot'] ?? '0.00',
      lineTotal: json['line_total'] ?? '0.00',
      note: json['note'],
    );
  }
}

class PaginationLinks {
  final String? first;
  final String? last;
  final String? prev;
  final String? next;

  PaginationLinks({
    this.first,
    this.last,
    this.prev,
    this.next,
  });

  factory PaginationLinks.fromJson(Map<String, dynamic> json) {
    return PaginationLinks(
      first: json['first'],
      last: json['last'],
      prev: json['prev'],
      next: json['next'],
    );
  }
}

class PaginationMeta {
  final int currentPage;
  final int? from;
  final int lastPage;
  final List<PaginationLink> links;
  final String path;
  final int perPage;
  final int? to;
  final int total;

  PaginationMeta({
    required this.currentPage,
    this.from,
    required this.lastPage,
    required this.links,
    required this.path,
    required this.perPage,
    this.to,
    required this.total,
  });

  factory PaginationMeta.fromJson(Map<String, dynamic> json) {
    return PaginationMeta(
      currentPage: json['current_page'] ?? 1,
      from: json['from'],
      lastPage: json['last_page'] ?? 1,
      links: (json['links'] as List<dynamic>? ?? [])
          .map((item) => PaginationLink.fromJson(item))
          .toList(),
      path: json['path'] ?? '',
      perPage: json['per_page'] ?? 15,
      to: json['to'],
      total: json['total'] ?? 0,
    );
  }
}

class PaginationLink {
  final String? url;
  final String label;
  final int? page;
  final bool active;

  PaginationLink({
    this.url,
    required this.label,
    this.page,
    required this.active,
  });

  factory PaginationLink.fromJson(Map<String, dynamic> json) {
    return PaginationLink(
      url: json['url'],
      label: json['label'] ?? '',
      page: json['page'],
      active: json['active'] ?? false,
    );
  }
}