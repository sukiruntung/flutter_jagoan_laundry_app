class TransactionResponse {
  final bool success;
  final String message;
  final TransactionData data;
  final dynamic errors;
  final dynamic meta;

  TransactionResponse({
    required this.success,
    required this.message,
    required this.data,
    this.errors,
    this.meta,
  });

  factory TransactionResponse.fromJson(Map<String, dynamic> json) {
    return TransactionResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: TransactionData.fromJson(json['data'] ?? {}),
      errors: json['errors'],
      meta: json['meta'],
    );
  }
}

class TransactionData {
  final List<Transaction> data;
  final Links links;
  final Meta meta;

  TransactionData({
    required this.data,
    required this.links,
    required this.meta,
  });

  factory TransactionData.fromJson(Map<String, dynamic> json) {
    return TransactionData(
      data: (json['data'] as List<dynamic>? ?? [])
          .map((item) => Transaction.fromJson(item))
          .toList(),
      links: Links.fromJson(json['links'] ?? {}),
      meta: Meta.fromJson(json['meta'] ?? {}),
    );
  }
}

class Transaction {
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
  final List<TransactionItem> items;

  Transaction({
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

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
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
      checkinAt: DateTime.parse(
        json['checkin_at'] ?? DateTime.now().toIso8601String(),
      ),
      etaAt: json['eta_at'] != null ? DateTime.parse(json['eta_at']) : null,
      finishedAt: json['finished_at'] != null
          ? DateTime.parse(json['finished_at'])
          : null,
      canceledAt: json['canceled_at'] != null
          ? DateTime.parse(json['canceled_at'])
          : null,
      collectedAt: json['collected_at'] != null
          ? DateTime.parse(json['collected_at'])
          : null,
      items: (json['items'] as List<dynamic>? ?? [])
          .map((item) => TransactionItem.fromJson(item))
          .toList(),
    );
  }
}

class TransactionItem {
  final int id;
  final int serviceVariantId;
  final String? name;
  final String? unit;
  final String qty;
  final String pricePerUnitSnapshot;
  final String lineTotal;
  final String? note;

  TransactionItem({
    required this.id,
    required this.serviceVariantId,
    this.name,
    this.unit,
    required this.qty,
    required this.pricePerUnitSnapshot,
    required this.lineTotal,
    this.note,
  });

  factory TransactionItem.fromJson(Map<String, dynamic> json) {
    return TransactionItem(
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

class Links {
  final String? first;
  final String? last;
  final String? prev;
  final String? next;

  Links({this.first, this.last, this.prev, this.next});

  factory Links.fromJson(Map<String, dynamic> json) {
    return Links(
      first: json['first'],
      last: json['last'],
      prev: json['prev'],
      next: json['next'],
    );
  }
}

class Meta {
  final int currentPage;
  final int? from;
  final int lastPage;
  final List<LinkItem> links;
  final String path;
  final int perPage;
  final int? to;
  final int total;

  Meta({
    required this.currentPage,
    this.from,
    required this.lastPage,
    required this.links,
    required this.path,
    required this.perPage,
    this.to,
    required this.total,
  });

  factory Meta.fromJson(Map<String, dynamic> json) {
    return Meta(
      currentPage: json['current_page'] ?? 1,
      from: json['from'],
      lastPage: json['last_page'] ?? 1,
      links: (json['links'] as List<dynamic>? ?? [])
          .map((item) => LinkItem.fromJson(item))
          .toList(),
      path: json['path'] ?? '',
      perPage: json['per_page'] ?? 15,
      to: json['to'],
      total: json['total'] ?? 0,
    );
  }
}

class LinkItem {
  final String? url;
  final String label;
  final int? page;
  final bool active;

  LinkItem({this.url, required this.label, this.page, required this.active});

  factory LinkItem.fromJson(Map<String, dynamic> json) {
    return LinkItem(
      url: json['url'],
      label: json['label'] ?? '',
      page: json['page'],
      active: json['active'] ?? false,
    );
  }
}
