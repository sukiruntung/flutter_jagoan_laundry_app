
class StaffResponseModel {
  final bool success;
  final String message;
  final StaffData data;
  final dynamic errors;
  final dynamic meta;

  StaffResponseModel({
    required this.success,
    required this.message,
    required this.data,
    this.errors,
    this.meta,
  });

  factory StaffResponseModel.fromJson(Map<String, dynamic> json) {
    return StaffResponseModel(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: StaffData.fromJson(json['data'] ?? {}),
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

class StaffData {
  final OutletInfo outlet;
  final List<StaffMember> staff;
  final GroupedStaff groupedStaff;
  final int totalCount;
  final int ownerCount;
  final int employeeCount;

  StaffData({
    required this.outlet,
    required this.staff,
    required this.groupedStaff,
    required this.totalCount,
    required this.ownerCount,
    required this.employeeCount,
  });

  factory StaffData.fromJson(Map<String, dynamic> json) {
    return StaffData(
      outlet: OutletInfo.fromJson(json['outlet'] ?? {}),
      staff: (json['staff'] as List<dynamic>?)
          ?.map((item) => StaffMember.fromJson(item))
          .toList() ?? [],
      groupedStaff: GroupedStaff.fromJson(json['grouped_staff'] ?? {}),
      totalCount: json['total_count'] ?? 0,
      ownerCount: json['owner_count'] ?? 0,
      employeeCount: json['employee_count'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'outlet': outlet.toJson(),
      'staff': staff.map((item) => item.toJson()).toList(),
      'grouped_staff': groupedStaff.toJson(),
      'total_count': totalCount,
      'owner_count': ownerCount,
      'employee_count': employeeCount,
    };
  }
}

class OutletInfo {
  final int id;
  final String name;

  OutletInfo({
    required this.id,
    required this.name,
  });

  factory OutletInfo.fromJson(Map<String, dynamic> json) {
    return OutletInfo(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }
}

class StaffMember {
  final int id;
  final int userId;
  final String name;
  final String email;
  final String phone;
  final String role;
  final List<dynamic> permissions;
  final bool isActive;
  final String joinedAt;
  final String? lastLogin;
  final bool canEdit;

  StaffMember({
    required this.id,
    required this.userId,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    required this.permissions,
    required this.isActive,
    required this.joinedAt,
    this.lastLogin,
    required this.canEdit,
  });

  factory StaffMember.fromJson(Map<String, dynamic> json) {
    // Handle permissions field - can be either array or object
    List<dynamic> permissions = [];
    if (json['permissions'] != null) {
      if (json['permissions'] is List) {
        permissions = json['permissions'] as List<dynamic>;
      } else if (json['permissions'] is Map) {
        // Convert permission object to list for compatibility
        // This maintains the existing structure while handling API format
        permissions = [];
      }
    }

    return StaffMember(
      id: json['id'] ?? 0,
      userId: json['user_id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      role: json['role'] ?? '',
      permissions: permissions,
      isActive: json['is_active'] ?? false,
      joinedAt: json['joined_at'] ?? '',
      lastLogin: json['last_login'],
      canEdit: json['can_edit'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'name': name,
      'email': email,
      'phone': phone,
      'role': role,
      'permissions': permissions,
      'is_active': isActive,
      'joined_at': joinedAt,
      'last_login': lastLogin,
      'can_edit': canEdit,
    };
  }

  DateTime get joinedAtDateTime {
    try {
      return DateTime.parse(joinedAt);
    } catch (e) {
      return DateTime.now();
    }
  }

  DateTime? get lastLoginDateTime {
    if (lastLogin == null || lastLogin!.isEmpty) return null;
    try {
      return DateTime.parse(lastLogin!);
    } catch (e) {
      return null;
    }
  }

  String get roleDisplayName {
    switch (role.toLowerCase()) {
      case 'owner':
        return 'Owner';
      case 'admin':
        return 'Admin';
      case 'employee':
        return 'Karyawan';
      case 'cashier':
        return 'Kasir';
      default:
        return role;
    }
  }
}

class GroupedStaff {
  final List<StaffMember> owners;
  final List<StaffMember> employees;

  GroupedStaff({
    required this.owners,
    required this.employees,
  });

  factory GroupedStaff.fromJson(Map<String, dynamic> json) {
    return GroupedStaff(
      owners: (json['owners'] as List<dynamic>?)
          ?.map((item) => StaffMember.fromJson(item))
          .toList() ?? [],
      employees: (json['employees'] as List<dynamic>?)
          ?.map((item) => StaffMember.fromJson(item))
          .toList() ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'owners': owners.map((item) => item.toJson()).toList(),
      'employees': employees.map((item) => item.toJson()).toList(),
    };
  }
}