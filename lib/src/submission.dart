import 'package:collection/collection.dart';
import 'package:meta/meta.dart';

/// State of a form submission.
///
/// The recommended way is to use a non-nullable class as [T], e.g. a
/// `Result`, so [result] is `null` only until the submission is completed:
///
/// ```dart
/// final Submission<Result<String>> submission;
///
/// if (state.submission.result case final result?) {
///   // completed: handle success or error
/// }
/// ```
@immutable
sealed class Submission<T> {
  /// Creates a [Submission].
  const Submission();

  /// Not submitted yet.
  const factory Submission.initial() = SubmissionInitial<T>;

  /// Submission in progress.
  const factory Submission.pending() = SubmissionPending<T>;

  /// Submission completed with [result].
  const factory Submission.completed(T result) = SubmissionCompleted<T>;

  /// Whether this is [SubmissionInitial].
  bool get isInitial => this is SubmissionInitial<T>;

  /// Whether this is [SubmissionPending].
  bool get isPending => this is SubmissionPending<T>;

  /// Whether this is [SubmissionCompleted].
  bool get isCompleted => this is SubmissionCompleted<T>;

  /// The result once completed, otherwise `null`.
  T? get result => null;

  @override
  bool operator ==(Object other) =>
      other is Submission<T> &&
      other.runtimeType == runtimeType &&
      const DeepCollectionEquality().equals(other.result, result);

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(result));

  @override
  String toString() => switch (this) {
    SubmissionInitial() => 'Submission.initial()',
    SubmissionPending() => 'Submission.pending()',
    SubmissionCompleted(:final result) => 'Submission.completed($result)',
  };
}

/// Not submitted yet.
final class SubmissionInitial<T> extends Submission<T> {
  /// Creates a [SubmissionInitial].
  const SubmissionInitial();
}

/// Submission in progress.
final class SubmissionPending<T> extends Submission<T> {
  /// Creates a [SubmissionPending].
  const SubmissionPending();
}

/// Submission completed with [result].
final class SubmissionCompleted<T> extends Submission<T> {
  /// Creates a [SubmissionCompleted].
  const SubmissionCompleted(this.result);

  @override
  final T result;
}
