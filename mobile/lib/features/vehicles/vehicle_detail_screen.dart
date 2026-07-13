import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/async_value_view.dart';
import '../../core/api_exception.dart';
import '../drivers/drivers_repository.dart';
import 'vehicles_repository.dart';

class VehicleDetailScreen extends ConsumerWidget {
  const VehicleDetailScreen({super.key, required this.vehicleId});
  final int vehicleId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detail = ref.watch(vehicleDetailProvider(vehicleId));

    return Scaffold(
      appBar: AppBar(title: const Text('Vehicle')),
      body: AsyncValueView(
        value: detail,
        onRetry: () => ref.invalidate(vehicleDetailProvider(vehicleId)),
        builder: (context, data) {
          final activeArea = data.areaAssignments.where((a) => a.isActive).firstOrNull;
          final activeDriver = data.driverAssignments.where((a) => a.isActive).firstOrNull;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(data.vehicle.registrationNumber, style: Theme.of(context).textTheme.titleLarge),
              if (data.vehicle.label != null) Text(data.vehicle.label!),
              const SizedBox(height: 24),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.map),
                  title: const Text('Current area'),
                  subtitle: Text(activeArea?.area ?? 'Not assigned'),
                  trailing: TextButton(
                    onPressed: () => _showAssignAreaDialog(context, ref),
                    child: const Text('Change'),
                  ),
                ),
              ),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.person),
                  title: const Text('Current driver'),
                  subtitle: Text(activeDriver?.driverName ?? 'Not assigned'),
                  trailing: TextButton(
                    onPressed: () => _showAssignDriverDialog(context, ref),
                    child: const Text('Change'),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _showAssignAreaDialog(BuildContext context, WidgetRef ref) async {
    final areaController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Assign area'),
        content: Form(
          key: formKey,
          child: TextFormField(
            controller: areaController,
            decoration: const InputDecoration(labelText: 'Area'),
            validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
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
                    .assignArea(
                      vehicleId: vehicleId,
                      area: areaController.text.trim(),
                      effectiveFrom: DateTime.now(),
                    );
                ref.invalidate(vehicleDetailProvider(vehicleId));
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

  Future<void> _showAssignDriverDialog(BuildContext context, WidgetRef ref) async {
    final drivers = await ref.read(driversRepositoryProvider).list();
    if (!context.mounted) return;

    int? selectedDriverId = drivers.firstOrNull?.id;

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setState) => AlertDialog(
          title: const Text('Assign driver'),
          content: drivers.isEmpty
              ? const Text('No drivers registered yet.')
              : DropdownButtonFormField<int>(
                  initialValue: selectedDriverId,
                  items: drivers
                      .map((d) => DropdownMenuItem(value: d.id, child: Text(d.displayName)))
                      .toList(),
                  onChanged: (value) => setState(() => selectedDriverId = value),
                ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: selectedDriverId == null
                  ? null
                  : () async {
                      try {
                        await ref
                            .read(vehiclesRepositoryProvider)
                            .assignDriver(
                              vehicleId: vehicleId,
                              driverId: selectedDriverId!,
                              effectiveFrom: DateTime.now(),
                            );
                        ref.invalidate(vehicleDetailProvider(vehicleId));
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
