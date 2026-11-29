import 'package:equatable/equatable.dart';

/// State of a form submission.
///
/// The recommended way is to use a non-nullable class as [T], e.g. a
/// `Result`, so [result] is `null` only while there's no result yet:
///
/// ```dart
/// final Submit<Result<String>> submit;
///
/// if (state.submit.result case final result?) {
///   // finished: handle success or error
/// }
/// ```
sealed class const Submit<T>() extends Equatable {
  /// Creates a [Submit].
  this;

  /// Not submitted yet.
  const factory initial() = SubmitInitial<T>;

  /// Submission in progress.
  const factory pending() = SubmitPending<T>;

  /// Submission finished with [result].
  const factory result(T result) = SubmitResult<T>;

  /// Whether this is [SubmitInitial].
  bool get isInitial => this is SubmitInitial<T>;

  /// Whether this is [SubmitPending].
  bool get isPending => this is SubmitPending<T>;

  /// The result, if finished.
  T? get result => null;

  @override
  List<Object?> get props => const [];
}

/// Not submitted yet.
final class const SubmitInitial<T>() extends Submit<T> {
  /// Creates a [SubmitInitial].
  this;
}

/// Submission in progress.
final class const SubmitPending<T>() extends Submit<T> {
  /// Creates a [SubmitPending].
  this;
}

/// Submission finished with [result].
final class const SubmitResult<T>(@override final T result) extends Submit<T> {
  /// Creates a [SubmitResult].
  this;

  @override
  List<Object?> get props => [result];
}
