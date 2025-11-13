import 'package:freezed_annotation/freezed_annotation.dart';

part 'customer_event.freezed.dart';

@freezed
class CustomerEvent with _$CustomerEvent {
  const factory CustomerEvent.fetch({
    required int outletId,
    String? search,
    @Default(1) int page,
    @Default(15) int perPage,
    bool? isActive,
    @Default(true) bool showLoading,
    @Default(true) bool reset,
  }) = CustomerFetch;

  const factory CustomerEvent.add({
    required int outletId,
    required String name,
    required String phone,
    String? email,
    String? address,
    @Default(true) bool isActive,
  }) = CustomerAdd;

  const factory CustomerEvent.reset() = CustomerReset;
}
