// lib/src/features/auth/data/auth_repository.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/user.dart';

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepository(),
);
final currentUserProvider = StateProvider<User?>((ref) => null);

class AuthRepository {
  Future<User> signIn({required String email, required String password}) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return User(id: 'u1', name: email.split('@').first, email: email);
  }

  Future<void> signOut() async {
    await Future.delayed(const Duration(milliseconds: 300));
  }
}
