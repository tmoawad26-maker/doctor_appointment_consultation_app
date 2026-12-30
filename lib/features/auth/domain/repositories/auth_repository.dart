import 'package:doctor_appointment_consultation_app/features/auth/domain/entities/authenticated_user.dart';
import 'package:doctor_appointment_consultation_app/features/auth/domain/repositories/auth_result.dart';

abstract interface class AuthRepository {
  AuthenticatedUser? get currentUser;

  Future<AuthResult<AuthenticatedUser>> signIn({
    required String email,
    required String password,
  });

  Future<AuthResult<AuthenticatedUser>> register({
    required String email,
    required String password,
  });
}
