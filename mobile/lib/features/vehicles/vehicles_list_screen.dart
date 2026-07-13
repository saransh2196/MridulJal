import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/async_value_view.dart';
import '../../core/api_exception.dart';
import 'vehicles_repository.dart';
import 'vehicle_detail_screen.dart';

class VehiclesListScreen extends ConsumerWidget {
  const VehiclesListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vehicles = ref.watch(vehiclesListProvider);

    return Scaffold(
      body: AsyncValueView(
        value: vehicles,
        onRetry: () => ref.invalidate(vehiclesListProvider),
        builder: (context, list) {
          if (list.isEmpty) {
            return const Center(child: Text('No vehicles yet. Tap + to add one.'));
          }
          return RefreshIndicator(
            onRefresh: () => ref.refresh(vehiclesListProvider.future),
            child: ListView.builder(
              itemCount: list.length,
              itemBuilder: (context, i) {
                final vehicle = list[i];
                return ListTile(
                  leading: const Icon(Icons.local_shipping),
                  title: Text(vehicle.registrationNumber),
                  subtitle: vehicle.label != null ? Text(vehicle.label!) : null,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => VehicleDetailScreen(vehicleId: vehicle.id)),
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
    final registrationController = TextEditingController();
    final labelController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Add Vehicle'),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: registrationController,
                decoration: const InputDecoration(labelText: 'Registration number'),
                validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
              ),
              TextFormField(
                controller: labelController,
                decoration: const InputDecoration(labelText: 'Label (optional)'),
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
                    .read(vehiclesRepositoryProvider)
                    .create(
                      registrationNumber: registrationController.text.trim(),
                      label: labelController.text.trim(),
                    );
                ref.invalidate(vehiclesListProvider);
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
    );
  }
}
