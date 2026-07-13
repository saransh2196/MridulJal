import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers.dart';
import '../../core/api_client.dart';
import 'models/vehicle.dart';

class VehiclesRepository {
  VehiclesRepository(this._api);
  final ApiClient _api;

  Future<List<Vehicle>> list() async {
    final data = await _api.get('/vehicles') as List;
    return data.map((e) => Vehicle.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<Vehicle> create({required String registrationNumber, String? label}) async {
    final data = await _api.post('/vehicles', {
      'registrationNumber': registrationNumber,
      if (label != null && label.isNotEmpty) 'label': label,
    });
    return Vehicle.fromJson(data as Map<String, dynamic>);
  }

  Future<
    ({
      Vehicle vehicle,
      List<VehicleAreaAssignment> areaAssignments,
      List<VehicleDriverAssignment> driverAssignments,
    })
  >
  show(int id) async {
    final data = await _api.get('/vehicles/$id') as Map<String, dynamic>;
    return (
      vehicle: Vehicle.fromJson(data),
      areaAssignments: (data['areaAssignments'] as List)
          .map((e) => VehicleAreaAssignment.fromJson(e as Map<String, dynamic>))
          .toList(),
      driverAssignments: (data['driverAssignments'] as List)
          .map((e) => VehicleDriverAssignment.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Future<void> assignArea({
    required int vehicleId,
    required String area,
    required DateTime effectiveFrom,
  }) async {
    await _api.post('/vehicles/assign-area', {
      'vehicleId': vehicleId,
      'area': area,
      'effectiveFrom': effectiveFrom.toIso8601String(),
    });
  }

  Future<void> assignDriver({
    required int vehicleId,
    required int driverId,
    required DateTime effectiveFrom,
  }) async {
    await _api.post('/vehicles/assign-driver', {
      'vehicleId': vehicleId,
      'driverId': driverId,
      'effectiveFrom': effectiveFrom.toIso8601String(),
    });
  }
}

final vehiclesRepositoryProvider = Provider<VehiclesRepository>(
  (ref) => VehiclesRepository(ref.watch(apiClientProvider)),
);

final vehiclesListProvider = FutureProvider.autoDispose<List<Vehicle>>(
  (ref) => ref.watch(vehiclesRepositoryProvider).list(),
);

final vehicleDetailProvider = FutureProvider.autoDispose
    .family<
      ({
        Vehicle vehicle,
        List<VehicleAreaAssignment> areaAssignments,
        List<VehicleDriverAssignment> driverAssignments,
      }),
      int
    >((ref, id) => ref.watch(vehiclesRepositoryProvider).show(id));
