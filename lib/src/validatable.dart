/// An object that can be validated, e.g. an input or an input group.
abstract interface class Validatable {
  /// Whether it is valid.
  bool get isValid;

  /// Whether it is invalid.
  bool get isNotValid;

  /// Whether it is pure, i.e. untouched.
  bool get isPure;

  /// Whether it is dirty, i.e. touched.
  bool get isDirty;
}
