import 'package:dartz/dartz.dart';
import '../datasource/discount_remote_datasource.dart';
import '../model/discount_model.dart';

class DiscountService {
  final DiscountRemoteDatasource _remoteDatasource;

  DiscountService({DiscountRemoteDatasource? remoteDatasource})
      : _remoteDatasource = remoteDatasource ?? DiscountRemoteDatasource();

  /// Get discounts for a specific outlet
  Future<Either<String, List<DiscountModel>>> getDiscounts(
    String token,
    int outletId,
  ) async {
    return await _remoteDatasource.getDiscounts(token, outletId);
  }

  /// Create a new discount
  Future<Either<String, DiscountModel>> createDiscount(
    String token,
    int outletId, {
    required String name,
    required String type,
    required dynamic value,
    String? note,
    required bool isActive,
  }) async {
    return await _remoteDatasource.createDiscount(
      token,
      outletId,
      name: name,
      type: type,
      value: value,
      note: note,
      isActive: isActive,
    );
  }

  /// Update an existing discount
  Future<Either<String, DiscountModel>> updateDiscount(
    String token,
    int outletId,
    int discountId, {
    required String name,
    required String type,
    required dynamic value,
    String? note,
    required bool isActive,
  }) async {
    return await _remoteDatasource.updateDiscount(
      token,
      outletId,
      discountId,
      name: name,
      type: type,
      value: value,
      note: note,
      isActive: isActive,
    );
  }

  /// Delete a discount
  Future<Either<String, bool>> deleteDiscount(
    String token,
    int outletId,
    int discountId,
  ) async {
    return await _remoteDatasource.deleteDiscount(
      token,
      outletId,
      discountId,
    );
  }

  /// Dispose resources
  void dispose() {
    _remoteDatasource.dispose();
  }
}