import 'package:doctor_appointment_consultation_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:doctor_appointment_consultation_app/features/auth/domain/entities/authenticated_user.dart';
import 'package:doctor_appointment_consultation_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:doctor_appointment_consultation_app/features/auth/domain/repositories/auth_result.dart';

class AuthRepoImpl implements AuthRepository {
  final AuthRemoteDataSource authRemoteDataSource;
  AuthRepoImpl(this.authRemoteDataSource);

  @override
  AuthenticatedUser? get currentUser => authRemoteDataSource.currentUser;

  @override
  Future<AuthResult<AuthenticatedUser>> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final result = await authRemoteDataSource.signIn(
        email: email,
        password: password,
      );
      return result.when<AuthResult<AuthenticatedUser>>(
        success: AuthSuccess.new,
        failure: AuthFailure.new,
      );
    } catch (_) {
      return const AuthFailure(
        'Unable to complete authentication. Please try again.',
      );
    }
  }

  @override
  Future<AuthResult<AuthenticatedUser>> register({
    required String email,
    required String password,
  }) async {
    try {
      final result = await authRemoteDataSource.signUp(
        email: email,
        password: password,
      );
      return result.when<AuthResult<AuthenticatedUser>>(
        success: AuthSuccess.new,
        failure: AuthFailure.new,
      );
    } catch (_) {
      return const AuthFailure(
        'Unable to complete authentication. Please try again.',
      );
    }
  }
}
