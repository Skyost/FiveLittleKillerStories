import 'package:five_little_killer_stories/adventure/confrontation.dart';
import 'package:five_little_killer_stories/adventure/session.dart';
import 'package:five_little_killer_stories/adventure/stage.dart';
import 'package:five_little_killer_stories/adventure/story.dart';
import 'package:five_little_killer_stories/i18n/strings.g.dart';
import 'package:five_little_killer_stories/ui/game_app.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'support.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late List<Story> stories;
  late Map<String, Stage> stages;
  setUpAll(() async {
    stories = await loadStories();
    stages = await loadStages();
  });

  test('Every passing line belongs to a discovery with a permanent notebook entry', () {
    for (final AppLocale locale in AppLocale.values) {
      for (final MapEntry<String, String> entry in locale.translations.staging.lines.entries) {
        final List<String> key = entry.key.split('_');
        final Story story = stories.singleWhere((s) => s.id == key.first);
        final Discovery a = story.discoveries[key.last]!;
        expect(a.text, isNotEmpty);
        expect(a.opensFieldNote && !a.cameo && !a.secret && !a.clue && !a.brief, isTrue, reason: entry.key);
        expect(entry.value, isNotEmpty);
      }
    }
  });

  test('Another voice only speaks a line that exists, from the object of its discovery', () {
    for (final AppLocale locale in AppLocale.values) {
      final Translations text = locale.translations;
      expect(text.staging.lines.keys, containsAll(text.staging.voices.keys), reason: locale.languageTag);
      for (final MapEntry<String, String> line in text.staging.lines.entries) {
        expect(line.value, isNot(matches(RegExp(r'^[«“"]'))), reason: 'a bubble already says who speaks: ${line.key}');
      }
    }
    for (final String key in AppLocale.en.translations.staging.voices.keys) {
      final List<String> parts = key.split('_');
      final Story story = stories.singleWhere((s) => s.id == parts.first);
      expect(stages[story.id]!.rooms[story.rooms.indexWhere((room) => room.actions.any((a) => a.id == parts.last))].spots, contains(parts.last), reason: key);
    }
  });

  test('Witness requests, closing lines, calls and evidence come from the tale files', () {
    for (final Story story in stories) {
      for (final Place place in story.rooms) {
        for (final Resident person in place.residents) {
          for (final String id in [person.waitsFor, person.hailsAfter, ...person.settledBy].where((id) => id.isNotEmpty)) {
            expect(story.discoveries, contains(id), reason: '${story.id}/${person.sprite}');
          }
          if (person.settledBy.isNotEmpty) {
            for (final AppLocale locale in AppLocale.values) {
              expect(locale.buildSync().inquiry.after, contains(person.sprite), reason: '${locale.languageTag} ${person.sprite}');
            }
          }
        }
      }
      for (final Discovery a in story.discoveries.values.where((a) => a.puzzle?.onSet ?? false)) {
        expect(a.puzzle!.kind, PuzzleKind.sequence, reason: '${story.id}/${a.id}');
      }
    }
    for (final AppLocale locale in AppLocale.values) {
      for (final String key in locale.buildSync().inquiry.reactions.keys) {
        final [String tale, String id] = key.split('_');
        expect(stories.firstWhere((story) => story.id == tale).discoveries, contains(id), reason: key);
      }
    }
    final Story noir = stories.first;
    final Resident blanc = noir.rooms.first.residents.firstWhere((r) => r.sprite == 'blanc');
    expect(blanc.reply({}), WitnessReply.request);
    expect(blanc.reply({'negatives'}), WitnessReply.aside);
    expect(blanc.reply({'negatives', 'alibi'}), WitnessReply.aside, reason: 'the badge is still missing');
    expect(blanc.reply({'negatives', 'alibi', 'badge'}), WitnessReply.settled);
    final Resident lieutenant = noir.rooms.first.residents.firstWhere((r) => r.sprite == 'lieutenant');
    expect(lieutenant.hails({}), isFalse);
    expect(lieutenant.hails({'ticket'}), isTrue);
    expect(lieutenant.hails({'ticket', 'lieutenant'}), isFalse);
    expect(noir.discoveries.values.where((a) => a.evidence).map((a) => a.id), unorderedEquals(['ticket', 'negatives']));
  });

  test('The notebook states what the player has worked out, one proof at a time, and keeps it on reload', () {
    final s = Session(stories);
    expect(s.insights, [Insight.tales]);
    s.seen.add('class');
    expect(s.insights, [Insight.tales, Insight.photo]);
    s.unlocked = 1;
    expect(s.insights, containsAll([Insight.photo, Insight.four, Insight.missing]));
    s.clues.addAll(['noir.umbrella', 'stage.cloak']);
    expect(s.insights, isNot(contains(Insight.thread)));
    expect(s.insights, isNot(contains(Insight.umbrella)));
    s.clues.addAll(['noir.spool', 'circus.umbrella']);
    s.cameos.addAll(['noir', 'stage']);
    expect(s.insights, containsAll([Insight.umbrella, Insight.thread, Insight.prompter]));
    s.unlocked = 5;
    expect(Session.decode(stories, s.encode()).insights, Insight.values.where((entry) => entry != Insight.missing && entry != Insight.witness));
    for (final AppLocale locale in AppLocale.values) {
      expect(locale.translations.journal.insights.keys.toSet(), {for (final Insight insight in Insight.values) insight.name}, reason: locale.languageTag);
    }
  });

  Future<void> start(WidgetTester tester, Session s, {Size size = const Size(980, 540)}) async {
    useWindow(tester, size);
    s
      ..chase = false
      ..sound = false
      ..unlocked = s.chapter
      ..started = true;
    s.cell = s.place.world.spawn;
    await tester.pumpWidget(GameApp(session: s, stages: stages, hasSave: true));
    await tester.ensureVisible(find.text(strings.title.resume));
    await tester.tap(find.text(strings.title.resume));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
  }

  testWidgets('Blanc keeps the floor during a refusal and a cancelled interview consumes no evidence', (tester) async {
    reduceMotion(tester);
    final s = Session(stories)
      ..phase = Phase.explore
      ..sideX = 120;
    s.seen.addAll(['blanc', 'ticket', 'phone', 'negatives', 'breaker']);
    await start(tester, s, size: const Size(390, 844));
    final Puzzle puzzle = s.story.discoveries['alibi']!.puzzle!;
    final ExchangeText copy = strings.inquiry.cases['alibi']!;
    final Set<String> before = {...s.seen};

    Future<void> tap(Finder found) async {
      await tester.ensureVisible(found);
      await tester.pumpAndSettle();
      await tester.tap(found);
      await tester.pumpAndSettle();
    }

    await tester.sendKeyEvent(LogicalKeyboardKey.keyE);
    await tester.pumpAndSettle();
    expect(find.text(copy.opening), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.check), findsOneWidget);
    await tap(find.text(puzzle.labels[1]));
    expect(find.text(copy.object), findsNothing);
    await tap(find.text(puzzle.labels[2]));
    await tap(find.text(copy.object));
    await tap(find.byKey(const ValueKey('detail-0')));
    await tap(find.text(strings.inquiry.show));
    expect(find.text(copy.refusal), findsOneWidget);
    expect(find.text(puzzle.positions.last), findsNothing);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text(copy.refusal), findsNothing);
    expect(s.seen, before);
    expect(s.phase, Phase.explore);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyE);
    await tester.pumpAndSettle();
    expect(find.text(copy.opening), findsOneWidget);
    expect(find.text(copy.object), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('A crossing stops and reverses before Rose appears, then waits for confirmation', (tester) async {
    final s = Session(stories)
      ..phase = Phase.explore
      ..room = 4
      ..sideX = 296;
    s.seen.addAll(['ticket', 'lieutenant', 'phone', 'foot', 'negatives', 'breaker']);
    await start(tester, s);
    await tester.sendKeyEvent(LogicalKeyboardKey.digit4);
    for (int i = 0; i < 15; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(s.seen, contains('threshold'));
    expect(find.text(s.story.discoveries['threshold']!.text), findsNothing);
    expect(find.byKey(const ValueKey('negative-in-hand')), findsOneWidget);
    final String saved = s.encode();
    final Finder tram = find.byKey(const ValueKey('passing-tram'));
    final double position = tester.getTopLeft(tram).dx;
    expect(find.byKey(const ValueKey('driver-in-profile')), findsOneWidget);
    expect(find.text(strings.staging.enterPhoto), findsNothing);
    await tester.pump(const Duration(milliseconds: 2200));
    expect(tester.getTopLeft(tram).dx, lessThan(position));
    await tester.pump(const Duration(seconds: 1));
    expect(find.byKey(const ValueKey('driver-looking-out')), findsOneWidget);
    expect(find.text(strings.staging.enterPhoto), findsNothing);
    await tester.pump(const Duration(seconds: 4));
    expect(find.byKey(const ValueKey('touch-print')), findsOneWidget);
    expect(find.text(strings.staging.enterPhoto), findsOneWidget);
    expect(s.encode(), saved);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    await tester.pump(const Duration(seconds: 3));
    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    await tester.pump(const Duration(seconds: 8));
    expect(find.text(strings.staging.rose), findsNothing);
    expect(find.text(strings.staging.joinRose), findsNothing);
    await tester.tap(find.byTooltip(strings.staging.retreat));
    await tester.pump();
    await tester.pump(const Duration(seconds: 9));
    expect(find.byKey(const ValueKey('driver-in-profile')), findsOneWidget);
    expect(find.byKey(const ValueKey('touch-print')), findsNothing);
    await tester.tap(find.text(strings.staging.advance));
    await tester.pump();
    await tester.pump(const Duration(seconds: 7));
    await tester.tap(find.text(strings.staging.enterPhoto));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 3500));
    expect(find.byKey(const ValueKey('passing-tram')), findsOneWidget);
    expect(find.byKey(const ValueKey('rose-arrives')), findsNothing);
    await tester.pump(const Duration(seconds: 2));
    expect(find.byKey(const ValueKey('rose-arrives')), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 2200));
    expect(find.byKey(const ValueKey('rose-portrait')), findsOneWidget);
    expect(find.text(strings.staging.rose), findsNothing);
    await tester.pump(const Duration(milliseconds: 1200));
    expect(find.text(strings.staging.rose), findsOneWidget);
    expect(find.text(strings.staging.joinRose), findsNothing);
    await tester.pump(const Duration(seconds: 2));
    expect(find.text(strings.staging.rose), findsOneWidget);
    expect(s.encode(), saved);
    await tester.tap(find.text(strings.staging.joinRose));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(s.place.gate, 'threshold');
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('The loose portrait fits the class photo and saves as the ordinary recipe', (tester) async {
    reduceMotion(tester);
    final s = Session(stories)
      ..phase = Phase.explore
      ..room = 4
      ..sideX = 150;
    s.seen.addAll(['clip', 'class', 'breaker', 'foot']);
    await start(tester, s, size: const Size(390, 844));
    await tester.sendKeyEvent(LogicalKeyboardKey.digit5);
    await tester.pumpAndSettle();
    expect(s.seen, contains('frames'));
    await tester.tap(find.text(strings.staging.turn));
    await tester.pumpAndSettle();
    expect(find.text('Freddy'), findsOneWidget);
    expect(find.text('Adrian'), findsNothing);
    await tester.tap(find.text(strings.staging.turn));
    await tester.pumpAndSettle();
    await tester.tap(find.text(strings.staging.fit));
    await tester.pumpAndSettle();
    expect(s.held, 'wholeClassPhoto');
    final Session restored = Session.decode(stories, s.encode());
    expect(restored.bag, contains('wholeClassPhoto'));
    expect(restored.bag, isNot(contains('cutOutFace')));
    expect(restored.bag, isNot(contains('holedClassPhoto')));
  });

  for (final chapter in [2, 4]) {
    testWidgets('The extra step in tale $chapter follows a stop without moving the player', (tester) async {
      final s = Session(stories)
        ..chapter = chapter
        ..phase = Phase.explore
        ..room = chapter == 2 ? 0 : 1
        ..sideX = 90;
      await start(tester, s);
      await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowRight);
      for (int i = 0; i < 17; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      final double? stopped = s.sideX;
      expect(stopped, greaterThan(145));
      await tester.pump(const Duration(milliseconds: 900));
      expect(find.byKey(const ValueKey('extra-step')), findsNothing);
      await tester.pump(Duration(milliseconds: chapter == 2 ? 910 : 1360));
      expect(find.byKey(const ValueKey('extra-step')), findsOneWidget);
      await tester.pump(const Duration(seconds: 1));
      expect(find.byKey(const ValueKey('extra-step')), findsNothing);
      expect(s.sideX, stopped);
      expect(s.seen, isEmpty);
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('A touch walk can change direction before choosing a voice', (tester) async {
    final s = Session(stories)
      ..chapter = 5
      ..room = 4
      ..phase = Phase.choice;
    await start(tester, s, size: const Size(360, 740));
    await tester.tapAt(const Offset(35, 250));
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
    expect(find.text(strings.endings.answer), findsOneWidget);
    await tester.tapAt(const Offset(315, 250));
    await tester.pump();
    await tester.pump(const Duration(seconds: 4));
    expect(s.phase, Phase.choice);
    expect(find.text(strings.endings.answer), findsNothing);
    await tester.tap(find.text(strings.endings.followHeadlights));
    await tester.pump();
    expect(s.phase, Phase.explore);
    expect(s.room, 5);
    await tester.pumpWidget(const SizedBox());
  });
  testWidgets('Overhearing the officers changes no evidence and Blanc can be stopped on his way back', (tester) async {
    final s = Session(stories)..phase = Phase.explore;
    await start(tester, s, size: const Size(1200, 540));
    await tester.pump(const Duration(seconds: 3));
    expect(find.text(strings.staging.question), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 2200));
    expect(find.text(strings.staging.denial), findsOneWidget);
    expect(s.seen, isEmpty);
    final Finder blanc = find.byKey(const ValueKey('side-witness-blanc'));
    final double x = tester.getCenter(blanc).dx;
    await tester.pump(const Duration(milliseconds: 2500));
    expect(tester.getCenter(blanc).dx, lessThan(x));
    await tester.tap(blanc);
    for (int i = 0; i < 20 && !s.seen.contains('blanc'); i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(s.seen, {'blanc'});
    expect(find.byType(Dialog), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('An usher waits, keeps her hit area and remains within earshot while guiding Billy', (tester) async {
    final s = Session(stories)
      ..phase = Phase.explore
      ..chapter = 1
      ..sideX = 150;
    await start(tester, s, size: const Size(1280, 480));
    final Finder usher = find.byKey(const ValueKey('side-witness-usher'));
    final double x = tester.getCenter(usher).dx;
    await tester.sendKeyEvent(LogicalKeyboardKey.keyE);
    await tester.pump();
    expect(s.seen, contains('voice'));
    await tester.pump(const Duration(seconds: 4));
    final double waiting = tester.getCenter(usher).dx;
    expect(waiting, greaterThan(x));
    await tester.pump(const Duration(seconds: 1));
    expect(tester.getCenter(usher).dx, waiting);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowRight);
    for (int i = 0; i < 11; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(tester.getCenter(usher).dx, greaterThan(waiting));
    await tester.tap(usher);
    final String aside = s.place.residents.singleWhere((r) => r.sprite == 'usher').aside;
    for (int i = 0; i < 16 && bubbleSaying(aside).evaluate().isEmpty; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(bubbleSaying(aside), findsOneWidget);
    expect(s.seen, {'voice'});
    await tester.pumpWidget(const SizedBox());
  });

  for (int chapter = 0; chapter < 5; chapter++) {
    testWidgets('Live entrance $chapter keeps the first move available and never replays on resume', (tester) async {
      final Story story = stories[chapter];
      final Discovery finish = story.transition;
      final s = Session(stories)
        ..phase = Phase.explore
        ..chapter = chapter
        ..room = story.finale;
      s.seen.addAll(story.discoveries.keys.where((id) => id != finish.id));
      final StageRoom room = stages[story.id]!.rooms[s.room];
      s.sideX = (room.residents[s.place.residents.where((r) => r.speaksFor(finish.id)).firstOrNull?.sprite]?.x ?? room.spots[finish.id]!.x) - 16;
      await start(tester, s, size: chapter.isEven ? const Size(390, 844) : const Size(844, 390));
      s.cell = s.place.world.targets[finish.id]!;
      if (finish.tools.isNotEmpty) {
        s.held = finish.tools.first;
      }
      expect(s.discover(finish, solved: true), isTrue);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 640));
      final Finder cut = find.byKey(const ValueKey('duel-entrance'));
      expect(cut, findsOneWidget);
      final String resume = s.encode();
      expect(s.encounter.turn, 0);
      await tester.tap(find.text(s.encounter.controls.first).last);
      await tester.pump();
      expect(cut, findsNothing);
      expect(s.encode(), isNot(resume));
      await tester.pumpWidget(const SizedBox());
      final Session restored = Session.decode(stories, resume);
      await start(tester, restored);
      expect(restored.phase, Phase.encounter);
      expect(cut, findsNothing);
      expect(restored.encounter.turn, 0);
      await tester.pumpWidget(const SizedBox());
    });
  }
  testWidgets('The curtain falls on the last gesture before the closing scene takes over', (tester) async {
    final s = Session(stories)
      ..chapter = 1
      ..phase = Phase.encounter;
    await start(tester, s);
    for (final List<int> phrase in Confrontation.phrases) {
      for (final int step in phrase) {
        s.playEncounter(2 - step);
      }
    }
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(s.encounter.won, isTrue);
    expect(s.phase, Phase.encounter);
    expect(find.text(strings.encounter.finish), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 1600));
    await tester.pump();
    expect(s.phase, Phase.closing);
    await tester.pump(const Duration(seconds: 2));
    expect(find.text(s.story.ending.split('\n').first), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  for (final String code in ['fr', 'en']) {
    testWidgets('Camp arrows name the adjacent seat and circle the fire in both directions ($code)', (tester) async {
      final AppLocale original = LocaleSettings.currentLocale;
      addTearDown(() => LocaleSettings.setLocaleSync(original));
      LocaleSettings.setLocaleSync(code == 'fr' ? AppLocale.fr : AppLocale.en);
      final List<Story> tales = (await tester.runAsync(loadStories))!;
      reduceMotion(tester);
      final s = Session(tales);
      await start(tester, s, size: code == 'fr' ? const Size(375, 812) : const Size(844, 390));
      final String player = strings.camp.names.last;
      final seats = ['Freddy', 'Jason', 'Adrian', player, 'Michael', 'Billy', 'Freddy'];
      for (final (icon, route) in [(Icons.chevron_right, seats.skip(1)), (Icons.chevron_left, seats.reversed.skip(1))]) {
        for (final String name in route) {
          final String label = name == player ? strings.camp.yourSeat : strings.camp.join(who: name);
          await tester.tap(find.descendant(of: find.byTooltip(label), matching: find.byIcon(icon)));
          await tester.pumpAndSettle();
          expect(find.text(name), findsOneWidget);
        }
      }
      expect(s.phase, Phase.opening);
    });

    testWidgets('The player interrupts Adrian and the answer returns to him at the fire ($code)', (tester) async {
      final AppLocale original = LocaleSettings.currentLocale;
      addTearDown(() => LocaleSettings.setLocaleSync(original));
      LocaleSettings.setLocaleSync(code == 'fr' ? AppLocale.fr : AppLocale.en);
      final List<Story> tales = (await tester.runAsync(loadStories))!;
      reduceMotion(tester);
      final s = Session(tales)..chapter = 3;
      s.clues.add('forest.seedling');
      await start(tester, s, size: code == 'fr' ? const Size(375, 812) : const Size(844, 390));
      await tester.tap(find.byTooltip(strings.camp.yourSeat));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip(strings.camp.join(who: 'Adrian')));
      await tester.pumpAndSettle();
      final Finder question = find.byKey(const ValueKey('ask-forest.seedling'));
      await tester.ensureVisible(question);
      await tester.pumpAndSettle();
      await tester.tap(question);
      await tester.pumpAndSettle();
      expect(find.text(strings.camp.talks['forest_seedling']!.reply), findsOneWidget);
      expect(find.text('ADRIAN'), findsOneWidget);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyE);
      await tester.pumpAndSettle();
      expect(find.text(strings.camp.responses['what']!), findsOneWidget);
      expect(find.text(strings.staging.hero.toUpperCase()), findsOneWidget);
      await tester.tap(find.text(strings.common.proceed));
      await tester.pumpAndSettle();
      expect(find.text(strings.camp.responses['thread']!), findsOneWidget);
      expect(find.text('ADRIAN'), findsOneWidget);
      expect(s.asked, {'forest.seedling'});
      expect(s.phase, Phase.opening);
    });

    testWidgets('Replaying the four knocks leaves the witness and checkpoint alone ($code)', (tester) async {
      final AppLocale original = LocaleSettings.currentLocale;
      addTearDown(() => LocaleSettings.setLocaleSync(original));
      LocaleSettings.setLocaleSync(code == 'fr' ? AppLocale.fr : AppLocale.en);
      final List<Story> tales = (await tester.runAsync(loadStories))!;
      reduceMotion(tester);
      final s = Session(tales)
        ..chapter = 4
        ..phase = Phase.fireside
        ..room = 6;
      await start(tester, s, size: code == 'fr' ? const Size(844, 390) : const Size(390, 844));
      final Finder replay = find.byTooltip(strings.broadcast.listen);
      await tester.tap(replay);
      await tester.pumpAndSettle();
      expect(s.radioWitness, isNull);
      expect(find.text('ADRIAN'), findsOneWidget);
      await tester.tap(find.text(strings.broadcast.askFreddy));
      await tester.pumpAndSettle();
      await tester.tap(find.text(strings.vigil.playFor));
      await tester.pumpAndSettle();
      expect(find.text(strings.vigil.wrongTape.first), findsOneWidget);
      expect(s.radioWitness, isNull);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.pumpAndSettle();
      await tester.tap(find.text(strings.vigil.playFor));
      await tester.pumpAndSettle();
      final String save = s.encode();
      await tester.tap(replay);
      await tester.pumpAndSettle();
      expect(find.text('FREDDY'), findsOneWidget);
      expect(find.text(strings.broadcast.freddy), findsOneWidget);
      expect(s.radioWitness, RadioWitness.freddy);
      expect(s.encode(), save);
    });

    testWidgets('The reply earned with every clue fits above the road controls ($code)', (tester) async {
      final AppLocale original = LocaleSettings.currentLocale;
      addTearDown(() => LocaleSettings.setLocaleSync(original));
      LocaleSettings.setLocaleSync(code == 'fr' ? AppLocale.fr : AppLocale.en);
      final List<Story> tales = (await tester.runAsync(loadStories))!;
      reduceMotion(tester);
      final s = Session(tales)
        ..chapter = 5
        ..phase = Phase.choice;
      for (final tale in tales) {
        s.clues.addAll(tale.clues.map(tale.clueKey));
      }
      await start(tester, s, size: const Size(375, 812));
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      for (final Size size in const [Size(375, 812), Size(844, 390)]) {
        tester.view.physicalSize = size;
        await tester.pumpAndSettle();
        expect(find.text(strings.endings.answerAdrian).hitTestable(), findsOneWidget);
        expect(find.text(strings.endings.silence).hitTestable(), findsOneWidget, reason: 'last line at $size');
        expect(find.text(strings.endings.followHeadlights).hitTestable(), findsOneWidget);
        expect(s.phase, Phase.choice);
      }
    });

    testWidgets('Notebook props and folded pages can be handled without rewriting evidence ($code)', (tester) async {
      final AppLocale original = LocaleSettings.currentLocale;
      addTearDown(() => LocaleSettings.setLocaleSync(original));
      LocaleSettings.setLocaleSync(code == 'fr' ? AppLocale.fr : AppLocale.en);
      final List<Story> tales = (await tester.runAsync(loadStories))!;
      reduceMotion(tester);
      for (final (chapter, id, label, expected) in [
        (1, 'steps', strings.staging.nextStep, strings.staging.mirrorNote),
        (2, 'tally', strings.staging.compare, strings.staging.separate),
        (3, 'photo', strings.staging.turn, strings.staging.inscription),
        (4, 'voices', strings.staging.playTape, strings.staging.invite),
        (4, 'envelope', strings.staging.unfold, strings.staging.unfinished),
        for (final entry in strings.inquiry.papers.entries) (tales.indexWhere((story) => story.id == entry.key.split('_').first), entry.key.split('_').last, strings.inquiry.unfold, entry.value.last),
      ]) {
        final s = Session(tales)
          ..chapter = chapter
          ..phase = Phase.explore;
        s.seen.add(id);
        await start(tester, s, size: code == 'fr' ? const Size(375, 812) : const Size(844, 390));
        final String saved = s.encode();
        await tester.sendKeyEvent(LogicalKeyboardKey.keyJ);
        await tester.pumpAndSettle();
        final Finder tile = find.text(s.story.discoveries[id]!.name);
        await tester.ensureVisible(tile);
        await tester.pumpAndSettle();
        await tester.tap(tile);
        await tester.pumpAndSettle();
        final Finder control = find.text(label);
        await tester.ensureVisible(control);
        await tester.pumpAndSettle();
        await tester.tap(control);
        await tester.pumpAndSettle();
        expect(find.text(expected), findsOneWidget, reason: id);
        expect(find.text(s.story.discoveries[id]!.text), findsOneWidget);
        expect(s.encode(), saved);
        await tester.pumpWidget(const SizedBox());
      }
    });
  }

  testWidgets('Billy and Adrian take turns after the curtain falls and replay starts in silence', (tester) async {
    final s = Session(stories)
      ..chapter = 1
      ..phase = Phase.closing;
    await start(tester, s, size: const Size(390, 844));
    final List<String> beats = s.story.ending.split('\n').where((line) => line.isNotEmpty).toList();
    expect(find.text(beats.first), findsNothing);
    for (final (i, elapsed) in const [1800, 5500, 4300, 4400].indexed) {
      await tester.pump(Duration(milliseconds: elapsed));
      expect(find.text(beats[i]), findsOneWidget);
      expect(find.text(i == 2 ? 'ADRIAN' : 'BILLY'), findsOneWidget);
      if (i > 0) {
        expect(find.text(beats[i - 1]), findsNothing);
      }
    }
    await tester.tap(find.byTooltip(strings.explore.replayScene));
    await tester.pump();
    expect(find.text(beats.last), findsNothing);
    expect(s.phase, Phase.closing);
    await tester.pumpWidget(const SizedBox());
  });
}
