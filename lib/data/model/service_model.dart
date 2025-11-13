class ServiceModel {
  final int id;
  final String name;
  final int priorityScore;
  final List<String> processSteps;
  final bool isActive;
  final List<ServiceVariant> variants;

  const ServiceModel({
    required this.id,
    required this.name,
    required this.priorityScore,
    required this.processSteps,
    required this.isActive,
    required this.variants,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      id: json['id'] is int ? json['id'] as int : int.tryParse('${json['id']}') ?? 0,
      name: json['name'] as String? ?? '',
      priorityScore: json['priority_score'] is int
          ? json['priority_score'] as int
          : int.tryParse('${json['priority_score']}') ?? 0,
      processSteps: (json['process_steps'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      isActive: json['is_active'] as bool? ?? false,
      variants: (json['variants'] as List<dynamic>?)
              ?.map((e) => ServiceVariant.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'priority_score': priorityScore,
      'process_steps': processSteps,
      'is_active': isActive,
      'variants': variants.map((e) => e.toJson()).toList(),
    };
  }

  ServiceModel copyWith({
    int? id,
    String? name,
    int? priorityScore,
    List<String>? processSteps,
    bool? isActive,
    List<ServiceVariant>? variants,
  }) {
    return ServiceModel(
      id: id ?? this.id,
      name: name ?? this.name,
      priorityScore: priorityScore ?? this.priorityScore,
      processSteps: processSteps ?? this.processSteps,
      isActive: isActive ?? this.isActive,
      variants: variants ?? this.variants,
    );
  }

  @override
  String toString() {
    return 'ServiceModel(id: $id, name: $name, priorityScore: $priorityScore, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ServiceModel &&
        other.id == id &&
        other.name == name &&
        other.priorityScore == priorityScore &&
        _listEquals(other.processSteps, processSteps) &&
        other.isActive == isActive &&
        _listEquals(other.variants, variants);
  }

  @override
  int get hashCode =>
      id.hashCode ^
      name.hashCode ^
      priorityScore.hashCode ^
      processSteps.hashCode ^
      isActive.hashCode ^
      variants.hashCode;

  static bool _listEquals<T>(List<T> a, List<T> b) {
    if (a.length != b.length) return false;
    for (int i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}

class ServiceVariant {
  final int id;
  final String name;
  final String unit;
  final String pricePerUnit;
  final int tatDurationHours;
  final String? imagePath;
  final String? note;
  final bool isActive;

  const ServiceVariant({
    required this.id,
    required this.name,
    required this.unit,
    required this.pricePerUnit,
    required this.tatDurationHours,
    this.imagePath,
    this.note,
    required this.isActive,
  });

  factory ServiceVariant.fromJson(Map<String, dynamic> json) {
    return ServiceVariant(
      id: json['id'] is int ? json['id'] as int : int.tryParse('${json['id']}') ?? 0,
      name: json['name'] as String? ?? '',
      unit: json['unit'] as String? ?? '',
      pricePerUnit: json['price_per_unit'] as String? ?? '0',
      tatDurationHours: json['tat_duration_hours'] is int
          ? json['tat_duration_hours'] as int
          : int.tryParse('${json['tat_duration_hours']}') ?? 0,
      imagePath: json['image_path'] as String?,
      note: json['note'] as String?,
      isActive: json['is_active'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'unit': unit,
      'price_per_unit': pricePerUnit,
      'tat_duration_hours': tatDurationHours,
      'image_path': imagePath,
      'note': note,
      'is_active': isActive,
    };
  }

  ServiceVariant copyWith({
    int? id,
    String? name,
    String? unit,
    String? pricePerUnit,
    int? tatDurationHours,
    String? imagePath,
    String? note,
    bool? isActive,
  }) {
    return ServiceVariant(
      id: id ?? this.id,
      name: name ?? this.name,
      unit: unit ?? this.unit,
      pricePerUnit: pricePerUnit ?? this.pricePerUnit,
      tatDurationHours: tatDurationHours ?? this.tatDurationHours,
      imagePath: imagePath ?? this.imagePath,
      note: note ?? this.note,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  String toString() {
    return 'ServiceVariant(id: $id, name: $name, unit: $unit, price: $pricePerUnit, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ServiceVariant &&
        other.id == id &&
        other.name == name &&
        other.unit == unit &&
        other.pricePerUnit == pricePerUnit &&
        other.tatDurationHours == tatDurationHours &&
        other.imagePath == imagePath &&
        other.note == note &&
        other.isActive == isActive;
  }

  @override
  int get hashCode =>
      id.hashCode ^
      name.hashCode ^
      unit.hashCode ^
      pricePerUnit.hashCode ^
      tatDurationHours.hashCode ^
      (imagePath?.hashCode ?? 0) ^
      (note?.hashCode ?? 0) ^
      isActive.hashCode;
}

class ServiceResponse {
  final bool success;
  final String message;
  final List<ServiceModel> data;
  final dynamic errors;
  final dynamic meta;

  const ServiceResponse({
    required this.success,
    required this.message,
    required this.data,
    this.errors,
    this.meta,
  });

  factory ServiceResponse.fromJson(Map<String, dynamic> json) {
    return ServiceResponse(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      data: (json['data'] as List<dynamic>?)
              ?.map((e) => ServiceModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      errors: json['errors'],
      meta: json['meta'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data.map((e) => e.toJson()).toList(),
      'errors': errors,
      'meta': meta,
    };
  }
}