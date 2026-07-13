import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/router.dart';
import 'core/theme.dart';

void main() {
  runApp(const ProviderScope(child: MridulJalApp()));
}

class MridulJalApp extends ConsumerWidget {
  const MridulJalApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(goRouterProvider);
    return MaterialApp.router(
      title: 'Mridul Jal',
      theme: buildAppTheme(),
      routerConfig: router,
    );
  }
}
