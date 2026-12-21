import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:inputz_example/l10n/output/localizations.dart';

export 'package:inputz_example/l10n/output/localizations.dart';

/// Texts for code without a `BuildContext`, such as validators.
abstract final class Translations {
  static const LocalizationsDelegate<AppLocalizations> delegate =
      _TranslationsDelegate();

  // Only the initial value; once the UI loads, the delegate switches it to
  // the app's locale.
  static AppLocalizations _current = lookupAppLocalizations(const Locale('en'));

  static AppLocalizations get current => _current;
}

class const _TranslationsDelegate()
    extends LocalizationsDelegate<AppLocalizations> {
  @override
  bool isSupported(Locale locale) {
    return AppLocalizations.delegate.isSupported(locale);
  }

  @override
  Future<AppLocalizations> load(Locale locale) {
    Translations._current = lookupAppLocalizations(locale);
    return SynchronousFuture(Translations._current);
  }

  @override
  bool shouldReload(_TranslationsDelegate old) => false;
}
