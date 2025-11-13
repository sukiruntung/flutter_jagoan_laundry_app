import 'dart:convert';

class OutletModel {
  final int id;
  final String name;
  final String? logoPath;
  final String address;
  final String? phone;
  final bool isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? userRole;
  final Map<String, bool> userPermissions;

  const OutletModel({
    required this.id,
    required this.name,
    required this.address,
    required this.isActive,
    this.logoPath,
    this.phone,
    this.createdAt,
    this.updatedAt,
    this.userRole,
    Map<String, bool>? userPermissions,
  }) : userPermissions = userPermissions ?? const {};

  factory OutletModel.fromJson(Map<String, dynamic> json) {
    return OutletModel(
      id: json['id'] is int ? json['id'] as int : int.tryParse('${json['id']}') ?? 0,
      name: json['name'] as String? ?? '',
      logoPath: json['logo_path'] as String?,
      address: json['address'] as String? ?? '',
      phone: json['phone'] as String?,
      isActive: json['is_active'] as bool? ?? false,
      createdAt: _parseDate(json['created_at']),
      updatedAt: _parseDate(json['updated_at']),
      userRole: json['user_role'] as String?,
      userPermissions: _parsePermissions(json['user_permissions']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'logo_path': logoPath,
      'address': address,
      'phone': phone,
      'is_active': isActive,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
      'user_role': userRole,
      'user_permissions': userPermissions,
    };
  }

  OutletModel copyWith({
    int? id,
    String? name,
    String? logoPath,
    String? address,
    String? phone,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? userRole,
    Map<String, bool>? userPermissions,
  }) {
    return OutletModel(
      id: id ?? this.id,
      name: name ?? this.name,
      logoPath: logoPath ?? this.logoPath,
      address: address ?? this.address,
      phone: phone ?? this.phone,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      userRole: userRole ?? this.userRole,
      userPermissions: userPermissions ?? this.userPermissions,
    );
  }

  static DateTime? _parseDate(dynamic value) {
    if (value == null) {
      return null;
    }
    if (value is DateTime) {
      return value;
    }
    if (value is String && value.isNotEmpty) {
      return DateTime.tryParse(value);
    }
    return null;
  }

  static Map<String, bool> _parsePermissions(dynamic value) {
    if (value == null) {
      return const {};
    }
    if (value is Map<String, dynamic>) {
      return value.map((key, dynamic permissionValue) {
        final bool parsedValue;
        if (permissionValue is bool) {
          parsedValue = permissionValue;
        } else if (permissionValue is num) {
          parsedValue = permissionValue != 0;
        } else if (permissionValue is String) {
          parsedValue = permissionValue.toLowerCase() == 'true';
        } else {
          parsedValue = false;
        }
        return MapEntry(key, parsedValue);
      });
    }
    if (value is List) {
      return const {};
    }
    try {
      final decoded = json.decode('$value');
      if (decoded is Map<String, dynamic>) {
        return decoded.map((key, dynamic permissionValue) {
          final bool parsedValue;
          if (permissionValue is bool) {
            parsedValue = permissionValue;
          } else if (permissionValue is num) {
            parsedValue = permissionValue != 0;
          } else if (permissionValue is String) {
            parsedValue = permissionValue.toLowerCase() == 'true';
          } else {
            parsedValue = false;
          }
          return MapEntry(key, parsedValue);
        });
      }
    } catch (_) {
      // Ignore parsing errors and return empty permissions.
    }
    return const {};
  }

  @override
  String toString() {
    return 'OutletModel(id: $id, name: $name, address: $address, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is OutletModel &&
        other.id == id &&
        other.name == name &&
        other.logoPath == logoPath &&
        other.address == address &&
        other.phone == phone &&
        other.isActive == isActive &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt &&
        other.userRole == userRole &&
        _mapEquals(other.userPermissions, userPermissions);
  }

  @override
  int get hashCode =>
      id.hashCode ^
      name.hashCode ^
      (logoPath?.hashCode ?? 0) ^
      address.hashCode ^
      (phone?.hashCode ?? 0) ^
      isActive.hashCode ^
      (createdAt?.hashCode ?? 0) ^
      (updatedAt?.hashCode ?? 0) ^
      (userRole?.hashCode ?? 0) ^
      userPermissions.hashCode;

  static bool _mapEquals(Map<String, bool> a, Map<String, bool> b) {
    if (a.length != b.length) return false;
    for (final key in a.keys) {
      if (a[key] != b[key]) return false;
    }
    return true;
  }
}
