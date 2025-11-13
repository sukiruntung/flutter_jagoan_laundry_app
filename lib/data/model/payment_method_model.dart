class PaymentMethodModel {
  final int id;
  final int outletId;
  final String category;
  final String name;
  final String? logo;
  final String? ownerName;
  final List<String>? tags;
  final bool isActive;
  final String createdAt;
  final String updatedAt;

  const PaymentMethodModel({
    required this.id,
    required this.outletId,
    required this.category,
    required this.name,
    this.logo,
    this.ownerName,
    this.tags,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PaymentMethodModel.fromJson(Map<String, dynamic> json) {
    return PaymentMethodModel(
      id: json['id'] as int,
      outletId: json['outlet_id'] as int,
      category: json['category'] as String,
      name: json['name'] as String,
      logo: json['logo'] as String?,
      ownerName: json['owner_name'] as String?,
      tags: json['tags'] != null
          ? (json['tags'] as List<dynamic>).cast<String>()
          : null,
      isActive: json['is_active'] as bool,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'outlet_id': outletId,
      'category': category,
      'name': name,
      'logo': logo,
      'owner_name': ownerName,
      'tags': tags,
      'is_active': isActive,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  PaymentMethodModel copyWith({
    int? id,
    int? outletId,
    String? category,
    String? name,
    String? logo,
    String? ownerName,
    List<String>? tags,
    bool? isActive,
    String? createdAt,
    String? updatedAt,
  }) {
    return PaymentMethodModel(
      id: id ?? this.id,
      outletId: outletId ?? this.outletId,
      category: category ?? this.category,
      name: name ?? this.name,
      logo: logo ?? this.logo,
      ownerName: ownerName ?? this.ownerName,
      tags: tags ?? this.tags,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PaymentMethodModel &&
        other.id == id &&
        other.outletId == outletId &&
        other.category == category &&
        other.name == name &&
        other.logo == logo &&
        other.ownerName == ownerName &&
        other.tags == tags &&
        other.isActive == isActive &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        outletId.hashCode ^
        category.hashCode ^
        name.hashCode ^
        logo.hashCode ^
        ownerName.hashCode ^
        tags.hashCode ^
        isActive.hashCode ^
        createdAt.hashCode ^
        updatedAt.hashCode;
  }

  @override
  String toString() {
    return 'PaymentMethodModel(id: $id, outletId: $outletId, category: $category, name: $name, logo: $logo, ownerName: $ownerName, tags: $tags, isActive: $isActive, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}