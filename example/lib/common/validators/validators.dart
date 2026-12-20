import 'package:inputz/inputz.dart';
import 'package:inputz_example/common/validators/distinct_texts_validator.dart';
import 'package:inputz_example/common/validators/min_items_validator.dart';

/// The app's own validators, next to those from form_builder_validators.
/// Each one lives in its own file; this class is the single entry point.
abstract final class Validators {
  static Validator<List<T>, String> minItems<T>(int min, {String? errorText}) =>
      MinItemsValidator<T>(min, errorText: errorText).call;

  static Validator<List<T>, String> distinctTexts<T>(
    String Function(T item) text, {
    String? errorText,
  }) => DistinctTextsValidator<T>(text, errorText: errorText).call;
}
