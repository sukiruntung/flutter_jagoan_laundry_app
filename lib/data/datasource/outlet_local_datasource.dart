import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/outlet_model.dart';

class OutletLocalDatasource {
  static const String _outletsKey = 'cached_outlets';
  static const String _activeOutletKey = 'active_outlet';

  Future<Either<String, bool>> saveOutlets(List<OutletModel> outlets) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final encoded = jsonEncode(outlets.map((o) => o.toJson()).toList());
      final success = await prefs.setString(_outletsKey, encoded);
      return success
          ? const Right(true)
          : const Left('Failed to cache outlets');
    } catch (e) {
      return Left('Error caching outlets: ${e.toString()}');
    }
  }

  Future<Either<String, List<OutletModel>>> getOutlets() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cached = prefs.getString(_outletsKey);
      if (cached == null || cached.isEmpty) {
        return const Right(<OutletModel>[]);
      }

      final decoded = jsonDecode(cached) as List<dynamic>;
      final outlets = decoded
          .map((dynamic item) =>
              OutletModel.fromJson(item as Map<String, dynamic>))
          .toList();

      return Right(outlets);
    } catch (e) {
      return Left('Error reading cached outlets: ${e.toString()}');
    }
  }

  Future<Either<String, bool>> saveActiveOutlet(OutletModel? outlet) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (outlet == null) {
        final removed = await prefs.remove(_activeOutletKey);
        return removed
            ? const Right(true)
            : const Left('Failed to remove active outlet');
      }

      final encoded = jsonEncode(outlet.toJson());
      final success = await prefs.setString(_activeOutletKey, encoded);
      return success
          ? const Right(true)
          : const Left('Failed to save active outlet');
    } catch (e) {
      return Left('Error saving active outlet: ${e.toString()}');
    }
  }

  Future<Either<String, OutletModel?>> getActiveOutlet() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cached = prefs.getString(_activeOutletKey);
      if (cached == null || cached.isEmpty) {
        return const Right(null);
      }

      final decoded = jsonDecode(cached) as Map<String, dynamic>;
      final outlet = OutletModel.fromJson(decoded);
      return Right(outlet);
    } catch (e) {
      return Left('Error reading active outlet: ${e.toString()}');
    }
  }

  //get outlet id
  Future<int?> getActiveOutletId() async {
    final result = await getActiveOutlet();
    return result.fold(
      (error) => null,
      (outlet) => outlet?.id,
    );
  }

  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_outletsKey);
    await prefs.remove(_activeOutletKey);
  }
}
