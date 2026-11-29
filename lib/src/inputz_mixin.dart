import 'package:inputz/src/inputz.dart';

/// Aggregates validation of selected [inputs] in a form state.
mixin InputzMixin {
  /// Inputs taken into account; select conditionally,
  /// e.g. `[name, if (notifyMe) email]`.
  List<Inputz<dynamic, dynamic>> get inputs;

  /// Whether all [inputs] are valid.
  bool get isValid => inputs.every((input) => input.isValid);

  /// Whether any of [inputs] is invalid.
  bool get isNotValid => !isValid;

  /// Whether all [inputs] are untouched.
  bool get isPure => inputs.every((input) => input.isPure);

  /// Whether any of [inputs] was modified.
  bool get isDirty => !isPure;
}
