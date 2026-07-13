import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers.dart';
import '../../core/api_client.dart';
import '../auth/models/user.dart';
import '../customers/models/customer.dart';
import '../vehicles/models/vehicle.dart';

class DriverRoute {
  DriverRoute({
    required this.date,
    required this.vehicle,
    required this.area,
    required this.customers,
  });

  factory DriverRoute.fromJson(Map<String, dynamic> json) => DriverRoute(
    date: json['date'] as String,
    vehicle: Vehicle.fromJson(json['vehicle'] as Map<String, dynamic>),
    area: json['area'] as String,
    customers: (json['customers'] as List)
        .map((e) => Customer.fromJson(e as Map<String, dynamic>))
        .toList(),
  );

  final String date;
  final Vehicle vehicle;
  final String area;
  final List<Customer> customers;
}

class DriversRepository {
  DriversRepository(this._api);
  final ApiClient _api;

  Future<List<AppUser>> list() async {
    final data = await _api.get('/drivers') as List;
    return data.map((e) => AppUser.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<AppUser> create({
    required String fullName,
    required String email,
    required String mobile,
    required String password,
  }) async {
    final data = await _api.post('/drivers', {
      'fullName': fullName,
      'email': email,
      'mobile': mobile,
      'password': password,
    });
    return AppUser.fromJson(data as Map<String, dynamic>);
  }

  Future<DriverRoute> myRoute() async {
    final data = await _api.get('/drivers/me/route');
    return DriverRoute.fromJson(data as Map<String, dynamic>);
  }
}

final driversRepositoryProvider = Provider<DriversRepository>(
  (ref) => DriversRepository(ref.watch(apiClientProvider)),
);

final driversListProvider = FutureProvider.autoDispose<List<AppUser>>(
  (ref) => ref.watch(driversRepositoryProvider).list(),
);

final myRouteProvider = FutureProvider.autoDispose<DriverRoute>(
  (ref) => ref.watch(driversRepositoryProvider).myRoute(),
);
