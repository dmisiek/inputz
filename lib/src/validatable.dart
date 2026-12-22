/// An object that can be validated, e.g. an input or an input group.
abstract interface class Validatable {
  /// Whether it is valid.
  bool get isValid;

  /// Whether it is invalid.
  bool get isNotValid;

  /// Whether it is untouched.
  bool get isPure;

  /// Whether it was modified.
  bool get isDirty;
}
