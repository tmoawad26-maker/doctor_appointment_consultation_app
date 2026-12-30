import 'package:doctor_appointment_consultation_app/core/network/firebase_result.dart';
import 'package:doctor_appointment_consultation_app/core/network/firebase_service.dart';
import 'package:doctor_appointment_consultation_app/core/utils/app_strings.dart';
import 'package:doctor_appointment_consultation_app/features/auth/domain/entities/authenticated_user.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthRemoteDataSource {
  final FirebaseService firebaseService;
  AuthRemoteDataSource(this.firebaseService);

  AuthenticatedUser? get currentUser {
    final user = firebaseService.currentUser;
    if (user == null) return null;
    return AuthenticatedUser(
      id: user.uid,
      email: user.email ?? '',
      displayName: user.displayName,
    );
  }

  Future<FirebaseResult<AuthenticatedUser>> signIn({
    required String email,
    required String password,
  }) async {
    final userAuth = await firebaseService.loginWithEmailAndPassword(
      email: email,
      password: password,
    );
    return _mapUser(userAuth);
  }

  Future<FirebaseResult<AuthenticatedUser>> signUp({
    required String email,
    required String password,
  }) async {
    final userAuth = await firebaseService.register(
      email: email,
      password: password,
    );
    return _mapUser(userAuth);
  }

  FirebaseResult<AuthenticatedUser> _mapUser(
    FirebaseResult<UserCredential> result,
  ) {
    return result.when(
      success: (credential) {
        final user = credential.user;
        if (user == null) {
          return const FirebaseResult.failure(AppStrings.authMissingUser);
        }
        return FirebaseResult.success(
          AuthenticatedUser(
            id: user.uid,
            email: user.email ?? '',
            displayName: user.displayName,
          ),
        );
      },
      failure: FirebaseResult.failure,
    );
  }
}
