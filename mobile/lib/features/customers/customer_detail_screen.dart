import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/async_value_view.dart';
import '../../core/api_exception.dart';
import '../auth/models/user.dart';
import '../drivers/drivers_repository.dart';
import '../jar_transactions/jar_transactions_repository.dart';
import '../products/models/product.dart';
import '../products/products_repository.dart';
import '../vehicles/models/vehicle.dart';
import '../vehicles/vehicles_repository.dart';
import 'customers_repository.dart';

class CustomerDetailScreen extends ConsumerWidget {
  const CustomerDetailScreen({super.key, required this.customerId});
  final int customerId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final balance = ref.watch(customerBalanceProvider(customerId));
    final ledger = ref.watch(customerLedgerProvider(customerId));

    return Scaffold(
      appBar: AppBar(title: const Text('Customer balance')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showLogTransactionDialog(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Log transaction'),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(customerBalanceProvider(customerId));
          ref.invalidate(customerLedgerProvider(customerId));
        },
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            AsyncValueView(
              value: balance,
              onRetry: () => ref.invalidate(customerBalanceProvider(customerId)),
              builder: (context, b) => Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Balance', style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 12),
                      _row('Filled jars delivered', '${b.filledDelivered}'),
                      _row('Empty jars collected', '${b.emptyCollected}'),
                      _row('Empty jars owed by customer', '${b.emptyOwedByCustomer}'),
                      const Divider(),
                      _row('Total charged', '₹${b.totalCharged.toStringAsFixed(2)}'),
                      _row('Total paid', '₹${b.totalPaid.toStringAsFixed(2)}'),
                      _row(
                        'Balance due',
                        '₹${b.balanceDue.toStringAsFixed(2)}',
                        emphasize: true,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text('Daily ledger', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            AsyncValueView(
              value: ledger,
              onRetry: () => ref.invalidate(customerLedgerProvider(customerId)),
              builder: (context, days) {
                if (days.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.all(16),
                    child: Text('No transactions recorded yet.'),
                  );
                }
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columns: const [
                      DataColumn(label: Text('Date')),
                      DataColumn(label: Text('Delivered')),
                      DataColumn(label: Text('Collected')),
                      DataColumn(label: Text('Charged')),
                      DataColumn(label: Text('Paid')),
                      DataColumn(label: Text('Running balance')),
                    ],
                    rows: days
                        .map(
                          (d) => DataRow(
                            cells: [
                              DataCell(Text(d.date)),
                              DataCell(Text('${d.jarsDelivered}')),
                              DataCell(Text('${d.jarsCollected}')),
                              DataCell(Text('₹${d.amountCharged.toStringAsFixed(2)}')),
                              DataCell(Text('₹${d.amountPaid.toStringAsFixed(2)}')),
                              DataCell(Text('₹${d.runningBalance.toStringAsFixed(2)}')),
                            ],
                          ),
                        )
                        .toList(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value, {bool emphasize = false}) {
    final style = emphasize ? const TextStyle(fontWeight: FontWeight.bold) : null;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(label, style: style), Text(value, style: style)],
      ),
    );
  }

  /// Lets an admin record a jar delivery/collection/adjustment directly,
  /// without going through the driver app — useful for corrections or
  /// office-recorded entries. Requires picking the vehicle and driver of
  /// record since, unlike a driver's own login, the backend can't infer
  /// them from the admin's auth token.
  Future<void> _showLogTransactionDialog(BuildContext context, WidgetRef ref) async {
    final List<Vehicle> vehicles;
    final List<AppUser> drivers;
    final List<Product> products;
    try {
      final results = await Future.wait([
        ref.read(vehiclesRepositoryProvider).list(),
        ref.read(driversRepositoryProvider).list(),
        ref.read(productsRepositoryProvider).list(),
      ]);
      vehicles = results[0] as List<Vehicle>;
      drivers = results[1] as List<AppUser>;
      products = results[2] as List<Product>;
    } on ApiException catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
      }
      return;
    }
    if (!context.mounted) return;

    if (vehicles.isEmpty || drivers.isEmpty || products.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Add at least one vehicle, driver, and product first.'),
        ),
      );
      return;
    }

    Vehicle selectedVehicle = vehicles.first;
    AppUser selectedDriver = drivers.first;
    Product selectedProduct = products.first;
    String movementType = 'delivered_filled';
    final quantityController = TextEditingController(text: '1');
    final formKey = GlobalKey<FormState>();

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setState) => AlertDialog(
          title: const Text('Log transaction'),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DropdownButtonFormField<String>(
                    initialValue: movementType,
                    decoration: const InputDecoration(labelText: 'Action'),
                    items: const [
                      DropdownMenuItem(
                        value: 'delivered_filled',
                        child: Text('Delivered filled jars'),
                      ),
                      DropdownMenuItem(
                        value: 'collected_empty',
                        child: Text('Collected empty jars'),
                      ),
                      DropdownMenuItem(
                        value: 'manual_adjustment',
                        child: Text('Manual adjustment'),
                      ),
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
                  DropdownButtonFormField<Vehicle>(
                    initialValue: selectedVehicle,
                    decoration: const InputDecoration(labelText: 'Vehicle'),
                    items: vehicles
                        .map((v) => DropdownMenuItem(value: v, child: Text(v.displayName)))
                        .toList(),
                    onChanged: (v) => setState(() => selectedVehicle = v!),
                  ),
                  DropdownButtonFormField<AppUser>(
                    initialValue: selectedDriver,
                    decoration: const InputDecoration(labelText: 'Driver'),
                    items: drivers
                        .map((d) => DropdownMenuItem(value: d, child: Text(d.displayName)))
                        .toList(),
                    onChanged: (v) => setState(() => selectedDriver = v!),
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
                        customerId: customerId,
                        vehicleId: selectedVehicle.id,
                        productId: selectedProduct.id,
                        movementType: movementType,
                        quantity: int.parse(quantityController.text),
                        driverId: selectedDriver.id,
                      );
                  ref.invalidate(customerBalanceProvider(customerId));
                  ref.invalidate(customerLedgerProvider(customerId));
                  if (dialogContext.mounted) Navigator.of(dialogContext).pop();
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
