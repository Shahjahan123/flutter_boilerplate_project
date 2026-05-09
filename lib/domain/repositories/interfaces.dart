import 'package:waitfree_tdm/domain/entities/user.dart';
import 'package:waitfree_tdm/domain/entities/clinic.dart';
import 'package:waitfree_tdm/domain/entities/token.dart';
import 'package:waitfree_tdm/domain/entities/announcement.dart';

abstract class IAuthRepository {
  Future<User?> login(String email, String password);
  Future<void> logout();
  Future<User?> getCurrentUser();
  Future<void> register(String name, String email, String password, UserRole role);
}

abstract class IClinicRepository {
  Future<List<Clinic>> getClinics();
  Future<Clinic?> getClinicById(String id);
  Future<void> createClinic(Clinic clinic);
  Future<void> updateClinic(Clinic clinic);
  Future<List<Clinic>> getClinicsByDoctorId(String doctorId);
  Future<Clinic?> getClinicByAssistantId(String assistantId);
}

abstract class ITokenRepository {
  Future<List<Token>> getTokensByClinicId(String clinicId);
  Future<Token> bookToken(String clinicId, String patientId);
  Future<void> updateTokenStatus(String tokenId, TokenStatus status);
  Future<Token?> getActiveTokenByPatientId(String patientId);
  Stream<List<Token>> watchTokensByClinicId(String clinicId);
}

abstract class IAnnouncementRepository {
  Future<List<Announcement>> getAnnouncementsByClinicId(String clinicId);
  Future<void> createAnnouncement(Announcement announcement);
  Stream<List<Announcement>> watchAnnouncementsByClinicId(String clinicId);
}
