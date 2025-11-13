import 'package:dartz/dartz.dart';
import '../datasource/outlet_local_datasource.dart';
import '../datasource/outlet_remote_datasource.dart';
import '../model/add_outlet_request_model.dart';
import '../model/outlet_model.dart';
import '../model/outlet_status_model.dart';

/// Service layer untuk outlet operations
class OutletService {
  final OutletRemoteDatasource _remoteDatasource;
  final OutletLocalDatasource _localDatasource;

  OutletService({
    OutletRemoteDatasource? remoteDatasource,
    OutletLocalDatasource? localDatasource,
  }) : _remoteDatasource = remoteDatasource ?? OutletRemoteDatasource(),
       _localDatasource = localDatasource ?? OutletLocalDatasource();

  /// Check outlet status by user token
  Future<Either<String, OutletStatusModel>> checkOutletStatus(
    String token,
  ) async {
    return await _remoteDatasource.checkOutletStatus(token);
  }

  /// Fetch outlets from remote API and cache them locally
  Future<Either<String, List<OutletModel>>> fetchOutlets(String token) async {
    final remoteResult = await _remoteDatasource.getOutlets(token);

    return remoteResult.fold((error) => Left(error), (outlets) async {
      await _localDatasource.saveOutlets(outlets);
      return Right(outlets);
    });
  }

  /// Create outlet via remote API and update cache
  Future<Either<String, OutletModel>> createOutlet(
    String token,
    AddOutletRequestModel request,
  ) async {
    final remoteResult = await _remoteDatasource.addOutlet(token, request);

    return remoteResult.fold((error) => Left(error), (outlet) async {
      final cachedOutletsResult = await _localDatasource.getOutlets();

      final List<OutletModel> updatedOutlets = cachedOutletsResult.fold(
        (_) => <OutletModel>[outlet],
        (existing) => [...existing, outlet],
      );

      await _localDatasource.saveOutlets(updatedOutlets);
      await _localDatasource.saveActiveOutlet(outlet);

      return Right(outlet);
    });
  }

  /// Read cached outlets
  Future<Either<String, List<OutletModel>>> getCachedOutlets() async {
    return await _localDatasource.getOutlets();
  }

  /// Persist currently selected outlet
  Future<Either<String, bool>> saveActiveOutlet(OutletModel? outlet) async {
    return await _localDatasource.saveActiveOutlet(outlet);
  }

  /// Get active outlet from cache
  Future<Either<String, OutletModel?>> getActiveOutlet() async {
    return await _localDatasource.getActiveOutlet();
  }

  /// Clear all cached outlet data
  Future<void> clearCache() async {
    await _localDatasource.clear();
  }

  /// Dispose resources
  void dispose() {
    _remoteDatasource.dispose();
  }
}
