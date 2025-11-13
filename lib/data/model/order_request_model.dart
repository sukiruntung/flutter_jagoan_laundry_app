class OrderRequestModel {
  final String customerName;
  final String customerPhone;
  final List<OrderItemRequest> items;
  final int? customerId;
  final int? discountId;
  final int? perfumeId;
  final String? notes;

  OrderRequestModel({
    required this.customerName,
    required this.customerPhone,
    required this.items,
    this.customerId,
    this.discountId,
    this.perfumeId,
    this.notes,
  });

  Map<String, dynamic> toJson() {
    return {
      'customer_name': customerName,
      'customer_phone': customerPhone,
      'items': items.map((item) => item.toJson()).toList(),
      if (customerId != null) 'customer_id': customerId,
      if (discountId != null) 'discount_id': discountId,
      if (perfumeId != null) 'perfume_id': perfumeId,
      if (notes != null && notes!.isNotEmpty) 'notes': notes,
    };
  }
}

class OrderItemRequest {
  final int serviceId;
  final int serviceVariantId;
  final int? perfumeId;
  final int qty;

  OrderItemRequest({
    required this.serviceId,
    required this.serviceVariantId,
    this.perfumeId,
    required this.qty,
  });

  Map<String, dynamic> toJson() {
    return {
      'service_id': serviceId,
      'service_variant_id': serviceVariantId,
      if (perfumeId != null) 'perfume_id': perfumeId,
      'qty': qty,
    };
  }
}
