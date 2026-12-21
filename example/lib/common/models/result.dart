/// The outcome of an operation that can fail, as in Flutter's app
/// architecture guide.
sealed class Result<T> {
  const new();

  const factory ok(T value) = Ok._;

  const factory error(Exception error) = Error._;
}

final class Ok<T> extends Result<T> {
  const new _(this.value);

  final T value;

  @override
  String toString() => 'Result<$T>.ok($value)';
}

final class Error<T> extends Result<T> {
  const new _(this.error);

  final Exception error;

  @override
  String toString() => 'Result<$T>.error($error)';
}
