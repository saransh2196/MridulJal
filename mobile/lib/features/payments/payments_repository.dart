import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers.dart';
import '../../core/api_client.dart';
import 'models/payment_transaction.dart';

class PaymentsRepository {
  PaymentsRepository(this._api);
  final ApiClient _api;

  Future<List<PaymentTransaction>> list() async {
    final data = await _api.get('/payment-transactions');
    final list = (data as Map<String, dynamic>)['data'] as List;
    return list.map((e) => PaymentTransaction.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<void> create({
    required int customerId,
    required double amount,
    required String type,
    String? method,
  }) async {
    await _api.post('/payment-transactions', {
      'customerId': customerId,
      'amount': amount,
      'type': type,
      if (method != null && method.isNotEmpty) 'method': method,
    });
  }
}

final paymentsRepositoryProvider = Provider<PaymentsRepository>(
  (ref) => PaymentsRepository(ref.watch(apiClientProvider)),
);

final paymentsListProvider = FutureProvider.autoDispose<List<PaymentTransaction>>(
  (ref) => ref.watch(paymentsRepositoryProvider).list(),
);
