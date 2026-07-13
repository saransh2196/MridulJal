import '../../../core/num_utils.dart';

class JarTransaction {
  JarTransaction({
    required this.id,
    required this.customerId,
    required this.customerName,
    required this.movementType,
    required this.quantity,
    required this.unitPriceAtTime,
    required this.occurredAt,
  });

  factory JarTransaction.fromJson(Map<String, dynamic> json) => JarTransaction(
    id: json['id'] as int,
    customerId: json['customerId'] as int,
    customerName: (json['customer'] as Map<String, dynamic>?)?['name'] as String?,
    movementType: json['movementType'] as String,
    quantity: json['quantity'] as int,
    unitPriceAtTime: parseNum(json['unitPriceAtTime']).toDouble(),
    occurredAt: json['occurredAt'] as String,
  );

  final int id;
  final int customerId;
  final String? customerName;
  final String movementType;
  final int quantity;
  final double unitPriceAtTime;
  final String occurredAt;
}
