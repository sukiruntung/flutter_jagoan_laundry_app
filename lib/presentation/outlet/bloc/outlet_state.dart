import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../data/model/outlet_model.dart';
import '../../../data/model/outlet_status_model.dart';

part 'outlet_state.freezed.dart';

@freezed
class OutletState with _$OutletState {
  const factory OutletState.initial() = OutletInitial;

  const factory OutletState.loading() = OutletLoading;

  const factory OutletState.success(OutletStatusModel outletStatus) =
      OutletSuccess;

  const factory OutletState.failed(String message) = OutletFailed;

  const factory OutletState.listLoading() = OutletListLoading;

  const factory OutletState.listSuccess({
    required List<OutletModel> outlets,
    OutletModel? activeOutlet,
    String? message,
    @Default(false) bool navigateToHome,
  }) = OutletListSuccess;
}
