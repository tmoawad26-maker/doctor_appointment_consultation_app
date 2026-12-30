import 'package:bloc/bloc.dart';
import 'package:doctor_appointment_consultation_app/core/utils/app_strings.dart';
import 'package:doctor_appointment_consultation_app/features/auth/domain/entities/authenticated_user.dart';
import 'package:doctor_appointment_consultation_app/features/auth/domain/usecases/register_use_case.dart';
import 'package:doctor_appointment_consultation_app/features/auth/domain/usecases/sign_in_use_case.dart';
import 'package:meta/meta.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({required this.signInUseCase, required this.registerUseCase})
    : super(const AuthInitial());

  final SignInUseCase signInUseCase;
  final RegisterUseCase registerUseCase;

  Future<void> signIn({required String email, required String password}) async {
    if (state is AuthLoadingState) return;

    emit(const AuthLoadingState());
    try {
      final result = await signInUseCase(email: email, password: password);
      result.when<void>(
        success: (user) => emit(AuthSuccessState(user)),
        failure: (message) => emit(AuthFailureState(message)),
      );
    } catch (_) {
      emit(const AuthFailureState(AppStrings.authUnexpectedFailure));
    }
  }

  Future<void> register({
    required String email,
    required String password,
  }) async {
    if (state is AuthLoadingState) return;

    emit(const AuthLoadingState());
    try {
      final result = await registerUseCase(email: email, password: password);
      result.when<void>(
        success: (user) => emit(AuthSuccessState(user)),
        failure: (message) => emit(AuthFailureState(message)),
      );
    } catch (_) {
      emit(const AuthFailureState(AppStrings.authUnexpectedFailure));
    }
  }
}
