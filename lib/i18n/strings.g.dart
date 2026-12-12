/// Generated file. Do not edit.
///
/// Source: assets/languages
/// To regenerate, run: `dart run slang`
///
/// Locales: 2
/// Strings: 3976 (1988 per locale)

// coverage:ignore-file
// ignore_for_file: type=lint, unused_import

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'package:slang_flutter/slang_flutter.dart';
export 'package:slang_flutter/slang_flutter.dart';

import 'strings_en.g.dart' as l_en;
part 'strings_fr.g.dart';

/// Supported locales.
///
/// Usage:
/// - LocaleSettings.setLocale(AppLocale.fr) // set locale
/// - Locale locale = AppLocale.fr.flutterLocale // get flutter locale from enum
/// - if (LocaleSettings.currentLocale == AppLocale.fr) // locale check
enum AppLocale with BaseAppLocale<AppLocale, Translations> {
  fr(languageCode: 'fr'),
  en(languageCode: 'en');

  const AppLocale({
    required this.languageCode,
    this.scriptCode, // ignore: unused_element, unused_element_parameter
    this.countryCode, // ignore: unused_element, unused_element_parameter
  });

  @override
  final String languageCode;
  @override
  final String? scriptCode;
  @override
  final String? countryCode;

  @override
  Future<Translations> build({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
  }) async {
    return buildSync(
      overrides: overrides,
      cardinalResolver: cardinalResolver,
      ordinalResolver: ordinalResolver,
    );
  }

  @override
  Translations buildSync({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
  }) {
    switch (this) {
      case AppLocale.fr:
        return TranslationsFr(
          overrides: overrides,
          cardinalResolver: cardinalResolver,
          ordinalResolver: ordinalResolver,
        );
      case AppLocale.en:
        return l_en.TranslationsEn(
          overrides: overrides,
          cardinalResolver: cardinalResolver,
          ordinalResolver: ordinalResolver,
        );
    }
  }

  /// Gets current instance managed by [LocaleSettings].
  Translations get translations => LocaleSettings.instance.getTranslations(this);
}

/// Method A: Simple
///
/// No rebuild after locale change.
/// Translation happens during initialization of the widget (call of strings).
/// Configurable via 'translate_var'.
///
/// Usage:
/// String a = strings.someKey.anotherKey;
Translations get strings => LocaleSettings.instance.currentTranslations;

/// Method B: Advanced
///
/// All widgets using this method will trigger a rebuild when locale changes.
/// Use this if you have e.g. a settings page where the user can select the locale during runtime.
///
/// Step 1:
/// wrap your App with
/// TranslationProvider(
/// 	child: MyApp()
/// );
///
/// Step 2:
/// final strings = Translations.of(context); // Get strings variable.
/// String a = strings.someKey.anotherKey; // Use strings variable.
class TranslationProvider extends BaseTranslationProvider<AppLocale, Translations> {
  TranslationProvider({required super.child}) : super(settings: LocaleSettings.instance);

  static InheritedLocaleData<AppLocale, Translations> of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context);
}

/// Method B shorthand via [BuildContext] extension method.
/// Configurable via 'translate_var'.
///
/// Usage (e.g. in a widget's build method):
/// context.strings.someKey.anotherKey
extension BuildContextTranslationsExtension on BuildContext {
  Translations get strings => TranslationProvider.of(this).translations;
}

/// Manages all translation instances and the current locale
class LocaleSettings extends BaseFlutterLocaleSettings<AppLocale, Translations> {
  LocaleSettings._()
    : super(
        utils: AppLocaleUtils.instance,
        lazy: false,
      );

  static final instance = LocaleSettings._();

  // static aliases (checkout base methods for documentation)
  static AppLocale get currentLocale => instance.currentLocale;
  static Stream<AppLocale> getLocaleStream() => instance.getLocaleStream();
  static Future<AppLocale> setLocale(AppLocale locale, {bool? listenToDeviceLocale = false}) => instance.setLocale(locale, listenToDeviceLocale: listenToDeviceLocale);
  static Future<AppLocale> setLocaleRaw(String rawLocale, {bool? listenToDeviceLocale = false}) => instance.setLocaleRaw(rawLocale, listenToDeviceLocale: listenToDeviceLocale);
  static Future<AppLocale> useDeviceLocale() => instance.useDeviceLocale();
  static Future<void> setPluralResolver({String? language, AppLocale? locale, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver}) => instance.setPluralResolver(
    language: language,
    locale: locale,
    cardinalResolver: cardinalResolver,
    ordinalResolver: ordinalResolver,
  );

  // synchronous versions
  static AppLocale setLocaleSync(AppLocale locale, {bool? listenToDeviceLocale = false}) => instance.setLocaleSync(locale, listenToDeviceLocale: listenToDeviceLocale);
  static AppLocale setLocaleRawSync(String rawLocale, {bool? listenToDeviceLocale = false}) => instance.setLocaleRawSync(rawLocale, listenToDeviceLocale: listenToDeviceLocale);
  static AppLocale useDeviceLocaleSync() => instance.useDeviceLocaleSync();
  static void setPluralResolverSync({String? language, AppLocale? locale, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver}) => instance.setPluralResolverSync(
    language: language,
    locale: locale,
    cardinalResolver: cardinalResolver,
    ordinalResolver: ordinalResolver,
  );
}

/// Provides utility functions without any side effects.
class AppLocaleUtils extends BaseAppLocaleUtils<AppLocale, Translations> {
  AppLocaleUtils._()
    : super(
        baseLocale: AppLocale.fr,
        locales: AppLocale.values,
      );

