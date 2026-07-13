import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers.dart';
import '../../core/api_client.dart';
import 'models/product.dart';

class ProductsRepository {
  ProductsRepository(this._api);
  final ApiClient _api;

  Future<List<Product>> list() async {
    final data = await _api.get('/products') as List;
    return data.map((e) => Product.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<Product> create({
    required String name,
    required String unitType,
    required double unitPrice,
  }) async {
    final data = await _api.post('/products', {
      'name': name,
      'unitType': unitType,
      'unitPrice': unitPrice,
    });
    return Product.fromJson(data as Map<String, dynamic>);
  }

  Future<Product> adjustStock({
    required int productId,
    required String movementType,
    required int quantity,
    String? notes,
  }) async {
    final data = await _api.post('/products/$productId/adjust-stock', {
      'movementType': movementType,
      'quantity': quantity,
      if (notes != null && notes.isNotEmpty) 'notes': notes,
    });
    return Product.fromJson(data as Map<String, dynamic>);
  }
}

final productsRepositoryProvider = Provider<ProductsRepository>(
  (ref) => ProductsRepository(ref.watch(apiClientProvider)),
);

final productsListProvider = FutureProvider.autoDispose<List<Product>>(
  (ref) => ref.watch(productsRepositoryProvider).list(),
);
