import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/service/staff_service.dart';
import 'staff_event.dart';
import 'staff_state.dart';

class StaffBloc extends Bloc<StaffEvent, StaffState> {
  final StaffService _staffService;

  StaffBloc(this._staffService) : super(const StaffState.initial()) {
    on<StaffFetchStaff>(_onFetchStaff);
    on<StaffRefresh>(_onRefresh);
    on<StaffClearError>(_onClearError);
    on<StaffReset>(_onReset);
    on<StaffInviteStaff>(_onInviteStaff);
  }

  Future<void> _onFetchStaff(
    StaffFetchStaff event,
    Emitter<StaffState> emit,
  ) async {
    if (event.showLoading) {
      emit(const StaffState.loading());
    }

    final result = await _staffService.getStaffList(
      token: event.token,
      outletId: event.outletId,
    );

    result.fold(
      (error) => emit(StaffState.failed(error)),
      (staffResponse) => emit(
        StaffState.success(
          staffData: staffResponse.data,
          message: staffResponse.message,
        ),
      ),
    );
  }

  Future<void> _onRefresh(
    StaffRefresh event,
    Emitter<StaffState> emit,
  ) async {
    // For refresh, we don't show loading state to keep current data visible
    final result = await _staffService.getStaffList(
      token: event.token,
      outletId: event.outletId,
    );

    result.fold(
      (error) => emit(StaffState.failed(error)),
      (staffResponse) => emit(
        StaffState.success(
          staffData: staffResponse.data,
          message: 'Data berhasil diperbarui',
        ),
      ),
    );
  }

  void _onClearError(
    StaffClearError event,
    Emitter<StaffState> emit,
  ) {
    if (state is StaffFailed) {
      emit(const StaffState.initial());
    }
  }

  void _onReset(
    StaffReset event,
    Emitter<StaffState> emit,
  ) {
    emit(const StaffState.initial());
  }

  Future<void> _onInviteStaff(
    StaffInviteStaff event,
    Emitter<StaffState> emit,
  ) async {
    emit(const StaffState.inviting());

    final result = await _staffService.inviteStaff(
      token: event.token,
      outletId: event.outletId,
      request: event.request,
    );

    result.fold(
      (error) => emit(StaffState.failed(error)),
      (addStaffResponse) => emit(
        StaffState.inviteSuccess(
          response: addStaffResponse,
          message: addStaffResponse.message,
        ),
      ),
    );
  }

  @override
  Future<void> close() {
    _staffService.dispose();
    return super.close();
  }
}