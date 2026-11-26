import 'package:inputz/src/input.dart';

/// Aggregates validation of selected [inputs] in a form state.
mixin InputzMixin {
  /// Inputs taken into account; select conditionally,
  /// e.g. `[name, if (hasPets) pets]`.
  List<Input<dynamic, dynamic>> get inputs;

  /// Whether all [inputs] are valid.
  bool get isValid => inputs.every((input) => input.isValid);

  /// Whether all [inputs] are untouched.
  bool get isPure => inputs.every((input) => input.isPure);

  /// Whether any of [inputs] was modified.
  bool get isDirty => !isPure;
}
