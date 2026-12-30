import 'package:doctor_appointment_consultation_app/features/auth/domain/entities/authenticated_user.dart';
import 'package:doctor_appointment_consultation_app/features/auth/domain/repositories/auth_repository.dart';

class GetCurrentUserUseCase {
  const GetCurrentUserUseCase(this._repository);

  final AuthRepository _repository;

  AuthenticatedUser? call() => _repository.currentUser;
}
