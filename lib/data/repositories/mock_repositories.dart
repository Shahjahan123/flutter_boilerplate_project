import 'dart:async';
import 'package:waitfree_tdm/domain/entities/user.dart';
import 'package:waitfree_tdm/domain/entities/clinic.dart';
import 'package:waitfree_tdm/domain/entities/token.dart';
import 'package:waitfree_tdm/domain/entities/announcement.dart';
import 'package:waitfree_tdm/domain/repositories/interfaces.dart';

class MockAuthRepository implements IAuthRepository {
  User? _currentUser;

  @override
  Future<User?> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    if (email == 'doctor@waitfree.com') {
      _currentUser = const User(id: 'd1', name: 'Dr. Smith', email: 'doctor@waitfree.com', roles: [UserRole.doctor, UserRole.patient]);
    } else if (email == 'assistant@waitfree.com') {
      _currentUser = const User(id: 'a1', name: 'John Assistant', email: 'assistant@waitfree.com', roles: [UserRole.assistant, UserRole.patient]);
    } else {
      _currentUser = User(id: 'p1', name: 'Alice Patient', email: email, roles: [UserRole.patient]);
    }
    return _currentUser;
  }

  @override
  Future<void> logout() async {
    _currentUser = null;
  }

  @override
  Future<User?> getCurrentUser() async => _currentUser;

  @override
  Future<void> register(String name, String email, String password, UserRole role) async {
    await Future.delayed(const Duration(seconds: 1));
    _currentUser = User(id: DateTime.now().toString(), name: name, email: email, roles: [role, UserRole.patient]);
  }
}

class MockClinicRepository implements IClinicRepository {
  final List<Clinic> _clinics = [
    const Clinic(id: 'c1', name: 'City Health Clinic', address: '123 Main St', doctorId: 'd1', assistantId: 'a1', isOpen: true, qrCodeData: 'clinic_c1'),
    const Clinic(id: 'c2', name: 'Smile Dental', address: '456 Oak Ave', doctorId: 'd2', isOpen: true, qrCodeData: 'clinic_c2'),
  ];

  @override
  Future<List<Clinic>> getClinics() async => _clinics;

  @override
  Future<Clinic?> getClinicById(String id) async => _clinics.firstWhere((c) => c.id == id);

  @override
  Future<void> createClinic(Clinic clinic) async => _clinics.add(clinic);

  @override
  Future<void> updateClinic(Clinic clinic) async {
    final index = _clinics.indexWhere((c) => c.id == clinic.id);
    if (index != -1) _clinics[index] = clinic;
  }

  @override
  Future<List<Clinic>> getClinicsByDoctorId(String doctorId) async => _clinics.where((c) => c.doctorId == doctorId).toList();

  @override
  Future<Clinic?> getClinicByAssistantId(String assistantId) async => _clinics.firstWhere((c) => c.assistantId == assistantId);
}

class MockTokenRepository implements ITokenRepository {
  final List<Token> _tokens = [];
  final _controller = StreamController<List<Token>>.broadcast();

  @override
  Future<List<Token>> getTokensByClinicId(String clinicId) async {
    return _tokens.where((t) => t.clinicId == clinicId).toList();
  }

  @override
  Future<Token> bookToken(String clinicId, String patientId) async {
    final clinicTokens = _tokens.where((t) => t.clinicId == clinicId).toList();
    final nextNumber = clinicTokens.length + 1;
    final token = Token(
      id: 't${DateTime.now().millisecondsSinceEpoch}',
      clinicId: clinicId,
      patientId: patientId,
      number: nextNumber,
      status: TokenStatus.waiting,
      createdAt: DateTime.now(),
    );
    _tokens.add(token);
    _controller.add(List.from(_tokens));
    return token;
  }

  @override
  Future<void> updateTokenStatus(String tokenId, TokenStatus status) async {
    final index = _tokens.indexWhere((t) => t.id == tokenId);
    if (index != -1) {
      _tokens[index] = _tokens[index].copyWith(
        status: status,
        calledAt: status == TokenStatus.called ? DateTime.now() : _tokens[index].calledAt,
      );
      _controller.add(List.from(_tokens));
    }
  }

  @override
  Future<Token?> getActiveTokenByPatientId(String patientId) async {
    try {
      return _tokens.firstWhere((t) => t.patientId == patientId && t.status != TokenStatus.completed && t.status != TokenStatus.skipped);
    } catch (_) {
      return null;
    }
  }

  @override
  Stream<List<Token>> watchTokensByClinicId(String clinicId) async* {
    yield _tokens.where((t) => t.clinicId == clinicId).toList();
    yield* _controller.stream.map((list) => list.where((t) => t.clinicId == clinicId).toList());
  }
}
