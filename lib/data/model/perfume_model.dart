class PerfumeModel {
  final int id;
  final String name;
  final String? note;
  final bool isActive;

  const PerfumeModel({
    required this.id,
    required this.name,
    this.note,
    required this.isActive,
  });

  factory PerfumeModel.fromJson(Map<String, dynamic> json) {
    return PerfumeModel(
      id: json['id'] as int,
      name: json['name'] as String,
      note: json['note'] as String?,
      isActive: json['is_active'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'note': note,
      'is_active': isActive,
    };
  }

  PerfumeModel copyWith({
    int? id,
    String? name,
    String? note,
    bool? isActive,
  }) {
    return PerfumeModel(
      id: id ?? this.id,
      name: name ?? this.name,
      note: note ?? this.note,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PerfumeModel &&
        other.id == id &&
        other.name == name &&
        other.note == note &&
        other.isActive == isActive;
  }

  @override
  int get hashCode {
    return id.hashCode ^ name.hashCode ^ note.hashCode ^ isActive.hashCode;
  }

  @override
  String toString() {
    return 'PerfumeModel(id: $id, name: $name, note: $note, isActive: $isActive)';
  }
}