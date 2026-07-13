import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers.dart';
import '../../core/api_client.dart';
import 'models/customer.dart';

class CustomersRepository {
  CustomersRepository(this._api);
  final ApiClient _api;

  Future<List<Customer>> list() async {
    final data = await _api.get('/customers') as List;
    return data.map((e) => Customer.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<Customer> create({
    required String name,
    required String mobile,
    required String address,
    String? area,
    required String paymentMode,
  }) async {
    final data = await _api.post('/customers', {
      'name': name,
      'mobile': mobile,
      'address': address,
      if (area != null && area.isNotEmpty) 'area': area,
      'paymentMode': paymentMode,
    });
    return Customer.fromJson(data as Map<String, dynamic>);
  }

  Future<CustomerBalance> balance(int id) async {
    final data = await _api.get('/customers/$id/balance');
    return CustomerBalance.fromJson(data as Map<String, dynamic>);
  }

  Future<List<CustomerLedgerDay>> ledger(int id) async {
    final data = await _api.get('/customers/$id/ledger') as Map<String, dynamic>;
    return (data['days'] as List)
        .map((e) => CustomerLedgerDay.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}

final customersRepositoryProvider = Provider<CustomersRepository>(
  (ref) => CustomersRepository(ref.watch(apiClientProvider)),
);

final customersListProvider = FutureProvider.autoDispose<List<Customer>>(
  (ref) => ref.watch(customersRepositoryProvider).list(),
);

final customerBalanceProvider = FutureProvider.autoDispose.family<CustomerBalance, int>(
  (ref, id) => ref.watch(customersRepositoryProvider).balance(id),
);

final customerLedgerProvider = FutureProvider.autoDispose.family<List<CustomerLedgerDay>, int>(
  (ref, id) => ref.watch(customersRepositoryProvider).ledger(id),
);
