import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/async_value_view.dart';
import '../../core/api_exception.dart';
import '../customers/models/customer.dart';
import '../jar_transactions/jar_transactions_repository.dart';
import '../products/products_repository.dart';
import '../products/models/product.dart';
import 'drivers_repository.dart';

class DriverRouteScreen extends ConsumerWidget {
  const DriverRouteScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final route = ref.watch(myRouteProvider);

    return RefreshIndicator(
      onRefresh: () => ref.refresh(myRouteProvider.future),
      child: AsyncValueView(
        value: route,
        onRetry: () => ref.invalidate(myRouteProvider),
        builder: (context, data) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                color: Theme.of(context).colorScheme.primaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Today\'s route', style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 4),
                      Text('Vehicle: ${data.vehicle.displayName}'),
                      Text('Area: ${data.area}'),
                      Text('Date: ${data.date}'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text('Customers (${data.customers.length})', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              if (data.customers.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('No customers in this area yet.'),
                )
              else
                ...data.customers.map(
                  (customer) => Card(
                    child: ListTile(
                      leading: CircleAvatar(child: Text(customer.name.substring(0, 1))),
                      title: Text(customer.name),
                      subtitle: Text(customer.address),
                      trailing: FilledButton.tonal(
                        onPressed: () => _showLogDialog(context, ref, customer, data.vehicle.id),
                        child: const Text('Log'),
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _showLogDialog(
    BuildContext context,
    WidgetRef ref,
    Customer customer,
    int vehicleId,
  ) async {
    List<Product> products;
    try {
      products = await ref.read(productsRepositoryProvider).list();
    } on ApiException catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
      }
      return;
    }
    if (!context.mounted || products.isEmpty) return;

    Product selectedProduct = products.first;
    String movementType = 'delivered_filled';
    final quantityController = TextEditingController(text: '1');
    final formKey = GlobalKey<FormState>();

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setState) => AlertDialog(
          title: Text('Log for ${customer.name}'),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  initialValue: movementType,
                  decoration: const InputDecoration(labelText: 'Action'),
                  items: const [
                    DropdownMenuItem(value: 'delivered_filled', child: Text('Delivered filled jars')),
                    DropdownMenuItem(value: 'collected_empty', child: Text('Collected empty jars')),
                  ],
                  onChanged: (v) => setState(() => movementType = v!),
                ),
                DropdownButtonFormField<Product>(
                  initialValue: selectedProduct,
                  decoration: const InputDecoration(labelText: 'Product'),
                  items: products
                      .map((p) => DropdownMenuItem(value: p, child: Text(p.name)))
                      .toList(),
                  onChanged: (v) => setState(() => selectedProduct = v!),
                ),
                TextFormField(
                  controller: quantityController,
                  decoration: const InputDecoration(labelText: 'Quantity'),
                  keyboardType: TextInputType.number,
                  validator: (v) =>
                      (v == null || int.tryParse(v) == null || int.parse(v) <= 0)
                          ? 'Enter a valid quantity'
                          : null,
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
                      .read(jarTransactionsRepositoryProvider)
                      .create(
                        customerId: customer.id,
                        vehicleId: vehicleId,
                        productId: selectedProduct.id,
                        movementType: movementType,
                        quantity: int.parse(quantityController.text),
                      );
                  if (dialogContext.mounted) Navigator.of(dialogContext).pop();
                  if (dialogContext.mounted) {
                    ScaffoldMessenger.of(
                      dialogContext,
                    ).showSnackBar(const SnackBar(content: Text('Logged successfully')));
                  }
                } on ApiException catch (e) {
                  if (dialogContext.mounted) {
                    ScaffoldMessenger.of(
                      dialogContext,
                    ).showSnackBar(SnackBar(content: Text(e.message)));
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
