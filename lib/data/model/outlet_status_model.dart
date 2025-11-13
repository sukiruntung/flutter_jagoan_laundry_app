class OutletStatusModel {
  final bool hasOutlets;
  final int outletCount;
  final bool showManageButton;
  final int userId;

  OutletStatusModel({
    required this.hasOutlets,
    required this.outletCount,
    required this.showManageButton,
    required this.userId,
  });

  factory OutletStatusModel.fromJson(Map<String, dynamic> json) {
    return OutletStatusModel(
      hasOutlets: json['has_outlets'] as bool,
      outletCount: json['outlet_count'] as int,
      showManageButton: json['show_manage_button'] as bool,
      userId: json['user_id'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'has_outlets': hasOutlets,
      'outlet_count': outletCount,
      'show_manage_button': showManageButton,
      'user_id': userId,
    };
  }

  @override
  String toString() {
    return 'OutletStatusModel(hasOutlets: $hasOutlets, outletCount: $outletCount, showManageButton: $showManageButton, userId: $userId)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is OutletStatusModel &&
        other.hasOutlets == hasOutlets &&
        other.outletCount == outletCount &&
        other.showManageButton == showManageButton &&
        other.userId == userId;
  }

  @override
  int get hashCode =>
      hasOutlets.hashCode ^
      outletCount.hashCode ^
      showManageButton.hashCode ^
      userId.hashCode;
}
