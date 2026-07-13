import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers.dart';
import 'models/user.dart';

class AuthState {
  AuthState({required this.user, required this.token});
  final AppUser user;
  final String token;
}

/// Owns the current session: bootstraps from a persisted token on app
/// start (via GET /account/profile), and exposes login/logout. Null data
/// (once loaded) means unauthenticated — go_router's redirect reads this.
class AuthController extends AsyncNotifier<AuthState?> {
  @override
  Future<AuthState?> build() async {
    final storage = ref.read(secureStorageProvider);
    final api = ref.read(apiClientProvider);

    final token = await storage.readToken();
    if (token == null) return null;

    api.setToken(token);
    try {
      final profile = await api.get('/account/profile');
      final user = AppUser.fromJson((profile as Map)['data'] as Map<String, dynamic>);
      return AuthState(user: user, token: token);
    } catch (_) {
      await storage.deleteToken();
      api.setToken(null);
      return null;
    }
  }

  Future<void> login(String email, String password) async {
    final api = ref.read(apiClientProvider);
    final storage = ref.read(secureStorageProvider);

    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final response = await api.post('/auth/login', {'email': email, 'password': password});
      final data = (response as Map)['data'] as Map<String, dynamic>;
      final token = data['token'] as String;
      final user = AppUser.fromJson(data['user'] as Map<String, dynamic>);

      await storage.writeToken(token);
      api.setToken(token);
      return AuthState(user: user, token: token);
    });
  }

  Future<void> logout() async {
    final api = ref.read(apiClientProvider);
    final storage = ref.read(secureStorageProvider);
    try {
      await api.post('/account/logout', {});
    } catch (_) {
      // best-effort; still clear local session
    }
    await storage.deleteToken();
    api.setToken(null);
    state = const AsyncData(null);
  }
}

final authControllerProvider = AsyncNotifierProvider<AuthController, AuthState?>(
  AuthController.new,
);
