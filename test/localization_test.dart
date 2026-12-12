import 'dart:convert';
import 'dart:io';
import 'dart:ui' show Locale;

import 'package:five_little_killer_stories/adventure/confrontation.dart';
import 'package:five_little_killer_stories/adventure/session.dart';
import 'package:five_little_killer_stories/adventure/story.dart';
import 'package:five_little_killer_stories/i18n/strings.g.dart';
import 'package:five_little_killer_stories/platform/language.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  localeFiles();

  test('Items have captions and objective lists match the story milestones', () async {
    for (final Story story in await loadStories()) {
      for (final AppLocale locale in AppLocale.values) {
        expect(taleTexts(locale.translations)[story.id]!.objectives.keys.toSet(), story.milestones.keys.toSet(), reason: '${locale.languageTag}/${story.id}');
      }
      final Set<String> keys = {
        for (final action in story.discoveries.values) ...[action.item, ...action.tools],
        for (final recipe in story.recipes) ...[...recipe.parts, recipe.result],
      }..remove('');
      for (final key in keys) {
        expect(story.itemName(key), isNotEmpty, reason: '${story.id} / $key');
      }
    }
  });

  test('Translated choices and camp dialogues keep their gameplay indices in every locale', () {
    final Translations base = AppLocale.values.first.translations;
    for (final AppLocale locale in AppLocale.values.skip(1)) {
      final Translations text = locale.translations;
      expect(text.camp.names.length, base.camp.names.length);
      expect(text.camp.asides.map((chapter) => chapter.length), base.camp.asides.map((chapter) => chapter.length));
      for (final MapEntry<String, StoryText> story in taleTexts(base).entries) {
        final StoryText localized = taleTexts(text)[story.key]!;
        for (final MapEntry<String, PuzzleText> puzzle in story.value.puzzles.entries) {
          final PuzzleText options = localized.puzzles[puzzle.key]!;
          final String location = '${locale.languageTag}/${story.key}/${puzzle.key}';
          expect(options.labels.length, puzzle.value.labels.length, reason: location);
          expect(options.positions?.length, puzzle.value.positions?.length, reason: location);
          expect(options.replies?.length, puzzle.value.replies?.length, reason: location);
        }
      }
    }
  });

  test('Speech is unquoted and every film beat has a speaker or a silent caption slot', () {
    for (final AppLocale locale in AppLocale.values) {
      final Translations text = locale.translations;
      final List<String> spoken = [
        ...text.camp.asides.expand((chapter) => chapter),
        ...text.camp.responses.values,
        ...text.camp.goodbyes,
        for (final line in text.camp.talks.values) line.reply,
        ...text.inquiry.returns.expand((chapter) => chapter),
        ...text.staging.challenge.values,
        ...text.staging.revelation,
        text.staging.rose,
        text.staging.heard,
        text.endings.last,
        text.endings.leaveOn,
        text.endings.radioCall,
        text.endings.answerAdrian,
        for (final ExchangeText script in text.inquiry.cases.values) ...[script.opening, script.refusal, script.recognition, script.objection, script.closing],
        text.prologue.bus,
        text.broadcast.interruption,
        text.broadcast.billy,
        text.broadcast.freddy,
      ];
      for (final (i, id) in chapterIds.indexed) {
        final StoryText story = taleTexts(text)[id]!;
        for (final (caption, speakers) in [
          (story.opening, text.staging.openingSpeakers[i]),
          if (id != 'dawn') (story.ending, text.staging.closingSpeakers[i]),
        ]) {
          final List<String> lines = caption.split('\n').where((line) => line.isNotEmpty).toList();
          expect(speakers, hasLength(lines.length), reason: id);
          spoken.addAll(lines);
        }
        for (final WitnessText witness in story.witnesses.values) {
          spoken.addAll([witness.greeting, witness.aside]);
        }
        for (final PuzzleText puzzle in story.puzzles.values) {
          spoken.addAll(puzzle.replies ?? const []);
        }
      }
      for (final line in spoken) {
        expect(line, isNotEmpty);
        expect(line, isNot(matches(RegExp(r'^[«“"]'))), reason: line);
      }
    }
  });

  test('A crafted item and a duel response resume in the current language', () async {
    final Session session = Session.decode(
      await loadStories(),
      '{"version":1,"chapter":0,"unlocked":0,"room":1,"phase":"explore","seen":["torch","cell"],"crafted":["litTorch"],"memories":[],"held":"litTorch"}',
    );
    expect(session.bag, [session.held]);
    expect(session.story.itemName(session.held), taleTexts()['noir']!.items['litTorch']);
    final duel = Confrontation(1)
      ..act(2)
      ..act(0);
    final Map<String, Object> checkpoint = duel.checkpoint();
    expect(checkpoint['feedback'], 'aligned', reason: 'a checkpoint stores the response, not its text');
    expect(Confrontation.resume(1, checkpoint).feedback, strings.response.aligned);
    await LocaleSettings.setLocale(AppLocale.fr);
    addTearDown(() => LocaleSettings.setLocaleSync(AppLocale.en));
    final Confrontation french = Confrontation.resume(1, checkpoint);
    expect(french.score, 1);
    expect(french.feedback, AppLocale.fr.translations.response.aligned);
  });
}

