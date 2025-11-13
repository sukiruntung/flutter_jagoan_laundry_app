import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../data/model/order_response_model.dart';

part 'order_detail_event.freezed.dart';

@freezed
class OrderDetailEvent with _$OrderDetailEvent {
  const factory OrderDetailEvent.loadOrder({
    required Order order,
  }) = OrderDetailLoadOrder;

  const factory OrderDetailEvent.updateStatus({
    required int outletId,
    required int orderId,
    required String status,
  }) = OrderDetailUpdateStatus;

  const factory OrderDetailEvent.reset() = OrderDetailReset;
}