import 'package:meta/meta.dart';

/// {@template input}
/// Base class for a form input holding a [value] and its [status].
///
/// [E] is the error type, usually `String`.
///
/// Subclasses provide [validators] and, optionally, implement [Updatable].
/// Equality is left to subclasses (freezed recommended).
/// {@endtemplate}
@immutable
abstract class Inputz<T, E> {
  /// {@macro input}
  const Inputz(this.value, {this.status = .pure});

  /// Current value.
  final T value;

  /// Whether the value was modified by the user.
  final InputStatus status;

  /// Validators run in order; the first error wins.
  List<Validator<T, E>> get validators;

  /// Whether the input is untouched.
  bool get isPure => status == .pure;

  /// Whether the input was modified.
  bool get isDirty => status == .dirty;

  /// The first validation error, or `null` when valid.
  E? get error {
    for (final validator in validators) {
      final error = validator(value);
      if (error != null) return error;
    }
    return null;
  }

  /// Whether [value] passes all [validators].
  bool get isValid => error == null;

  /// Whether [value] fails any of [validators].
  bool get isNotValid => !isValid;

  /// [error] once the input is dirty, otherwise `null`.
  E? get displayError => isPure ? null : error;
}

/// Whether an [Inputz] was modified by the user.
enum InputStatus {
  /// Untouched, errors are not displayed.
  pure,

  /// Modified, errors are displayed.
  dirty,
}

/// Returns an error of type [E] for [value], or `null` when it is valid.
///
/// Validators taking `T?` (e.g. from form_builder_validators) are assignable
/// to `Validator<T, String>` as well.
typedef Validator<T, E> = E? Function(T value);

/// Inputs that update their value and mark themselves as dirty in one call.
///
/// Implement it in your app's base input; subclasses must return their own
/// type from [update], which [ToDirty.toDirty] relies on.
abstract interface class Updatable<T> {
  /// Current value, provided by [Inputz].
  T get value;

  /// Returns a copy with [value], marked as dirty.
  Updatable<T> update(T value);
}

/// Adds [toDirty] to every [Updatable] input.
extension ToDirty<I extends Updatable<Object?>> on I {
  /// Returns a dirty copy with the same value, e.g. to show errors on submit.
  I toDirty() => update(value) as I;
}
