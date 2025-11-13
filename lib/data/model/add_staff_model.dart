class AddStaffRequestModel {
  final String name;
  final String phone;
  final String email;
  final String role;
  final String password;
  final String passwordConfirmation;
  final String address;
  final List<bool> permissions;

  AddStaffRequestModel({
    required this.name,
    required this.phone,
    required this.email,
    required this.role,
    required this.password,
    required this.passwordConfirmation,
    required this.address,
    required this.permissions,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'phone': phone,
      'email': email,
      'role': role.toLowerCase(),
      'password': password,
      'password_confirmation': passwordConfirmation,
      'address': address,
      'permissions': permissions,
    };
  }
}

class AddStaffResponseModel {
  final bool success;
  final String message;
  final AddStaffData data;
  final dynamic errors;
  final dynamic meta;

  AddStaffResponseModel({
    required this.success,
    required this.message,
    required this.data,
    this.errors,
    this.meta,
  });

  factory AddStaffResponseModel.fromJson(Map<String, dynamic> json) {
    return AddStaffResponseModel(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: AddStaffData.fromJson(json['data'] ?? {}),
      errors: json['errors'],
      meta: json['meta'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data.toJson(),
      'errors': errors,
      'meta': meta,
    };
  }
}

class AddStaffData {
  final UserOutlet userOutlet;
  final User user;

  AddStaffData({
    required this.userOutlet,
    required this.user,
  });

  factory AddStaffData.fromJson(Map<String, dynamic> json) {
    return AddStaffData(
      userOutlet: UserOutlet.fromJson(json['user_outlet'] ?? {}),
      user: User.fromJson(json['user'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_outlet': userOutlet.toJson(),
      'user': user.toJson(),
    };
  }
}

class UserOutlet {
  final int id;
  final String role;
  final PermissionsJson permissionsJson;
  final bool isActive;
  final String createdAt;
  final String updatedAt;
  final User user;
  final Outlet outlet;

  UserOutlet({
    required this.id,
    required this.role,
    required this.permissionsJson,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
    required this.user,
    required this.outlet,
  });

  factory UserOutlet.fromJson(Map<String, dynamic> json) {
    return UserOutlet(
      id: json['id'] ?? 0,
      role: json['role'] ?? '',
      permissionsJson: PermissionsJson.fromJson(json['permissions_json'] ?? {}),
      isActive: json['is_active'] ?? false,
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      user: User.fromJson(json['user'] ?? {}),
      outlet: Outlet.fromJson(json['outlet'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'role': role,
      'permissions_json': permissionsJson.toJson(),
      'is_active': isActive,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'user': user.toJson(),
      'outlet': outlet.toJson(),
    };
  }
}

class PermissionsJson {
  final bool createOrder;
  final bool cancelOrder;
  final bool createExpense;
  final bool manageServices;
  final bool manageCustomers;
  final bool manageEmployees;
  final bool viewRevenue;
  final bool viewReportTx;
  final bool viewReportFinance;
  final bool viewReportCustomer;

  PermissionsJson({
    required this.createOrder,
    required this.cancelOrder,
    required this.createExpense,
    required this.manageServices,
    required this.manageCustomers,
    required this.manageEmployees,
    required this.viewRevenue,
    required this.viewReportTx,
    required this.viewReportFinance,
    required this.viewReportCustomer,
  });

  factory PermissionsJson.fromJson(Map<String, dynamic> json) {
    return PermissionsJson(
      createOrder: json['create_order'] ?? false,
      cancelOrder: json['cancel_order'] ?? false,
      createExpense: json['create_expense'] ?? false,
      manageServices: json['manage_services'] ?? false,
      manageCustomers: json['manage_customers'] ?? false,
      manageEmployees: json['manage_employees'] ?? false,
      viewRevenue: json['view_revenue'] ?? false,
      viewReportTx: json['view_report_tx'] ?? false,
      viewReportFinance: json['view_report_finance'] ?? false,
      viewReportCustomer: json['view_report_customer'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'create_order': createOrder,
      'cancel_order': cancelOrder,
      'create_expense': createExpense,
      'manage_services': manageServices,
      'manage_customers': manageCustomers,
      'manage_employees': manageEmployees,
      'view_revenue': viewRevenue,
      'view_report_tx': viewReportTx,
      'view_report_finance': viewReportFinance,
      'view_report_customer': viewReportCustomer,
    };
  }
}

class User {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String? address;
  final bool isActive;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.address,
    required this.isActive,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      address: json['address'],
      isActive: json['is_active'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'address': address,
      'is_active': isActive,
    };
  }
}

class Outlet {
  final int id;
  final String name;
  final bool isActive;

  Outlet({
    required this.id,
    required this.name,
    required this.isActive,
  });

  factory Outlet.fromJson(Map<String, dynamic> json) {
    return Outlet(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      isActive: json['is_active'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'is_active': isActive,
    };
  }
}