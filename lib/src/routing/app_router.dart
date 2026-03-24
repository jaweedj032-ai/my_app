// lib/src/routing/app_router.dart
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/home/presentation/home_screen.dart';
import '../features/auth/presentation/login_screen.dart';
import '../features/auth/presentation/auth_notifier.dart';

class AuthRefreshNotifier extends ChangeNotifier {
  AuthRefreshNotifier(Ref ref) {
    ref.listen<AuthState>(authStateProvider, (previous, next) {
      notifyListeners();
    });
  }
}

final authRefreshNotifierProvider = Provider<AuthRefreshNotifier>((ref) {
  return AuthRefreshNotifier(ref);
});

final appRouterProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);
  final isAuthenticated = authState.user != null;
  ref.watch(authRefreshNotifierProvider); // keep notifier alive

  return GoRouter(
    initialLocation: '/login',
    debugLogDiagnostics: true,
    refreshListenable: ref.read(authRefreshNotifierProvider),
    routes: [
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
    ],
    redirect: (context, state) {
      final currentLocation = state.uri.path;
      final isLoginRoute = currentLocation == '/login';
      final isProtectedRoute = currentLocation == '/home';

      if (isAuthenticated) {
        if (isLoginRoute || currentLocation == '/profile') return '/home';
        return null;
      }

      if (isProtectedRoute) {
        return '/login';
      }

      if (currentLocation == '/') {
        return '/login';
      }

      return null;
    },
  );
});
