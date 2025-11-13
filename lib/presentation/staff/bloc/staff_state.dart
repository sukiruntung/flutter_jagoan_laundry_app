import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../data/model/staff_response_model.dart';
import '../../../data/model/add_staff_model.dart';

part 'staff_state.freezed.dart';

@freezed
class StaffState with _$StaffState {
  const factory StaffState.initial() = StaffInitial;

  const factory StaffState.loading() = StaffLoading;

  const factory StaffState.success({
    required StaffData staffData,
    String? message,
  }) = StaffSuccess;

  const factory StaffState.failed(String message) = StaffFailed;

  const factory StaffState.inviting() = StaffInviting;

  const factory StaffState.inviteSuccess({
    required AddStaffResponseModel response,
    String? message,
  }) = StaffInviteSuccess;
}

extension StaffStateX on StaffState {
  bool get isLoading => this is StaffLoading;
  bool get isSuccess => this is StaffSuccess;
  bool get isFailed => this is StaffFailed;
  bool get isInviting => this is StaffInviting;
  bool get isInviteSuccess => this is StaffInviteSuccess;

  StaffData? get staffData => maybeWhen(
    success: (staffData, message) => staffData,
    orElse: () => null,
  );

  String? get error => maybeWhen(
    failed: (message) => message,
    orElse: () => null,
  );

  List<StaffMember> get allStaff => staffData?.staff ?? [];
  List<StaffMember> get owners => staffData?.groupedStaff.owners ?? [];
  List<StaffMember> get employees => staffData?.groupedStaff.employees ?? [];

  int get totalCount => staffData?.totalCount ?? 0;
  int get ownerCount => staffData?.ownerCount ?? 0;
  int get employeeCount => staffData?.employeeCount ?? 0;

  String get outletName => staffData?.outlet.name ?? '';
}