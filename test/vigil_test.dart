import 'package:five_little_killer_stories/adventure/session.dart';
import 'package:five_little_killer_stories/adventure/stage.dart';
import 'package:five_little_killer_stories/adventure/story.dart';
import 'package:five_little_killer_stories/adventure/vigil.dart';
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
  Future<void> start(WidgetTester tester, Session s, {Size size = const Size(980, 540)}) async {
    useWindow(tester, size);
    s
      ..chase = false
      ..sound = false
      ..unlocked = s.chapter
      ..started = true
      ..cell = s.place.world.spawn;
    await tester.pumpWidget(GameApp(session: s, stages: stages, hasSave: true));
    await tester.ensureVisible(find.text(strings.title.resume));
    await tester.tap(find.text(strings.title.resume));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
  }

  test('Only conversations from the current or an earlier vigil can affect the circle', () {
    final s = Session(stories)
      ..chapter = 4
      ..unlocked = 4;
    s.asked.addAll(['noir.photo', 'stage.stairs', 'forest.boat', 'circus.emile']);
    final Session restored = Session.decode(stories, s.encode());
    final FireCircle circle = FireCircle(4, restored.asked);
    expect([for (int i = 0; i < 5; i++) circle.changed(i)], everyElement(isTrue));
    expect(FireCircle(1, restored.asked).isolated, isFalse);
    expect(FireCircle(0, restored.asked).wary, isFalse);
    expect(FireCircle(4, {}).empty, isFalse);
    expect(FireCircle(2, {'stage.applause'}).shaken, isTrue);
    expect(FireCircle(3, {'forest.mother'}).remembers, isTrue);
  });

  for (final AppLocale language in AppLocale.values) {
    testWidgets('A rejected deduction costs nothing. Drag, tap and keyboard agree in ${language.name}', (tester) async {
      final AppLocale original = LocaleSettings.currentLocale;
      addTearDown(() => LocaleSettings.setLocaleSync(original));
      LocaleSettings.setLocaleSync(language);
      final List<Story> tales = (await tester.runAsync(loadStories))!;
      reduceMotion(tester);
      for (final int chapter in [0, 1, 3]) {
        final FireProof proof = FireProof.atReturn(chapter)!;
        final s = Session(tales)
          ..chapter = chapter
          ..phase = Phase.closing
          ..next();
        await start(tester, s, size: const Size(390, 844));
        await tester.pumpAndSettle();
        final String save = s.encode();
        final Finder item = find.byKey(ValueKey('inspect-${proof.name}'));
        final Finder button = find.text(strings.inquiry.returns[chapter][1]);
        expect(item.hitTestable(), findsOneWidget);
        await tester.tap(button);
        await tester.pumpAndSettle();
        expect(s.encode(), save);
        expect(Session.decode(tales, save).returnStep, 1);
        expect(
          find.text(switch (chapter) {
            0 => strings.vigil.wrongFace[0],
            1 => strings.vigil.wrongStair[0],
            _ => strings.vigil.wrongGift[0],
          }),
          findsOneWidget,
        );
        tester.view.physicalSize = const Size(640, 360);
        await tester.pumpAndSettle();
        final Rect bounds = tester.getRect(item);
        if (chapter == 0) {
          await tester.dragFrom(bounds.centerLeft + const Offset(5, 0), Offset(bounds.width * .86, 0));
        } else if (chapter == 1) {
          await tester.tapAt(bounds.centerLeft + Offset(bounds.width * 228 / 360, 0));
        } else {
          await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
        }
        await tester.pumpAndSettle();
        expect(s.encode(), save);
        await tester.tap(button);
        await tester.pumpAndSettle();
        expect(s.returnStep, 2, reason: proof.name);
        await tester.pumpWidget(const SizedBox.shrink());
      }
    });
  }

  testWidgets('Rewind the developed negatives without advancing a discovery', (tester) async {
    reduceMotion(tester);
    final s = Session(stories)..phase = Phase.explore;
    s.seen.add('negatives');
    await start(tester, s, size: const Size(390, 844));
    final String save = s.encode();
    await tester.sendKeyEvent(LogicalKeyboardKey.keyJ);
    await tester.pumpAndSettle();
    Future<void> tap(Finder found) async {
      await tester.ensureVisible(found);
      await tester.pumpAndSettle();
      await tester.tap(found);
      await tester.pumpAndSettle();
    }

    await tap(find.text(s.story.discoveries['negatives']!.name));
    await tap(find.text(strings.vigil.closeUp));
    expect(find.text(strings.vigil.moment.first), findsOneWidget);
    await tap(find.byTooltip(strings.vigil.ahead));
    expect(find.text(strings.vigil.moment[1]), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pumpAndSettle();
    expect(find.text(strings.vigil.moment.first), findsOneWidget);
    await tap(find.byTooltip(strings.common.close).last);
    expect(s.encode(), save);
  });

  testWidgets('The delayed walk ends in the glass after the player stops', (tester) async {
    final s = Session(stories)
      ..chapter = 5
      ..room = 3
      ..phase = Phase.explore
      ..sideX = 51;
    s.seen.add('cross');
    await start(tester, s);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowRight);
    for (int i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 75));
    }
    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump(const Duration(milliseconds: 120));
    final double? stopped = s.sideX;
    final Finder shadow = find.byKey(const ValueKey('borrowed-walk'));
    expect(find.byKey(const ValueKey('walking-reflection')), findsOneWidget);
    final double before = tester.getCenter(shadow).dx;
    await tester.pump(const Duration(milliseconds: 300));
    expect(tester.getCenter(shadow).dx, greaterThan(before));
    await tester.pump(const Duration(seconds: 1));
    expect(shadow, findsNothing);
    expect(s.sideX, stopped);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  for (final Phase phase in [Phase.trapped, Phase.survived]) {
    testWidgets('The film plays, ends, replays and skips without changing ${phase.name}', (tester) async {
      final s = Session(stories)
        ..chapter = 5
        ..phase = phase;
      s.memories.addAll(['noir', 'circus']);
      await start(tester, s, size: const Size(390, 844));
      final String save = s.encode();
      await tester.pump(const Duration(milliseconds: 7100));
      if (phase == Phase.trapped) {
        expect(find.byKey(const ValueKey('borrowed-voice')), findsOneWidget);
        expect(find.text(strings.endings.last), findsOneWidget);
      } else {
        expect(find.byKey(const ValueKey('glass-noir')), findsOneWidget);
        expect(find.byKey(const ValueKey('glass-circus')), findsOneWidget);
        expect(find.byKey(const ValueKey('glass-stage')), findsNothing);
      }
      await tester.pump(const Duration(seconds: 12));
      await tester.pump();
      await tester.tap(find.byTooltip(strings.vigil.again));
      await tester.pump();
      expect(find.text(strings.vigil.skip), findsOneWidget);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyE);
      await tester.pump();
      expect(find.byTooltip(strings.vigil.again), findsOneWidget);
      expect(s.encode(), save);
    });
  }
  test('All five motifs and the distant clap and transition ship with the game', () async {
    for (final sound in ['shutter', 'board', 'bell', 'spin', 'knocks', 'far-clap', 'embers-radio']) {
      final ByteData bytes = await rootBundle.load('assets/audio/$sound.wav');
      expect(bytes.lengthInBytes, greaterThan(10000), reason: sound);
      expect(String.fromCharCodes(bytes.buffer.asUint8List(bytes.offsetInBytes, 4)), 'RIFF');
    }
  });

  testWidgets('A remembered passenger moves Adrian, who still answers from his new seat', (tester) async {
    reduceMotion(tester);
    final s = Session(stories)..chapter = 3;
    s.asked.add('forest.boat');
    await start(tester, s, size: const Size(375, 812));
    await tester.tap(find.byTooltip(strings.camp.yourSeat));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(strings.camp.join(who: 'Adrian')));
    await tester.pumpAndSettle();
    expect(find.text(strings.vigil.watch[4]), findsOneWidget);
    expect(s.phase, Phase.opening);
  });

  testWidgets('Lingering on the road reveals a joke without delaying the walk', (tester) async {
    useWindow(tester, const Size(390, 844));
    final s = Session(stories);
    await tester.pumpWidget(GameApp(stages: stages, session: s));
    await tester.tap(find.text(strings.title.start));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 4700));
    expect(find.text(strings.vigil.warm.first), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    expect(find.text(strings.vigil.warm.last), findsOneWidget);
    await tester.tap(find.text(strings.prologue.skip));
    await tester.pump();
    expect(find.text(strings.camp.listen(who: 'Freddy')), findsOneWidget);
  });

  for (final (chapter, room, x, key) in [
    (1, 2, 248.0, 'flying-flat'),
    (2, 2, 142.0, 'across-the-ford'),
    (3, 2, 90.0, 'bow-0'),
    (4, 4, 125.0, 'clearing-on-air'),
    (5, 0, 180.0, 'memory-shutter'),
    (5, 1, 145.0, 'memory-board'),
    (5, 2, 161.0, 'memory-bell'),
    (5, 3, 111.0, 'memory-spin'),
    (5, 4, 129.0, 'memory-knocks'),
  ]) {
    testWidgets('The staging of $key leaves the set and the save usable', (tester) async {
      final s = Session(stories)
        ..chapter = chapter
        ..room = room
        ..phase = Phase.explore
        ..sideX = x;
      if (s.place.gate.isNotEmpty) {
        s.seen.add(s.place.gate);
      }
      await start(tester, s, size: const Size(390, 844));
      final String save = s.encode();
      expect(find.byKey(ValueKey(key)), findsOneWidget);
      await tester.pump(const Duration(seconds: 3));
      expect(s.encode(), save);
      tester.view.physicalSize = const Size(844, 390);
      await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowRight);
      for (int i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowRight);
      expect(s.sideX, greaterThan(x));
      expect(s.phase, Phase.explore);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }
}
