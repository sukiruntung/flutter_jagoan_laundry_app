class AddPaymentMethodRequestModel {
  final String name;
  final String category;
  final bool isActive;

  const AddPaymentMethodRequestModel({
    required this.name,
    required this.category,
    this.isActive = true,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'category': category,
      'is_active': isActive,
    };
  }

  AddPaymentMethodRequestModel copyWith({
    String? name,
    String? category,
    bool? isActive,
  }) {
    return AddPaymentMethodRequestModel(
      name: name ?? this.name,
      category: category ?? this.category,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AddPaymentMethodRequestModel &&
        other.name == name &&
        other.category == category &&
        other.isActive == isActive;
  }

  @override
  int get hashCode {
    return name.hashCode ^ category.hashCode ^ isActive.hashCode;
  }

  @override
  String toString() {
    return 'AddPaymentMethodRequestModel(name: $name, category: $category, isActive: $isActive)';
  }
}