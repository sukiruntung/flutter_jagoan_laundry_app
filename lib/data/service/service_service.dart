import 'package:dartz/dartz.dart';
import '../datasource/service_remote_datasource.dart';
import '../model/service_model.dart';

class ServiceService {
  final ServiceRemoteDatasource _remoteDatasource;

  ServiceService({ServiceRemoteDatasource? remoteDatasource})
      : _remoteDatasource = remoteDatasource ?? ServiceRemoteDatasource();

  /// Get services for a specific outlet
  Future<Either<String, List<ServiceModel>>> getServices(
    String token,
    int outletId, {
    String? searchQuery,
  }) async {
    return await _remoteDatasource.getServices(token, outletId, searchQuery: searchQuery);
  }

  /// Create a new service
  Future<Either<String, ServiceModel>> createService(
    String token,
    int outletId, {
    required String name,
    required bool isActive,
  }) async {
    return await _remoteDatasource.createService(
      token,
      outletId,
      name: name,
      isActive: isActive,
    );
  }

  /// Create a new service variant
  Future<Either<String, Map<String, dynamic>>> createServiceVariant(
    String token,
    int outletId,
    int serviceId, {
    required String name,
    required String unit,
    required double pricePerUnit,
    required int tatDurationHours,
    String note = '-',
    bool isActive = true,
  }) async {
    return await _remoteDatasource.createServiceVariant(
      token,
      outletId,
      serviceId,
      name: name,
      unit: unit,
      pricePerUnit: pricePerUnit,
      tatDurationHours: tatDurationHours,
      note: note,
      isActive: isActive,
    );
  }

  /// Update an existing service
  Future<Either<String, ServiceModel>> updateService(
    String token,
    int outletId,
    int serviceId, {
    required String name,
    required bool isActive,
  }) async {
    return await _remoteDatasource.updateService(
      token,
      outletId,
      serviceId,
      name: name,
      isActive: isActive,
    );
  }

  /// Update a service variant
  Future<Either<String, Map<String, dynamic>>> updateServiceVariant(
    String token,
    int outletId,
    int variantId, {
    required int serviceId,
    required String name,
    required String unit,
    required double pricePerUnit,
    required int tatDurationHours,
    String note = '-',
    bool isActive = true,
  }) async {
    return await _remoteDatasource.updateServiceVariant(
      token,
      outletId,
      variantId,
      serviceId: serviceId,
      name: name,
      unit: unit,
      pricePerUnit: pricePerUnit,
      tatDurationHours: tatDurationHours,
      note: note,
      isActive: isActive,
    );
  }

  /// Delete a service
  Future<Either<String, bool>> deleteService(
    String token,
    int outletId,
    int serviceId,
  ) async {
    return await _remoteDatasource.deleteService(token, outletId, serviceId);
  }

  /// Dispose resources
  void dispose() {
    _remoteDatasource.dispose();
  }
}