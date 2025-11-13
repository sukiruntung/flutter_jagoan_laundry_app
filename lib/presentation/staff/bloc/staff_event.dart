import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../data/model/add_staff_model.dart';

part 'staff_event.freezed.dart';

@freezed
class StaffEvent with _$StaffEvent {
  const factory StaffEvent.fetchStaff({
    required String token,
    required int outletId,
    @Default(true) bool showLoading,
  }) = StaffFetchStaff;

  const factory StaffEvent.refresh({
    required String token,
    required int outletId,
  }) = StaffRefresh;

  const factory StaffEvent.clearError() = StaffClearError;

  const factory StaffEvent.reset() = StaffReset;

  const factory StaffEvent.inviteStaff({
    required String token,
    required int outletId,
    required AddStaffRequestModel request,
  }) = StaffInviteStaff;
}