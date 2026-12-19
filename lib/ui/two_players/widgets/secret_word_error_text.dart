import '../../../domain/models/secret_word_error.dart';
import '../../../l10n/generated/app_localizations.dart';

/// What to tell the writer about [error], in the current language.
String secretWordErrorText(AppLocalizations l10n, SecretWordError error) =>
    switch (error) {
      SecretWordError.empty => l10n.wordErrorEmpty,
      SecretWordError.invalidCharacters => l10n.wordErrorInvalid,
      SecretWordError.tooShort => l10n.wordErrorTooShort,
      SecretWordError.tooLong => l10n.wordErrorTooLong,
    };
