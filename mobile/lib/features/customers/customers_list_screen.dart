import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/async_value_view.dart';
import '../../core/api_exception.dart';
import 'customers_repository.dart';
import 'customer_detail_screen.dart';

class CustomersListScreen extends ConsumerWidget {
  const CustomersListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final customers = ref.watch(customersListProvider);

    return Scaffold(
      body: AsyncValueView(
        value: customers,
        onRetry: () => ref.invalidate(customersListProvider),
        builder: (context, list) {
          if (list.isEmpty) {
            return const Center(child: Text('No customers yet. Tap + to add one.'));
          }
          return RefreshIndicator(
            onRefresh: () => ref.refresh(customersListProvider.future),
            child: ListView.builder(
              itemCount: list.length,
              itemBuilder: (context, i) {
                final customer = list[i];
                return ListTile(
                  leading: CircleAvatar(child: Text(customer.name.substring(0, 1))),
                  title: Text(customer.name),
                  subtitle: Text('${customer.mobile} · ${customer.area ?? "No area"} · ${customer.paymentMode}'),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => CustomerDetailScreen(customerId: customer.id)),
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
    final mobileController = TextEditingController();
    final addressController = TextEditingController();
    final areaController = TextEditingController();
    String paymentMode = 'credit';
    final formKey = GlobalKey<FormState>();

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setState) => AlertDialog(
          title: const Text('Add Customer'),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: nameController,
                    decoration: const InputDecoration(labelText: 'Name'),
                    validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
                  ),
                  TextFormField(
                    controller: mobileController,
                    decoration: const InputDecoration(labelText: 'Mobile'),
                    keyboardType: TextInputType.phone,
                    validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
                  ),
                  TextFormField(
                    controller: addressController,
                    decoration: const InputDecoration(labelText: 'Address'),
                    validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
                  ),
                  TextFormField(
                    controller: areaController,
                    decoration: const InputDecoration(labelText: 'Area'),
                  ),
                  DropdownButtonFormField<String>(
                    initialValue: paymentMode,
                    decoration: const InputDecoration(labelText: 'Payment mode'),
                    items: const [
                      DropdownMenuItem(value: 'credit', child: Text('Credit (pay later)')),
                      DropdownMenuItem(value: 'prepaid', child: Text('Prepaid')),
                    ],
                    onChanged: (v) => setState(() => paymentMode = v!),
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
                      .read(customersRepositoryProvider)
                      .create(
                        name: nameController.text.trim(),
                        mobile: mobileController.text.trim(),
                        address: addressController.text.trim(),
                        area: areaController.text.trim(),
                        paymentMode: paymentMode,
                      );
                  ref.invalidate(customersListProvider);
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
