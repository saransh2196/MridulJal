import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/async_value_view.dart';
import '../../core/api_exception.dart';
import 'products_repository.dart';
import 'models/product.dart';

class ProductsListScreen extends ConsumerWidget {
  const ProductsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(productsListProvider);

    return Scaffold(
      body: AsyncValueView(
        value: products,
        onRetry: () => ref.invalidate(productsListProvider),
        builder: (context, list) {
          if (list.isEmpty) {
            return const Center(child: Text('No products yet. Tap + to add one.'));
          }
          return RefreshIndicator(
            onRefresh: () => ref.refresh(productsListProvider.future),
            child: ListView.builder(
              itemCount: list.length,
              itemBuilder: (context, i) {
                final product = list[i];
                return ListTile(
                  leading: Icon(product.unitType == 'jar' ? Icons.water_drop : Icons.liquor),
                  title: Text(product.name),
                  subtitle: Text('₹${product.unitPrice.toStringAsFixed(2)} · in stock: ${product.unitsAvailable}'),
                  trailing: TextButton(
                    onPressed: () => _showAdjustStockDialog(context, ref, product),
                    child: const Text('Adjust stock'),
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showCreateDialog(context, ref),
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _showCreateDialog(BuildContext context, WidgetRef ref) async {
    final nameController = TextEditingController();
    final priceController = TextEditingController();
    String unitType = 'jar';
    final formKey = GlobalKey<FormState>();

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setState) => AlertDialog(
          title: const Text('Add Product'),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Name'),
                  validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
                ),
                DropdownButtonFormField<String>(
                  initialValue: unitType,
                  decoration: const InputDecoration(labelText: 'Unit type'),
                  items: const [
                    DropdownMenuItem(value: 'jar', child: Text('Jar')),
                    DropdownMenuItem(value: 'bottle', child: Text('Bottle')),
                  ],
                  onChanged: (v) => setState(() => unitType = v!),
                ),
                TextFormField(
                  controller: priceController,
                  decoration: const InputDecoration(labelText: 'Unit price'),
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  validator: (v) => (v == null || double.tryParse(v) == null) ? 'Enter a valid price' : null,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () async {
                if (!formKey.currentState!.validate()) return;
                try {
                  await ref
                      .read(productsRepositoryProvider)
                      .create(
                        name: nameController.text.trim(),
                        unitType: unitType,
                        unitPrice: double.parse(priceController.text),
                      );
                  ref.invalidate(productsListProvider);
                  if (dialogContext.mounted) Navigator.of(dialogContext).pop();
                } on ApiException catch (e) {
                  if (dialogContext.mounted) {
                    ScaffoldMessenger.of(dialogContext).showSnackBar(SnackBar(content: Text(e.message)));
                  }
                }
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showAdjustStockDialog(BuildContext context, WidgetRef ref, Product product) async {
    final quantityController = TextEditingController();
    String movementType = 'produced';
    final formKey = GlobalKey<FormState>();

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setState) => AlertDialog(
          title: Text('Adjust stock — ${product.name}'),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  initialValue: movementType,
                  decoration: const InputDecoration(labelText: 'Movement'),
                  items: const [
                    DropdownMenuItem(value: 'produced', child: Text('Produced (+)')),
                    DropdownMenuItem(value: 'returned_in', child: Text('Returned in (-)')),
                    DropdownMenuItem(value: 'damaged', child: Text('Damaged (-)')),
                  ],
                  onChanged: (v) => setState(() => movementType = v!),
                ),
                TextFormField(
                  controller: quantityController,
                  decoration: const InputDecoration(labelText: 'Quantity'),
                  keyboardType: TextInputType.number,
                  validator: (v) => (v == null || int.tryParse(v) == null) ? 'Enter a valid quantity' : null,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () async {
                if (!formKey.currentState!.validate()) return;
                try {
                  await ref
                      .read(productsRepositoryProvider)
                      .adjustStock(
                        productId: product.id,
                        movementType: movementType,
                        quantity: int.parse(quantityController.text),
                      );
                  ref.invalidate(productsListProvider);
                  if (dialogContext.mounted) Navigator.of(dialogContext).pop();
                } on ApiException catch (e) {
                  if (dialogContext.mounted) {
                    ScaffoldMessenger.of(dialogContext).showSnackBar(SnackBar(content: Text(e.message)));
                  }
                }
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}
