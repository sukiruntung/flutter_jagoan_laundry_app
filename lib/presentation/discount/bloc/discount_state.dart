import '../../../data/model/discount_model.dart';

abstract class DiscountState {
  const DiscountState();
}

class DiscountInitial extends DiscountState {
  const DiscountInitial();
}

class DiscountLoading extends DiscountState {
  const DiscountLoading();
}

class DiscountSuccess extends DiscountState {
  final List<DiscountModel> discounts;
  final String? message;

  const DiscountSuccess({
    required this.discounts,
    this.message,
  });
}

class DiscountFailed extends DiscountState {
  final String message;

  const DiscountFailed({
    required this.message,
  });
}

class DiscountOperationLoading extends DiscountState {
  const DiscountOperationLoading();
}

class DiscountOperationSuccess extends DiscountState {
  final DiscountModel? discount;
  final String message;

  const DiscountOperationSuccess({
    this.discount,
    required this.message,
  });
}

class DiscountOperationFailed extends DiscountState {
  final String message;

  const DiscountOperationFailed({
    required this.message,
  });
}