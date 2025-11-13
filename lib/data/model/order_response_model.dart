import 'customer_model.dart';

class OrderResponse {
  final bool success;
  final String message;
  final Order data;

  OrderResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory OrderResponse.fromJson(Map<String, dynamic> json) {
    return OrderResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: Order.fromJson(json['data'] ?? {}),
    );
  }
}

class Order {
  final int id;
  final int outletId;
  final int customerId;
  final Customer? customer;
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
  final String checkinAt;
  final String? etaAt;
  final String? finishedAt;
  final String? canceledAt;
  final String? collectedAt;
  final List<OrderItem> items;

  Order({
    required this.id,
    required this.outletId,
    required this.customerId,
    this.customer,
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

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] ?? 0,
      outletId: json['outlet_id'] ?? 0,
      customerId: json['customer_id'] ?? 0,
      customer: json['customer'] != null ? Customer.fromJson(json['customer']) : null,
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
      checkinAt: json['checkin_at'] ?? '',
      etaAt: json['eta_at'],
      finishedAt: json['finished_at'],
      canceledAt: json['canceled_at'],
      collectedAt: json['collected_at'],
      items: (json['items'] as List<dynamic>?)
          ?.map((item) => OrderItem.fromJson(item))
          .toList() ?? [],
    );
  }
}

class OrderItem {
  final int id;
  final int serviceVariantId;
  final String? name;
  final String? unit;
  final String qty;
  final String pricePerUnitSnapshot;
  final String lineTotal;
  final String? note;

  OrderItem({
    required this.id,
    required this.serviceVariantId,
    this.name,
    this.unit,
    required this.qty,
    required this.pricePerUnitSnapshot,
    required this.lineTotal,
    this.note,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      id: json['id'] ?? 0,
      serviceVariantId: json['service_variant_id'] ?? 0,
      name: json['name'],
      unit: json['unit'],
      qty: json['qty'] ?? '0',
      pricePerUnitSnapshot: json['price_per_unit_snapshot'] ?? '0.00',
      lineTotal: json['line_total'] ?? '0.00',
      note: json['note'],
    );
  }
}

class OrdersListResponse {
  final bool success;
  final String message;
  final OrdersListData data;

  OrdersListResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory OrdersListResponse.fromJson(Map<String, dynamic> json) {
    return OrdersListResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: OrdersListData.fromJson(json['data'] ?? {}),
    );
  }
}

class OrdersListData {
  final List<Order> data;
  final Links links;
  final Meta meta;

  OrdersListData({
    required this.data,
    required this.links,
    required this.meta,
  });

  factory OrdersListData.fromJson(Map<String, dynamic> json) {
    return OrdersListData(
      data: (json['data'] as List<dynamic>?)
          ?.map((item) => Order.fromJson(item))
          .toList() ?? [],
      links: Links.fromJson(json['links'] ?? {}),
      meta: Meta.fromJson(json['meta'] ?? {}),
    );
  }
}

class Links {
  final String? first;
  final String? last;
  final String? prev;
  final String? next;

  Links({
    this.first,
    this.last,
    this.prev,
    this.next,
  });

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
  final List<MetaLink> links;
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
      links: (json['links'] as List<dynamic>?)
          ?.map((item) => MetaLink.fromJson(item))
          .toList() ?? [],
      path: json['path'] ?? '',
      perPage: json['per_page'] ?? 15,
      to: json['to'],
      total: json['total'] ?? 0,
    );
  }
}

class MetaLink {
  final String? url;
  final String label;
  final int? page;
  final bool active;

  MetaLink({
    this.url,
    required this.label,
    this.page,
    required this.active,
  });

  factory MetaLink.fromJson(Map<String, dynamic> json) {
    return MetaLink(
      url: json['url'],
      label: json['label'] ?? '',
      page: json['page'],
      active: json['active'] ?? false,
    );
  }
}