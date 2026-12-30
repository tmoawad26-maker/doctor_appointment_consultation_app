/// Result of a Firebase operation: either [data] or an [error].
sealed class FirebaseResult<T> {
  const FirebaseResult();

  const factory FirebaseResult.success(T data) = FirebaseSuccess<T>;
  const factory FirebaseResult.failure(String error) = FirebaseFailure<T>;

  R when<R>({
    required R Function(T data) success,
    required R Function(String message) failure,
  }) {
    return switch (this) {
      FirebaseSuccess<T>(:final data) => success(data),
      FirebaseFailure<T>(:final error) => failure(error),
    };
  }

}

final class FirebaseSuccess<T> extends FirebaseResult<T> {
  const FirebaseSuccess(this.data);

  final T data;
}

final class FirebaseFailure<T> extends FirebaseResult<T> {
  const FirebaseFailure(this.error);

  final String error;
}
