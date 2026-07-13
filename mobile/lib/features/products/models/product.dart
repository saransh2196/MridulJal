import '../../../core/num_utils.dart';

class Product {
  Product({
    required this.id,
    required this.name,
    required this.unitType,
    required this.unitPrice,
    required this.unitsAvailable,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json['id'] as int,
    name: json['name'] as String,
    unitType: json['unitType'] as String,
    unitPrice: parseNum(json['unitPrice']).toDouble(),
    unitsAvailable: json['unitsAvailable'] as int,
  );

  final int id;
  final String name;
  final String unitType;
  final double unitPrice;
  final int unitsAvailable;
}
