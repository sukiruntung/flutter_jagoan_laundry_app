import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../data/model/outlet_model.dart';

part 'outlet_event.freezed.dart';

@freezed
class OutletEvent with _$OutletEvent {
  const factory OutletEvent.checkStatus({required String token}) =
      OutletCheckStatus;

  const factory OutletEvent.loadCached() = OutletLoadCached;

  const factory OutletEvent.fetchOutlets({
    String? token,
    @Default(true) bool showLoading,
  }) = OutletFetchOutlets;

  const factory OutletEvent.addOutlet({
    String? token,
    required String name,
    required String address,
    String? phone,
  }) = OutletAddOutlet;

  const factory OutletEvent.selectOutlet({
    required OutletModel outlet,
    @Default(false) bool navigateToHome,
  }) = OutletSelectOutlet;

  const factory OutletEvent.reset() = OutletReset;
}
