abstract class DiscountEvent {
  const DiscountEvent();
}

class DiscountFetch extends DiscountEvent {
  final String token;
  final int outletId;

  const DiscountFetch({
    required this.token,
    required this.outletId,
  });
}

class DiscountCreate extends DiscountEvent {
  final String token;
  final int outletId;
  final String name;
  final String type;
  final dynamic value;
  final String? note;
  final bool isActive;

  const DiscountCreate({
    required this.token,
    required this.outletId,
    required this.name,
    required this.type,
    required this.value,
    this.note,
    required this.isActive,
  });
}

class DiscountUpdate extends DiscountEvent {
  final String token;
  final int outletId;
  final int discountId;
  final String name;
  final String type;
  final dynamic value;
  final String? note;
  final bool isActive;

  const DiscountUpdate({
    required this.token,
    required this.outletId,
    required this.discountId,
    required this.name,
    required this.type,
    required this.value,
    this.note,
    required this.isActive,
  });
}

class DiscountDelete extends DiscountEvent {
  final String token;
  final int outletId;
  final int discountId;

  const DiscountDelete({
    required this.token,
    required this.outletId,
    required this.discountId,
  });
}

class DiscountReset extends DiscountEvent {
  const DiscountReset();
}