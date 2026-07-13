import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../features/auth/auth_controller.dart';
import '../features/auth/login_screen.dart';
import '../features/auth/models/user.dart';
import '../features/splash_screen.dart';
import '../features/admin/admin_home_screen.dart';
import '../features/driver/driver_home_screen.dart';

/// Bridges Riverpod's authControllerProvider to go_router's
/// refreshListenable so the router re-evaluates `redirect` whenever the
/// session changes (login, logout, or bootstrap completing).
class _AuthRefreshNotifier extends ChangeNotifier {
  _AuthRefreshNotifier(Ref ref) {
    ref.listen(authControllerProvider, (_, _) => notifyListeners());
  }
}

final goRouterProvider = Provider<GoRouter>((ref) {
  final refreshNotifier = _AuthRefreshNotifier(ref);

  return GoRouter(
    initialLocation: '/splash',
    refreshListenable: refreshNotifier,
    redirect: (context, state) {
      final auth = ref.read(authControllerProvider);
      final loc = state.matchedLocation;

      if (auth.isLoading) {
        return loc == '/splash' ? null : '/splash';
      }

      final session = auth.valueOrNull;
      final loggedIn = session != null;
      final onAuthPages = loc == '/login' || loc == '/splash';

      if (!loggedIn) {
        return onAuthPages ? '/login' : null;
      }

      if (loggedIn && onAuthPages) {
        return session.user.role == UserRole.admin ? '/admin' : '/driver';
      }

      return null;
    },
    routes: [
      GoRoute(path: '/splash', builder: (context, state) => const SplashScreen()),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(path: '/admin', builder: (context, state) => const AdminHomeScreen()),
      GoRoute(path: '/driver', builder: (context, state) => const DriverHomeScreen()),
    ],
  );
});
