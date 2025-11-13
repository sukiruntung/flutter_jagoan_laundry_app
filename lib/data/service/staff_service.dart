import 'package:dartz/dartz.dart';
import '../datasource/staff_remote_datasource.dart';
import '../model/staff_response_model.dart';
import '../model/add_staff_model.dart';

/// Service layer untuk staff operations
class StaffService {
  final StaffRemoteDatasource _remoteDatasource;

  StaffService({
    StaffRemoteDatasource? remoteDatasource,
  }) : _remoteDatasource = remoteDatasource ?? StaffRemoteDatasource();

  /// Get staff list for specific outlet
  Future<Either<String, StaffResponseModel>> getStaffList({
    required String token,
    required int outletId,
  }) async {
    return await _remoteDatasource.getStaffList(
      token: token,
      outletId: outletId,
    );
  }

  /// Invite staff to outlet
  Future<Either<String, AddStaffResponseModel>> inviteStaff({
    required String token,
    required int outletId,
    required AddStaffRequestModel request,
  }) async {
    return await _remoteDatasource.inviteStaff(
      token: token,
      outletId: outletId,
      request: request,
    );
  }

  void dispose() {
    _remoteDatasource.dispose();
  }
}