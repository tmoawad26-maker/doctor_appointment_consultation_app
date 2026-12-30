import 'package:firebase_auth/firebase_auth.dart';

import 'firebase_gaurd.dart';
import 'firebase_result.dart';

class FirebaseService {
  FirebaseService(this._auth);

  final FirebaseAuth _auth;

  User? get currentUser => _auth.currentUser;

  Future<FirebaseResult<UserCredential>> register({
    required String email,
    required String password,
  }) {
    return guard(
      () => _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      ),
    );
  }

  Future<FirebaseResult<UserCredential>> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) {
    return guard(
      () => _auth.signInWithEmailAndPassword(email: email, password: password),
    );
  }
}
