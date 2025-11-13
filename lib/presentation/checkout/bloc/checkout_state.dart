import '../../../data/model/customer_model.dart';
import '../../../data/model/discount_model.dart';
import '../../../data/model/order_response_model.dart';
import '../../../data/model/perfume_model.dart';
import '../../../data/model/service_model.dart';

class CheckoutState {
  const CheckoutState({
    this.selectedCustomer,
    this.serviceItems = const [],
    this.selectedPerfume,
    this.selectedDiscount,
    this.notes = '',
    this.isLoading = false,
    this.isSubmitting = false,
    this.error,
    this.message,
    this.createdOrder,
  });

  final Customer? selectedCustomer;
  final List<CheckoutServiceItem> serviceItems;
  final PerfumeModel? selectedPerfume;
  final DiscountModel? selectedDiscount;
  final String notes;
  final bool isLoading;
  final bool isSubmitting;
  final String? error;
  final String? message;
  final Order? createdOrder;

  CheckoutState copyWith({
    Customer? selectedCustomer,
    List<CheckoutServiceItem>? serviceItems,
    PerfumeModel? selectedPerfume,
    DiscountModel? selectedDiscount,
    String? notes,
    bool? isLoading,
    bool? isSubmitting,
    String? error,
    String? message,
    Order? createdOrder,
  }) {
    return CheckoutState(
      selectedCustomer: selectedCustomer ?? this.selectedCustomer,
      serviceItems: serviceItems ?? this.serviceItems,
      selectedPerfume: selectedPerfume ?? this.selectedPerfume,
      selectedDiscount: selectedDiscount ?? this.selectedDiscount,
      notes: notes ?? this.notes,
      isLoading: isLoading ?? this.isLoading,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      error: error ?? this.error,
      message: message ?? this.message,
      createdOrder: createdOrder ?? this.createdOrder,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CheckoutState &&
        other.selectedCustomer == selectedCustomer &&
        _listEquals(other.serviceItems, serviceItems) &&
        other.selectedPerfume == selectedPerfume &&
        other.selectedDiscount == selectedDiscount &&
        other.notes == notes &&
        other.isLoading == isLoading &&
        other.isSubmitting == isSubmitting &&
        other.error == error &&
        other.message == message &&
        other.createdOrder == createdOrder;
  }

  @override
  int get hashCode {
    return Object.hash(
      selectedCustomer,
      Object.hashAll(serviceItems),
      selectedPerfume,
      selectedDiscount,
      notes,
      isLoading,
      isSubmitting,
      error,
      message,
      createdOrder,
    );
  }

  bool _listEquals<T>(List<T>? a, List<T>? b) {
    if (a == null) return b == null;
    if (b == null || a.length != b.length) return false;
    for (int index = 0; index < a.length; index += 1) {
      if (a[index] != b[index]) return false;
    }
    return true;
  }
}

class CheckoutServiceItem {
  const CheckoutServiceItem({
    required this.serviceId,
    required this.serviceVariant,
    required this.quantity,
  });

  final int serviceId;
  final ServiceVariant serviceVariant;
  final double quantity;

  CheckoutServiceItem copyWith({
    int? serviceId,
    ServiceVariant? serviceVariant,
    double? quantity,
  }) {
    return CheckoutServiceItem(
      serviceId: serviceId ?? this.serviceId,
      serviceVariant: serviceVariant ?? this.serviceVariant,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CheckoutServiceItem &&
        other.serviceId == serviceId &&
        other.serviceVariant == serviceVariant &&
        other.quantity == quantity;
  }

  @override
  int get hashCode {
    return Object.hash(serviceId, serviceVariant, quantity);
  }
}