import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers.dart';
import '../../core/api_client.dart';

class JarTransactionsRepository {
  JarTransactionsRepository(this._api);
  final ApiClient _api;

  /// Log a delivery/collection/adjustment. `driverId` is only needed when
  /// an admin records on a driver's behalf — the backend infers it from the
  /// auth token when the caller is a driver.
  Future<void> create({
    required int customerId,
    required int vehicleId,
    required int productId,
    required String movementType,
    required int quantity,
    int? driverId,
  }) async {
    await _api.post('/jar-transactions', {
      'customerId': customerId,
      'vehicleId': vehicleId,
      'productId': productId,
      'movementType': movementType,
      'quantity': quantity,
      if (driverId != null) 'driverId': driverId, // ignore: use_null_aware_elements
    });
  }
}

final jarTransactionsRepositoryProvider = Provider<JarTransactionsRepository>(
  (ref) => JarTransactionsRepository(ref.watch(apiClientProvider)),
);
