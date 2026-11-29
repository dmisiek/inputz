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
sealed class Submit<T> with Equatable {
  /// Creates a [Submit].
  const Submit();

  /// Not submitted yet.
  const factory Submit.initial() = SubmitInitial<T>;

  /// Submission in progress.
  const factory Submit.pending() = SubmitPending<T>;

  /// Submission finished with [result].
  const factory Submit.result(T result) = SubmitResult<T>;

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
final class SubmitInitial<T> extends Submit<T> {
  /// Creates a [SubmitInitial].
  const SubmitInitial();
}

/// Submission in progress.
final class SubmitPending<T> extends Submit<T> {
  /// Creates a [SubmitPending].
  const SubmitPending();
}

/// Submission finished with [result].
final class SubmitResult<T> extends Submit<T> {
  /// Creates a [SubmitResult].
  const SubmitResult(this.result);

  @override
  final T result;

  @override
  List<Object?> get props => [result];
}
