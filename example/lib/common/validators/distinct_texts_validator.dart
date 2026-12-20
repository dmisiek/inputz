import 'package:inputz_example/l10n/l10n.dart';

/// Compares trimmed texts, ignoring case. Blank texts are skipped: a
/// `required` validator reports them.
final class const DistinctTextsValidator<T>(
  final String Function(T item) text, {
  final String? errorText,
}) {
  String? call(List<T> items) {
    final texts = [
      for (final item in items)
        if (text(item).trim() case final text when text.isNotEmpty)
          text.toLowerCase(),
    ];
    return texts.toSet().length < texts.length
        ? errorText ?? Translations.current.validatorDistinctTexts
        : null;
  }
}
