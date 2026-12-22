import 'package:inputz/src/inputz.dart';
import 'package:inputz/src/validatable.dart';

/// Validates several [inputs] as one, e.g. a form state.
///
/// On an [Inputz], its own validators and status count too.
mixin InputzGroup implements Validatable {
  /// Inputs and nested groups to validate,
  /// e.g. `[email, details, if (invoice) taxId]`.
  List<Validatable> get inputs;

  /// Whether its own validators and all [inputs] are valid.
  @override
  bool get isValid => _isSelfValid && inputs.every((input) => input.isValid);

  /// Whether any of its own validators or [inputs] fails.
  @override
  bool get isNotValid => !isValid;

  /// Whether it and all [inputs] are untouched;
  ///
  /// [Inputz.status] tells whether the group itself was changed.
  @override
  bool get isPure => _isSelfPure && inputs.every((input) => input.isPure);

  /// Whether it or any of [inputs] was modified.
  ///
  /// [Inputz.status] tells whether the group itself was changed.
  @override
  bool get isDirty => !isPure;

  bool get _isSelfValid => switch (this) {
    Inputz(:final error) => error == null,
    _ => true,
  };

  bool get _isSelfPure => switch (this) {
    Inputz(:final status) => status == .pure,
    _ => true,
  };
}
