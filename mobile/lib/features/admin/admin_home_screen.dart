import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../auth/auth_controller.dart';
import '../customers/customers_list_screen.dart';
import '../products/products_list_screen.dart';
import '../vehicles/vehicles_list_screen.dart';
import '../drivers/drivers_list_screen.dart';
import '../payments/payments_list_screen.dart';

class AdminHomeScreen extends ConsumerStatefulWidget {
  const AdminHomeScreen({super.key});

  @override
  ConsumerState<AdminHomeScreen> createState() => _AdminHomeScreenState();
}

class _AdminHomeScreenState extends ConsumerState<AdminHomeScreen> {
  int _index = 0;

  static const _titles = ['Customers', 'Products', 'Vehicles', 'Drivers', 'Payments'];
  static const _screens = [
    CustomersListScreen(),
    ProductsListScreen(),
    VehiclesListScreen(),
    DriversListScreen(),
    PaymentsListScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_index]),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Log out',
            onPressed: () => ref.read(authControllerProvider.notifier).logout(),
          ),
        ],
      ),
      body: IndexedStack(index: _index, children: _screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.people), label: 'Customers'),
          NavigationDestination(icon: Icon(Icons.water_drop), label: 'Products'),
          NavigationDestination(icon: Icon(Icons.local_shipping), label: 'Vehicles'),
          NavigationDestination(icon: Icon(Icons.badge), label: 'Drivers'),
          NavigationDestination(icon: Icon(Icons.payments), label: 'Payments'),
        ],
      ),
    );
  }
}
