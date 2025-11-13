class ExpenseRequestModel {
  final String kategori;
  final int amount;
  final String description;
  final String date;

  ExpenseRequestModel({
    required this.kategori,
    required this.amount,
    required this.description,
    required this.date,
  });

  Map<String, dynamic> toJson() {
    return {
      'kategori': kategori,
      'amount': amount,
      'description': description,
      'date': date,
    };
  }
}

class ExpenseResponseModel {
  final bool success;
  final String message;
  final ExpenseData data;

  ExpenseResponseModel({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ExpenseResponseModel.fromJson(Map<String, dynamic> json) {
    return ExpenseResponseModel(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: ExpenseData.fromJson(json['data'] ?? {}),
    );
  }
}

class ExpenseData {
  final int id;
  final int outletId;
  final String kategori;
  final String amount;
  final String description;
  final String date;
  final String createdAt;
  final String updatedAt;
  final OutletData outlet;

  ExpenseData({
    required this.id,
    required this.outletId,
    required this.kategori,
    required this.amount,
    required this.description,
    required this.date,
    required this.createdAt,
    required this.updatedAt,
    required this.outlet,
  });

  factory ExpenseData.fromJson(Map<String, dynamic> json) {
    return ExpenseData(
      id: json['id'] ?? 0,
      outletId: json['outlet_id'] ?? 0,
      kategori: json['kategori'] ?? '',
      amount: json['amount'] ?? '0.00',
      description: json['description'] ?? '',
      date: json['date'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      outlet: OutletData.fromJson(json['outlet'] ?? {}),
    );
  }
}

class OutletData {
  final int id;
  final String name;

  OutletData({
    required this.id,
    required this.name,
  });

  factory OutletData.fromJson(Map<String, dynamic> json) {
    return OutletData(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
    );
  }
}