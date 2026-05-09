import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:waitfree_tdm/domain/entities/user.dart';
import 'package:waitfree_tdm/core/providers/repository_providers.dart';

final authStateProvider = StateNotifierProvider<AuthNotifier, User?>((ref) {
  return AuthNotifier(ref);
});

class AuthNotifier extends StateNotifier<User?> {
  final Ref _ref;
  AuthNotifier(this._ref) : super(null);

  Future<void> login(String email, String password) async {
    final user = await _ref.read(authRepositoryProvider).login(email, password);
    state = user;
  }

  void logout() {
    state = null;
    _ref.read(authRepositoryProvider).logout();
  }

  void setUser(User user) {
    state = user;
  }
}

final activeTokenProvider = FutureProvider.autoDispose((ref) async {
  final user = ref.watch(authStateProvider);
  if (user == null) return null;
  return ref.read(tokenRepositoryProvider).getActiveTokenByPatientId(user.id);
});

final clinicTokensProvider = StreamProvider.family<List, String>((ref, clinicId) {
  return ref.read(tokenRepositoryProvider).watchTokensByClinicId(clinicId);
});
