import 'package:doctor_appointment_consultation_app/core/utils/app_strings.dart';

/// Application-level Firebase error represented by a localized message key.
class FirebaseExceptionMessage implements Exception {
  const FirebaseExceptionMessage({required this.code, required this.message});

  final String code;
  final String message;

  factory FirebaseExceptionMessage.fromCode(String code) =>
      FirebaseExceptionMessage(code: code, message: getErrorMessage(code));

  static String getErrorMessage(String errorCode) {
    switch (errorCode) {
      case 'invalid-email':
        return AppStrings.authInvalidEmail;
      case 'user-disabled':
        return AppStrings.authUserDisabled;
      case 'user-not-found':
        return AppStrings.authUserNotFound;
      case 'wrong-password':
        return AppStrings.authWrongPassword;
      case 'invalid-credential':
        return AppStrings.authInvalidCredential;
      case 'email-already-in-use':
        return AppStrings.authEmailAlreadyInUse;
      case 'weak-password':
        return AppStrings.authWeakPassword;
      case 'too-many-requests':
        return AppStrings.authTooManyRequests;
      case 'operation-not-allowed':
        return AppStrings.authOperationNotAllowed;
      case 'unknown':
        return AppStrings.authUnknown;
      default:
        return AppStrings.authFailed;
    }
  }

  @override
  String toString() => message;
}
