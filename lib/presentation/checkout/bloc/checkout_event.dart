import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../data/model/customer_model.dart';
import '../../../data/model/discount_model.dart';
import '../../../data/model/perfume_model.dart';
import '../../../data/model/service_model.dart';

part 'checkout_event.freezed.dart';

@freezed
class CheckoutEvent with _$CheckoutEvent {
  const factory CheckoutEvent.reset() = CheckoutReset;

  const factory CheckoutEvent.selectCustomer(Customer? customer) = CheckoutSelectCustomer;

  const factory CheckoutEvent.addServiceItem({
    required int serviceId,
    required ServiceVariant serviceVariant,
    required double quantity,
  }) = CheckoutAddServiceItem;

  const factory CheckoutEvent.removeServiceItem(int index) = CheckoutRemoveServiceItem;

  const factory CheckoutEvent.updateServiceItemQuantity({
    required int index,
    required double quantity,
  }) = CheckoutUpdateServiceItemQuantity;

  const factory CheckoutEvent.selectPerfume(PerfumeModel? perfume) = CheckoutSelectPerfume;

  const factory CheckoutEvent.selectDiscount(DiscountModel? discount) = CheckoutSelectDiscount;

  const factory CheckoutEvent.updateNotes(String notes) = CheckoutUpdateNotes;

  const factory CheckoutEvent.submitOrder(int outletId) = CheckoutSubmitOrder;
}