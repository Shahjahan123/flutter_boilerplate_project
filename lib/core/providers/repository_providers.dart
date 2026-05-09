import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:waitfree_tdm/domain/repositories/interfaces.dart';
import 'package:waitfree_tdm/data/repositories/mock_repositories.dart';

final authRepositoryProvider = Provider<IAuthRepository>((ref) {
  return MockAuthRepository();
});

final clinicRepositoryProvider = Provider<IClinicRepository>((ref) {
  return MockClinicRepository();
});

final tokenRepositoryProvider = Provider<ITokenRepository>((ref) {
  return MockTokenRepository();
});

// We'll add Announcement repository too if needed
