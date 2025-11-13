import 'package:dartz/dartz.dart';
import '../datasource/perfume_remote_datasource.dart';
import '../model/perfume_model.dart';

class PerfumeService {
  final PerfumeRemoteDatasource _remoteDatasource;

  PerfumeService({PerfumeRemoteDatasource? remoteDatasource})
      : _remoteDatasource = remoteDatasource ?? PerfumeRemoteDatasource();

  /// Get perfumes for a specific outlet
  Future<Either<String, List<PerfumeModel>>> getPerfumes(
    String token,
    int outletId,
  ) async {
    return await _remoteDatasource.getPerfumes(token, outletId);
  }

  /// Create a new perfume
  Future<Either<String, PerfumeModel>> createPerfume(
    String token,
    int outletId, {
    required String name,
    String? note,
    required bool isActive,
  }) async {
    return await _remoteDatasource.createPerfume(
      token,
      outletId,
      name: name,
      note: note,
      isActive: isActive,
    );
  }

  /// Update an existing perfume
  Future<Either<String, PerfumeModel>> updatePerfume(
    String token,
    int outletId,
    int perfumeId, {
    required String name,
    String? note,
    required bool isActive,
  }) async {
    return await _remoteDatasource.updatePerfume(
      token,
      outletId,
      perfumeId,
      name: name,
      note: note,
      isActive: isActive,
    );
  }

  /// Delete a perfume
  Future<Either<String, bool>> deletePerfume(
    String token,
    int outletId,
    int perfumeId,
  ) async {
    return await _remoteDatasource.deletePerfume(
      token,
      outletId,
      perfumeId,
    );
  }

  /// Dispose resources
  void dispose() {
    _remoteDatasource.dispose();
  }
}