Object? _shape(Object? node) => switch (node) {
  final Map<String, dynamic> map => {for (final MapEntry<String, dynamic> entry in map.entries) entry.key: _shape(entry.value)},
  final List<dynamic> list => [for (final item in list) _shape(item)],
  final String text => (RegExp(r'\$\{(\w+)\}').allMatches(text).map((match) => match[1]).toList()..sort()).join(','),
  _ => node,
};

/// Every file of a language, keyed by its path under the language folder.
Map<String, Object?> _language(String code) {
  final Directory folder = Directory('assets/languages/$code');
  return {
    for (final File file in folder.listSync(recursive: true).whereType<File>().where((file) => file.path.endsWith('.json')))
      file.path.substring(folder.path.length + 1): _shape(jsonDecode(file.readAsStringSync())),
  };
}

void localeFiles() {
  test('Files, keys, list lengths and parameters match across locales', () {
    final Map<String, Object?> reference = _language(AppLocale.values.first.languageCode);
    for (final AppLocale locale in AppLocale.values.skip(1)) {
      expect(_language(locale.languageCode), reference, reason: locale.languageTag);
    }
  });

  test('The device language is used when the game speaks it, and English otherwise', () {
    expect(deviceLanguage(const [Locale('fr', 'CA'), Locale('en')]), AppLocale.fr);
    expect(deviceLanguage(const [Locale('de'), Locale('en', 'GB')]), AppLocale.en);
    expect(deviceLanguage(const [Locale('ja')]), AppLocale.en);
  });

  test('A save opened in French resumes unchanged in English', () async {
    await LocaleSettings.setLocale(AppLocale.fr);
    addTearDown(() => LocaleSettings.setLocaleSync(AppLocale.en));
    final Session french = Session.decode(
      List.of(await loadStories()),
      '{"version":1,"chapter":0,"unlocked":0,"room":1,"phase":"explore","seen":["blanc","lieutenant","ticket","map"],"crafted":[],"memories":[],"held":""}',
    );
    final String saved = french.encode();
    expect(french.place.name, 'Bureau du détective');
    await LocaleSettings.setLocale(AppLocale.en);
    final List<Story> english = await loadStories();
    final Session resumed = Session.decode(english, saved);
    expect(resumed.encode(), saved);
    expect(resumed.place.name, 'Detective’s office');
    expect(resumed.story.time, 'Late afternoon');
    french.retell(english);
    expect(french.place.name, resumed.place.name);
    expect(french.encode(), saved);
  });
}