  static final instance = AppLocaleUtils._();

  // static aliases (checkout base methods for documentation)
  static AppLocale parse(String rawLocale) => instance.parse(rawLocale);
  static AppLocale parseLocaleParts({required String languageCode, String? scriptCode, String? countryCode}) =>
      instance.parseLocaleParts(languageCode: languageCode, scriptCode: scriptCode, countryCode: countryCode);
  static AppLocale findDeviceLocale() => instance.findDeviceLocale();
  static List<Locale> get supportedLocales => instance.supportedLocales;
  static List<String> get supportedLocalesRaw => instance.supportedLocalesRaw;
}

// interfaces generated as mixins

mixin CampTalkText {
  String get ask;
  String get reply;
  String? get note => null;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CampTalkText) return false;

    final fields = $fields;
    final otherFields = other.$fields;
    for (int i = 0; i < fields.length; i++) {
      if (fields[i] != otherFields[i]) return false;
    }

    return true;
  }

  @override
  int get hashCode {
    final fields = $fields;
    int result = fields.first.hashCode;
    for (final element in fields.skip(1)) {
      result *= element.hashCode;
    }

    return result;
  }

  List<Object?> get $fields => [
    ask,
    reply,
    note,
  ];
}

mixin ExchangeText {
  String get opening;
  String get object;
  List<String> get details;
  String get refusal;
  String get recognition;
  String get objection;
  String get closing;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ExchangeText) return false;

    final fields = $fields;
    final otherFields = other.$fields;
    for (int i = 0; i < fields.length; i++) {
      if (fields[i] != otherFields[i]) return false;
    }

    return true;
  }

  @override
  int get hashCode {
    final fields = $fields;
    int result = fields.first.hashCode;
    for (final element in fields.skip(1)) {
      result *= element.hashCode;
    }

    return result;
  }

  List<Object?> get $fields => [
    opening,
    object,
    details,
    refusal,
    recognition,
    objection,
    closing,
  ];
}

mixin RoomText {
  String get name;
  String get description;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! RoomText) return false;

    final fields = $fields;
    final otherFields = other.$fields;
    for (int i = 0; i < fields.length; i++) {
      if (fields[i] != otherFields[i]) return false;
    }

    return true;
  }

  @override
  int get hashCode {
    final fields = $fields;
    int result = fields.first.hashCode;
    for (final element in fields.skip(1)) {
      result *= element.hashCode;
    }

    return result;
  }

  List<Object?> get $fields => [
    name,
    description,
  ];
}

mixin DiscoveryText {
  String get name;
  String get text;
  String? get hint => null;
  String? get target => null;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! DiscoveryText) return false;

    final fields = $fields;
    final otherFields = other.$fields;
    for (int i = 0; i < fields.length; i++) {
      if (fields[i] != otherFields[i]) return false;
    }

    return true;
  }

  @override
  int get hashCode {
    final fields = $fields;
    int result = fields.first.hashCode;
    for (final element in fields.skip(1)) {
      result *= element.hashCode;
    }

    return result;
  }

  List<Object?> get $fields => [
    name,
    text,
    hint,
    target,
  ];
}

mixin WitnessText {
  String get name;
  String get aside;
  String get greeting;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! WitnessText) return false;

    final fields = $fields;
    final otherFields = other.$fields;
    for (int i = 0; i < fields.length; i++) {
      if (fields[i] != otherFields[i]) return false;
    }

    return true;
  }

  @override
  int get hashCode {
    final fields = $fields;
    int result = fields.first.hashCode;
    for (final element in fields.skip(1)) {
      result *= element.hashCode;
    }

    return result;
  }

  List<Object?> get $fields => [
    name,
    aside,
    greeting,
  ];
}

mixin PuzzleText {
  String get prompt;
  List<String> get labels;
  List<String>? get positions => null;
  List<String>? get replies => null;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PuzzleText) return false;

    final fields = $fields;
    final otherFields = other.$fields;
    for (int i = 0; i < fields.length; i++) {
      if (fields[i] != otherFields[i]) return false;
    }

    return true;
  }

  @override
  int get hashCode {
    final fields = $fields;
    int result = fields.first.hashCode;
    for (final element in fields.skip(1)) {
      result *= element.hashCode;
    }

    return result;
  }

  List<Object?> get $fields => [
    prompt,
    labels,
    positions,
    replies,
  ];
}

mixin StoryText {
  String get title;
  String get who;
  String get time;
  String get opening;
  String get ending;
  String get memento;
  Map<String, RoomText> get rooms;
  Map<String, DiscoveryText> get discoveries;
  Map<String, WitnessText> get witnesses;
  Map<String, PuzzleText> get puzzles;
  Map<String, String> get items;
  Map<String, String> get recipes;
  Map<String, String> get objectives;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! StoryText) return false;

    final fields = $fields;
    final otherFields = other.$fields;
    for (int i = 0; i < fields.length; i++) {
      if (fields[i] != otherFields[i]) return false;
    }

    return true;
  }

  @override
  int get hashCode {
    final fields = $fields;
    int result = fields.first.hashCode;
    for (final element in fields.skip(1)) {
      result *= element.hashCode;
    }

    return result;
  }

  List<Object?> get $fields => [
    title,
    who,
    time,
    opening,
    ending,
    memento,
    rooms,
    discoveries,
    witnesses,
    puzzles,
    items,
    recipes,
    objectives,
  ];
}
