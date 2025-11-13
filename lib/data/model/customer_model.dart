class CustomerResponse {
  final bool success;
  final List<Customer> data;
  final CustomerMeta meta;

  CustomerResponse({
    required this.success,
    required this.data,
    required this.meta,
  });

  factory CustomerResponse.fromJson(Map<String, dynamic> json) {
    return CustomerResponse(
      success: json['success'] ?? false,
      data: (json['data'] as List<dynamic>? ?? [])
          .map((item) => Customer.fromJson(item))
          .toList(),
      meta: CustomerMeta.fromJson(json['meta'] ?? {}),
    );
  }
}

class Customer {
  final int id;
  final int? outletId;
  final String name;
  final String phone;
  final String email;
  final String address;
  final bool? isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Customer({
    required this.id,
    this.outletId,
    required this.name,
    required this.phone,
    required this.email,
    required this.address,
    this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      id: json['id'] ?? 0,
      outletId: json['outlet_id'],
      name: json['name'] ?? '',
      phone: json['phone'] ?? '',
      email: json['email'] ?? '',
      address: json['address'] ?? '',
      isActive: json['is_active'],
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.tryParse(json['updated_at'])
          : null,
    );
  }
}

class CustomerMeta {
  final CustomerPagination pagination;

  CustomerMeta({
    required this.pagination,
  });

  factory CustomerMeta.fromJson(Map<String, dynamic> json) {
    return CustomerMeta(
      pagination: CustomerPagination.fromJson(json['pagination'] ?? {}),
    );
  }
}

class CustomerPagination {
  final int currentPage;
  final int lastPage;
  final int perPage;
  final int total;

  CustomerPagination({
    required this.currentPage,
    required this.lastPage,
    required this.perPage,
    required this.total,
  });

  factory CustomerPagination.fromJson(Map<String, dynamic> json) {
    return CustomerPagination(
      currentPage: json['current_page'] ?? 1,
      lastPage: json['last_page'] ?? 1,
      perPage: json['per_page'] ?? 15,
      total: json['total'] ?? 0,
    );
  }
}
