sealed class AuthResult<T> {
  const AuthResult();

  R when<R>({
    required R Function(T data) success,
    required R Function(String message) failure,
  }) {
    return switch (this) {
      AuthSuccess<T>(:final data) => success(data),
      AuthFailure<T>(:final message) => failure(message),
    };
  }
}

final class AuthSuccess<T> extends AuthResult<T> {
  const AuthSuccess(this.data);

  final T data;
}

final class AuthFailure<T> extends AuthResult<T> {
  const AuthFailure(this.message);

  final String message;
}
