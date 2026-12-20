import 'package:inputz_example/l10n/l10n.dart';

final class const MinItemsValidator<T>(
  final int min, {
  final String? errorText,
}) {
  String? call(List<T> items) => items.length < min
      ? errorText ?? Translations.current.validatorMinItems(min)
      : null;
}
