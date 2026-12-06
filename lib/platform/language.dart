import 'dart:ui' show Locale, PlatformDispatcher;

import 'package:five_little_killer_stories/i18n/strings.g.dart';

/// Native names of the languages the game is written in. They are shown in
/// their own language, whatever the current one.
const Map<AppLocale, String> languageNames = {AppLocale.fr: 'Français', AppLocale.en: 'English'};

/// The first of the device's preferred languages that the game is written in.
/// Players whose device speaks none of them get English rather than the
/// French reference text.
AppLocale deviceLanguage([List<Locale>? preferred]) {
  for (final Locale locale in preferred ?? PlatformDispatcher.instance.locales) {
    for (final AppLocale candidate in AppLocale.values) {
      if (candidate.languageCode == locale.languageCode) {
        return candidate;
      }
    }
  }
  return AppLocale.en;
}
