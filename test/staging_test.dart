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
    final String saved = s.encode();
    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    await tester.pump(const Duration(seconds: 3));
    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    await tester.pump(const Duration(seconds: 8));
    expect(find.text(strings.staging.rose), findsNothing);
    expect(find.text(strings.staging.cross), findsNothing);
    await tester.tap(find.byTooltip(strings.staging.retreat));
    await tester.pump();
    await tester.pump(const Duration(seconds: 4));
    await tester.tap(find.text(strings.staging.advance));
    await tester.pump();
    await tester.pump(const Duration(seconds: 7));
    expect(find.text(strings.staging.rose), findsOneWidget);
    expect(s.encode(), saved);
    await tester.tap(find.text(strings.staging.cross));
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
      await tester.pump(Duration(milliseconds: chapter == 2 ? 940 : 1380));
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
}
