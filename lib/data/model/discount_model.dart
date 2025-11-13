class DiscountModel {
  final int id;
  final String name;
  final String type; // "percent" or "nominal"
  final String value; // stored as string from API
  final String? note;
  final bool isActive;

  const DiscountModel({
    required this.id,
    required this.name,
    required this.type,
    required this.value,
    this.note,
    required this.isActive,
  });

  factory DiscountModel.fromJson(Map<String, dynamic> json) {
    return DiscountModel(
      id: json['id'] as int,
      name: json['name'] as String,
      type: json['type'] as String,
      value: json['value'] as String,
      note: json['note'] as String?,
      isActive: json['is_active'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'value': value,
      'note': note,
      'is_active': isActive,
    };
  }

  // Helper getters
  double get numericValue {
    return double.tryParse(value) ?? 0.0;
  }

  bool get isPercentType => type.toLowerCase() == 'percent';
  bool get isNominalType => type.toLowerCase() == 'nominal';

  String get formattedValue {
    if (isPercentType) {
      return '${numericValue.toStringAsFixed(0)}%';
    } else {
      return 'Rp ${_formatCurrency(numericValue)}';
    }
  }

  String _formatCurrency(double amount) {
    return amount.toInt().toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    );
  }

  DiscountModel copyWith({
    int? id,
    String? name,
    String? type,
    String? value,
    String? note,
    bool? isActive,
  }) {
    return DiscountModel(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      value: value ?? this.value,
      note: note ?? this.note,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DiscountModel &&
        other.id == id &&
        other.name == name &&
        other.type == type &&
        other.value == value &&
        other.note == note &&
        other.isActive == isActive;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        type.hashCode ^
        value.hashCode ^
        note.hashCode ^
        isActive.hashCode;
  }

  @override
  String toString() {
    return 'DiscountModel(id: $id, name: $name, type: $type, value: $value, note: $note, isActive: $isActive)';
  }
}