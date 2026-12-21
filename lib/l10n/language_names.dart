import 'gen/app_localizations.dart';

/// Each shipped language's name in that language. The language list shows
/// these whatever the current UI language is, so a user who landed in a
/// language they cannot read can still find their own.
const _endonyms = <String, String>{
  'en': 'English',
  'uk': 'Українська',
  'de': 'Deutsch',
  'fr': 'Français',
  'es': 'Español',
  'it': 'Italiano',
  'pt': 'Português',
  'pl': 'Polski',
  'zh': '简体中文',
  'ja': '日本語',
  'ko': '한국어',
  'hi': 'हिन्दी',
};

/// The name of language [code] in that language, or [code] itself for one
/// the app does not ship.
String languageEndonym(String code) => _endonyms[code] ?? code;

/// The language setting [code] as the app applies it: a code for a language
/// it no longer ships (removed since it was stored, or hand-edited) means
/// "follow the system", which is also how Preferences shows it.
String effectiveLocaleCode(String code) =>
    AppLocalizations.supportedLocales.any((l) => l.languageCode == code)
    ? code
    : '';

/// The language setting's options: '' (follow the system) first, then every
/// language the app ships, in the order the localisations list them.
List<String> languageChoices() => [
  '',
  for (final l in AppLocalizations.supportedLocales) l.languageCode,
];
