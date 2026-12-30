import 'package:doctor_appointment_consultation_app/features/auth/domain/entities/authenticated_user.dart';
import 'package:doctor_appointment_consultation_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:doctor_appointment_consultation_app/features/auth/domain/repositories/auth_result.dart';

class RegisterUseCase {
  const RegisterUseCase(this._repository);

  final AuthRepository _repository;

  Future<AuthResult<AuthenticatedUser>> call({
    required String email,
    required String password,
  }) => _repository.register(email: email, password: password);
}
