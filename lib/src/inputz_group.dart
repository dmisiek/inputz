import 'package:inputz/src/inputz.dart';
import 'package:inputz/src/validatable.dart';

/// Validates several [inputs] as one, e.g. a form state.
///
/// Mixed into an [Inputz], e.g. a list input, it also has validators and a
/// status of its own, and they count too.
mixin InputzGroup implements Validatable {
  /// Inputs and nested groups to validate,
  /// e.g. `[email, details, if (invoice) taxId]`.
  List<Validatable> get inputs;

  /// Whether all [inputs] are valid and its own validators pass.
  @override
  bool get isValid => _isSelfValid && inputs.every((input) => input.isValid);

  /// Whether any of [inputs] is invalid or any of its own validators fails.
  @override
  bool get isNotValid => !isValid;

  /// Whether all [inputs] and its own status are pure.
  ///
  /// [Inputz.status] tells whether the group itself is dirty.
  @override
  bool get isPure => _isSelfPure && inputs.every((input) => input.isPure);

  /// Whether any of [inputs] or its own status is dirty.
  ///
  /// [Inputz.status] tells whether the group itself is dirty.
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
