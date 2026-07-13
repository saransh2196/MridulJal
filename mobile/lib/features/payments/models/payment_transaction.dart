import '../../../core/num_utils.dart';

class PaymentTransaction {
  PaymentTransaction({
    required this.id,
    required this.customerId,
    required this.customerName,
    required this.amount,
    required this.type,
    required this.method,
    required this.occurredAt,
  });

  factory PaymentTransaction.fromJson(Map<String, dynamic> json) => PaymentTransaction(
    id: json['id'] as int,
    customerId: json['customerId'] as int,
    customerName: (json['customer'] as Map<String, dynamic>?)?['name'] as String?,
    amount: parseNum(json['amount']).toDouble(),
    type: json['type'] as String,
    method: json['method'] as String?,
    occurredAt: json['occurredAt'] as String,
  );

  final int id;
  final int customerId;
  final String? customerName;
  final double amount;
  final String type;
  final String? method;
  final String occurredAt;
}
