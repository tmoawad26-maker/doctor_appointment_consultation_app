part of 'auth_cubit.dart';

@immutable
sealed class AuthState {
  const AuthState();
}

final class AuthInitial extends AuthState {
  const AuthInitial();
}

final class AuthLoadingState extends AuthState {
  const AuthLoadingState();
}

final class AuthSuccessState extends AuthState {
  const AuthSuccessState(this.user);

  final AuthenticatedUser user;
}

final class AuthFailureState extends AuthState {
  const AuthFailureState(this.errorMessage);

  final String errorMessage;
}
