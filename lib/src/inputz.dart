/// @docImport 'package:inputz/src/updatable.dart';
library;

import 'package:inputz/src/validatable.dart';
import 'package:meta/meta.dart';

/// Base class for a form input holding a [value] and its [status].
///
/// [T] is the value type and [E] is the error type, usually `String`.
///
/// Subclasses provide [validators] and, optionally, implement [Updatable].
/// Equality is left to subclasses (freezed recommended).
@immutable
abstract class Inputz<T, E> implements Validatable {
  /// Creates an input with [value], pure by default.
  const Inputz(this.value, {this.status = .pure});

  /// Current value.
  final T value;

  /// Whether the input is pure or dirty.
  final InputStatus status;

  /// Validators run in order; the first error wins.
  List<Validator<T, E>> get validators;

  /// Whether [status] is pure.
  @override
  bool get isPure => status == .pure;

  /// Whether [status] is dirty.
  @override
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
  @override
  bool get isValid => error == null;

  /// Whether [value] fails any of [validators].
  @override
  bool get isNotValid => !isValid;

  /// [error] once [status] is dirty, otherwise `null`.
  E? get displayError => status == .pure ? null : error;
}

/// Whether an [Inputz] is pure or dirty.
enum InputStatus {
  /// Untouched; errors are not displayed.
  pure,

  /// Touched; errors are displayed.
  dirty,
}

/// Returns an error of type [E] for [value], or `null` when it is valid.
///
/// Validators taking `T?` (e.g. from form_builder_validators) are assignable
/// to `Validator<T, String>` as well.
typedef Validator<T, E> = E? Function(T value);
