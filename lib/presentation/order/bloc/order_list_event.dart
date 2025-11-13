import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_list_event.freezed.dart';

@freezed
class OrderListEvent with _$OrderListEvent {
  const factory OrderListEvent.fetch({
    required int outletId,
    String? tab,
    @Default(1) int page,
    @Default(true) bool showLoading,
    @Default(true) bool reset,
  }) = OrderListFetch;

  const factory OrderListEvent.reset() = OrderListReset;
}