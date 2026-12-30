import 'package:doctor_appointment_consultation_app/core/network/firebase_exception.dart';
import 'package:doctor_appointment_consultation_app/core/network/firebase_result.dart';
import 'package:doctor_appointment_consultation_app/core/utils/app_strings.dart';
import 'package:firebase_auth/firebase_auth.dart';

Future<FirebaseResult<T>> guard<T>(
  Future<T> Function() action, {
  String Function(FirebaseExceptionMessage exception)? mapError,
}) async {
  try {
    return FirebaseResult<T>.success(await action());
  } on FirebaseAuthException catch (error) {
    final exception = FirebaseExceptionMessage.fromCode(error.code);
    return FirebaseResult<T>.failure(
      mapError?.call(exception) ?? exception.message,
    );
  } on FirebaseException catch (error) {
    final exception = FirebaseExceptionMessage.fromCode(error.code);
    return FirebaseResult<T>.failure(
      mapError?.call(exception) ?? exception.message,
    );
  } catch (_) {
    return FirebaseResult<T>.failure(AppStrings.authUnexpectedFailure);
  }
}
