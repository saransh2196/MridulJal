import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/async_value_view.dart';
import '../../core/api_exception.dart';
import '../customers/customers_repository.dart';
import '../customers/models/customer.dart';
import 'payments_repository.dart';

class PaymentsListScreen extends ConsumerWidget {
  const PaymentsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final payments = ref.watch(paymentsListProvider);

    return Scaffold(
      body: AsyncValueView(
        value: payments,
        onRetry: () => ref.invalidate(paymentsListProvider),
        builder: (context, list) {
          if (list.isEmpty) {
            return const Center(child: Text('No payments recorded yet. Tap + to record one.'));
          }
          return RefreshIndicator(
            onRefresh: () => ref.refresh(paymentsListProvider.future),
            child: ListView.builder(
              itemCount: list.length,
              itemBuilder: (context, i) {
                final payment = list[i];
                return ListTile(
                  leading: Icon(
                    payment.type == 'deposit' ? Icons.savings : Icons.payments,
                  ),
                  title: Text(payment.customerName ?? 'Customer #${payment.customerId}'),
                  subtitle: Text('${payment.type} · ${payment.method ?? "n/a"} · ${payment.occurredAt}'),
                  trailing: Text('₹${payment.amount.toStringAsFixed(2)}'),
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
    final customers = await ref.read(customersRepositoryProvider).list();
    if (!context.mounted) return;

    Customer? selectedCustomer = customers.firstOrNull;
    final amountController = TextEditingController();
    final methodController = TextEditingController();
    String type = 'payment';
    final formKey = GlobalKey<FormState>();

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setState) => AlertDialog(
          title: const Text('Record Payment'),
          content: customers.isEmpty
              ? const Text('No customers yet.')
              : SingleChildScrollView(
                  child: Form(
                    key: formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        DropdownButtonFormField<Customer>(
                          initialValue: selectedCustomer,
                          decoration: const InputDecoration(labelText: 'Customer'),
                          items: customers
                              .map((c) => DropdownMenuItem(value: c, child: Text(c.name)))
                              .toList(),
                          onChanged: (v) => setState(() => selectedCustomer = v),
                        ),
                        DropdownButtonFormField<String>(
                          initialValue: type,
                          decoration: const InputDecoration(labelText: 'Type'),
                          items: const [
                            DropdownMenuItem(value: 'payment', child: Text('Payment (against dues)')),
                            DropdownMenuItem(value: 'deposit', child: Text('Deposit (advance)')),
                          ],
                          onChanged: (v) => setState(() => type = v!),
                        ),
                        TextFormField(
                          controller: amountController,
                          decoration: const InputDecoration(labelText: 'Amount'),
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          validator: (v) =>
                              (v == null || double.tryParse(v) == null) ? 'Enter a valid amount' : null,
                        ),
                        TextFormField(
                          controller: methodController,
                          decoration: const InputDecoration(labelText: 'Method (cash, UPI, etc.)'),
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
              onPressed: selectedCustomer == null
                  ? null
                  : () async {
                      if (!formKey.currentState!.validate()) return;
                      try {
                        await ref
                            .read(paymentsRepositoryProvider)
                            .create(
                              customerId: selectedCustomer!.id,
                              amount: double.parse(amountController.text),
                              type: type,
                              method: methodController.text.trim(),
                            );
                        ref.invalidate(paymentsListProvider);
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
