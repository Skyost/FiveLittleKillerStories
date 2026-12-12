import 'package:five_little_killer_stories/adventure/session.dart';
import 'package:five_little_killer_stories/adventure/stage.dart';
import 'package:five_little_killer_stories/adventure/story.dart';
import 'package:five_little_killer_stories/i18n/strings.g.dart';
import 'package:five_little_killer_stories/ui/game_app.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'campaign_driver.dart';
import 'support.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late List<Story> stories;
  late Map<String, Stage> stages;
  setUpAll(() async {
    stories = await loadStories();
    stages = await loadStages();
  });
  testWidgets('A new game can be cancelled or replace the checkpoint while keeping preferences', (tester) async {
    reduceMotion(tester);
    useWindow(tester, const Size(320, 568));
    final s = Session(stories)
      ..started = true
      ..chapter = 1
      ..room = 1
      ..unlocked = 5
      ..won = true
      ..phase = Phase.encounter
      ..settings(audio: false, hotspots: false, pursuit: false);
    s.memories.add('noir');
    s.playEncounter(2);
    final String before = s.encode();
    String? saved;
    await tester.pumpWidget(
      GameApp(
        stages: stages,
        session: s,
        hasSave: true,
        save: (session) async {
          saved = session.encode();
        },
      ),
    );
    Future<void> tap(String caption) async {
      final Finder button = find.text(caption);
      await tester.ensureVisible(button);
      await tester.tap(button);
      await tester.pumpAndSettle();
    }

    expect(find.text('Return to the fire'), findsOneWidget);
    await tap('New game');
    await tap('Cancel');
    expect(s.encode(), before);
    expect(saved, isNull);

    tester.view.physicalSize = const Size(1280, 720);
    await tester.pumpAndSettle();
    await tap('New game');
    await tap('Start over');
    await tap('Skip the prologue');
    final fresh = Session(stories)
      ..started = true
      ..settings(audio: false, hotspots: false, pursuit: false);
    expect(saved, fresh.encode());
    expect(Session.decode(stories, saved!).encode(), fresh.encode());
    expect(find.text('Listen to Freddy'), findsOneWidget);
  });
  testWidgets('A short window shows the combine button and brings the result back into view', (tester) async {
    reduceMotion(tester);
    useWindow(tester, const Size(480, 320));
    final Session s = Session.decode(
      stories,
      '{"version":1,"chapter":1,"unlocked":1,"room":1,"phase":"explore","seen":["stub","moon","chalk","reed","coat","bill","mirror"],'
      '"crafted":[],"memories":[],"held":"","chase":false}',
    );
    await tester.pumpWidget(GameApp(stages: stages, session: s, hasSave: true));
    await tester.ensureVisible(find.text('Return to the fire'));
    await tester.tap(find.text('Return to the fire'));
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.keyI);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Combine').hitTestable());
    await tester.pumpAndSettle();
    for (final item in ['Poster magnet', 'Boot lace']) {
      final Finder ingredient = find.text(item);
      await tester.ensureVisible(ingredient);
      await tester.tap(ingredient);
      await tester.pumpAndSettle();
    }
    expect(s.held, 'magnetOnLace');
    final Recipe magnet = s.story.recipes.singleWhere((r) => r.result == s.held);
    expect(find.text(magnet.text).hitTestable(), findsOneWidget);
    expect(find.text('Combine').hitTestable(), findsOneWidget);
  });
  testWidgets('The settings switch the whole game to French and back, and remember the choice', (tester) async {
    reduceMotion(tester);
    useWindow(tester, const Size(1200, 800));
    addTearDown(() => LocaleSettings.setLocaleSync(AppLocale.en));
    final s = Session(List.of(stories))..settings(pursuit: false);
    final List<AppLocale?> remembered = [];
    await tester.pumpWidget(GameApp(stages: stages, session: s, saveLanguage: (choice) async => remembered.add(choice)));
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('language-fr')));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
    await tester.pumpAndSettle();
    expect(remembered, [AppLocale.fr]);
    expect(find.text('Réglages'), findsOneWidget);
    expect(find.text('Langue'.toUpperCase()), findsOneWidget);
    expect(s.story.title, 'Screams from the Past');
    expect(s.story.time, 'Fin d’après-midi');
    await tester.tap(find.byTooltip('Fermer'));
    await tester.pumpAndSettle();
    expect(find.text('Nouvelle partie'), findsOneWidget);
    await tester.tap(find.byTooltip('Réglages'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('language-en')));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
    await tester.pumpAndSettle();
    expect(remembered, [AppLocale.fr, AppLocale.en]);
    expect(s.story.time, 'Late afternoon');
    expect(find.text('Settings'), findsOneWidget);
  });
  testWidgets('Every camper moves independently while seated and waits for the visitor before speaking', (tester) async {
    useWindow(tester, const Size(1200, 800));
    final s = Session(stories);
    await tester.pumpWidget(GameApp(stages: stages, session: s));
    await tester.tap(find.text('New game'));
    await tester.pump();
    await tester.tap(find.text('Skip the prologue'));
    await tester.pump();
    final List<Set<int>> poses = List.generate(6, (_) => <int>{});
    for (int tick = 0; tick < 36; tick++) {
      await tester.pump(const Duration(milliseconds: 125));
      for (int person = 0; person < 6; person++) {
        final Finder seat = find.byKey(ValueKey('seat-$person'));
        final Finder atlas = find.descendant(of: seat, matching: find.byType(Image));
        final Rect actor = tester.getRect(seat);
        final Rect texture = tester.getRect(atlas);
        poses[person].add(((actor.left - texture.left) / actor.width).round());
      }
    }
    for (final frames in poses) {
      expect(frames.length, greaterThan(2));
    }
    final Finder firewood = find.byWidgetPredicate((w) => w is Image && w.image is AssetImage && (w.image as AssetImage).assetName.endsWith('/firewood.png'));
    expect(firewood, findsNothing);
    await tester.pump(const Duration(milliseconds: 2750));
    expect(find.descendant(of: find.byKey(const ValueKey('seat-2')), matching: firewood), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    expect(firewood, findsNothing);
    await tester.tap(find.byTooltip('Next person'));
    await tester.pump();
    expect(find.text('Listen to Freddy'), findsNothing);
    for (int tick = 0; tick < 50 && find.text('Join Freddy').evaluate().isEmpty; tick++) {
      await tester.pump(const Duration(milliseconds: 125));
    }
    expect(find.text('Billy'), findsOneWidget);
    final Finder greeting = find.text(strings.camp.asides[0][1]);
    expect(greeting, findsOneWidget);
    final Finder billy = find.byKey(const ValueKey('seat-1'));
    final double start = tester.getCenter(billy).dx;
    await tester.pump(const Duration(milliseconds: 125));
    await tester.pump(const Duration(milliseconds: 1250));
    expect(tester.getCenter(billy).dx, lessThan(start - 10), reason: 'Billy slides along the log');
    await tester.tap(greeting);
    await tester.pump();
    expect(find.text(strings.camp.responses['room']!), findsOneWidget);
    expect(greeting, findsNothing);
    expect(find.byKey(const ValueKey('walking-camper')), findsOneWidget);
    expect(find.byKey(const ValueKey('seat-5')), findsNothing);
    await tester.tap(find.text('Join Freddy'));
    for (int tick = 0; tick < 50 && find.text('Listen to Freddy').evaluate().isEmpty; tick++) {
      await tester.pump(const Duration(milliseconds: 125));
    }
    expect(find.text('Listen to Freddy'), findsOneWidget);
  });
  testWidgets('The road pauses on release, fills the sixth seat on arrival and replays the handoff without advancing', (tester) async {
    useWindow(tester, const Size(844, 390));
    final s = Session(stories);
    await tester.pumpWidget(GameApp(stages: stages, session: s));
    expect(find.byKey(const ValueKey('seat-5')), findsNothing);
    await tester.tap(find.text(strings.title.start));
    await tester.pump();
    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 620));
    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump(const Duration(seconds: 3));
    expect(s.started, isFalse);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump(const Duration(seconds: 1));
    expect(s.started, isTrue);
    expect(find.byKey(const ValueKey('seat-5')), findsOneWidget);
    await tester.tap(find.text('Listen to Freddy'));
    await tester.pump();
    final String before = s.encode();
    final Finder hat = find.byWidgetPredicate((w) => w is Image && w.image == const AssetImage('assets/camp/handoff.png'));
    expect(hat, findsOneWidget);
    await tester.pump(const Duration(seconds: 7));
    expect(hat, findsNothing);
    await tester.tap(find.byTooltip(strings.explore.replayScene));
    await tester.pump();
    expect(hat, findsOneWidget);
    expect(s.encode(), before);
    await tester.tap(find.text(strings.camp.enterStory['noir']!));
    await tester.pump();
    expect(s.phase, Phase.explore);
  });

  testWidgets('A new player sees the alley action without scrolling on a short phone, and the archive keeps future chapters hidden', (tester) async {
    reduceMotion(tester);
    useWindow(tester, const Size(844, 390));
    final s = Session(stories);
    await tester.pumpWidget(GameApp(stages: stages, session: s));
    expect(find.text(strings.common.stories), findsNothing);
    await tester.tap(find.text('New game'));
    await tester.pumpAndSettle();
    expect(find.text(strings.prologue.bus), findsOneWidget);
    await tester.tapAt(const Offset(422, 195));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Listen to Freddy'));
    await tester.pumpAndSettle();
    expect(find.text(strings.camp.enterStory['noir']!).hitTestable(), findsOneWidget);
    await tester.tap(find.text(strings.camp.enterStory['noir']!));
    await tester.pumpAndSettle();
    expect(s.phase, Phase.explore);
    expect(find.text(s.objective).hitTestable(), findsOneWidget);
    expect(find.textContaining('in the gutter'), findsWidgets);
    expect(find.textContaining('0/12'), findsNothing);

    await tester.pumpWidget(const SizedBox());
    final afterFreddy = Session(stories)..unlocked = 1;
    await tester.pumpWidget(GameApp(stages: stages, session: afterFreddy, hasSave: true));
    await tester.tap(find.text(strings.common.stories));
    await tester.pumpAndSettle();
    expect(find.text(stories.first.title), findsOneWidget);
    for (final Story story in stories.skip(1)) {
      expect(find.text(story.title), findsNothing);
    }
  });

  testWidgets('In portrait, the prologue can be left for the title or skipped to the fire', (tester) async {
    reduceMotion(tester);
    useWindow(tester, const Size(390, 844));
    final s = Session(stories);
    await tester.pumpWidget(GameApp(stages: stages, session: s));
    await tester.tap(find.text('New game'));
    await tester.pumpAndSettle();
    expect(find.text(strings.prologue.bus), findsOneWidget);
    await tester.tap(find.byTooltip(strings.common.titleScreen));
    await tester.pumpAndSettle();
    expect(find.text('Return to the fire'), findsNothing, reason: 'nothing was started yet');
    await tester.tap(find.text('New game'));
    await tester.pumpAndSettle();
    expect(find.text(strings.prologue.bus), findsOneWidget, reason: 'the prologue starts over');
    await tester.tap(find.text(strings.prologue.skip).hitTestable());
    await tester.pumpAndSettle();
    expect(find.text('Listen to Freddy'), findsOneWidget);
    expect(s.started, isTrue);
  });

  testWidgets('Tab identifies a friend at the fire and Enter talks to that friend', (tester) async {
    reduceMotion(tester);
    useWindow(tester, const Size(1200, 800));
    await tester.pumpWidget(GameApp(stages: stages, session: Session(stories), hasSave: true));
    await tester.tap(find.text('Return to the fire'));
    await tester.pumpAndSettle();
    final String caption = strings.camp.speak(who: 'Billy');
    for (int step = 0; step < 25 && find.text(caption).evaluate().isEmpty; step++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pumpAndSettle();
    }
    expect(find.text(caption), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.text('Billy'), findsOneWidget);
    expect(find.text('Join Freddy'), findsOneWidget);
  });

  testWidgets('At the camp, Enter listens to the storyteller like the E key does', (tester) async {
    reduceMotion(tester);
    await tester.pumpWidget(GameApp(stages: stages, session: Session(stories), hasSave: false));
    await tester.tap(find.text('New game'));
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.text('Listen to Freddy'), findsOneWidget);
    // Enter first reads Freddy's long aside to its last bubble.
    for (int i = 0; i < 5 && find.text('Search the alley').evaluate().isEmpty; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
    }
    expect(find.text('Search the alley'), findsOneWidget);
  });
  testWidgets('After Freddy’s tale, a clue opens a question at the fire and its answer joins the notes', (tester) async {
    reduceMotion(tester);
    final s = Session(stories)
      ..started = true
      ..unlocked = 1
      ..replay(1);
    s.clues.add('noir.umbrella');
    await tester.pumpWidget(GameApp(stages: stages, session: s, hasSave: true));
    await tester.tap(find.text('Return to the fire'));
    await tester.pumpAndSettle();
    for (int i = 0; i < 2; i++) {
      await tester.tap(find.byTooltip('Next person'));
      await tester.pumpAndSettle();
    }
    expect(find.text('Michael'), findsOneWidget);
    final CampTalk umbrella = s.talks(3).last;
    await tester.ensureVisible(find.text(umbrella.ask));
    await tester.pumpAndSettle();
    await tester.tap(find.text(umbrella.ask));
    await tester.pumpAndSettle();
    // A long answer is split between sentences into bubbles that add up.
    Finder part() => find.byWidgetPredicate((widget) => widget is Text && (widget.data?.length ?? 0) > 15 && umbrella.reply.contains(widget.data!));
    final List<String> pages = [];
    for (int i = 0; i < 5; i++) {
      pages.add(tester.widget<Text>(part()).data!);
      if (find.text('Continue').evaluate().isEmpty) {
        break;
      }
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();
    }
    expect(pages.join(' '), umbrella.reply);
    expect(find.text('Noted in the notebook.'), findsOneWidget);
    expect(s.asked, contains('noir.umbrella'));
    await tester.tap(find.byTooltip('Next person'));
    await tester.pumpAndSettle();
    expect(part(), findsNothing, reason: 'another friend has their own aside');
  });
  testWidgets('Freddy can revisit the map and phone independently and correct a wrong call', (tester) async {
    reduceMotion(tester);
    final s = Session(stories)
      ..begin()
      ..travel(1)
      ..settings(pursuit: false);
    s.seen.addAll(['ticket', 'lieutenant']);
    await tester.pumpWidget(GameApp(stages: stages, session: s, hasSave: true));
    await tester.tap(find.text('Return to the fire'));
    await tester.pumpAndSettle();
    Future<void> approach(LogicalKeyboardKey key) async {
      await tester.sendKeyEvent(key);
      for (int i = 0; i < 45 && find.byType(Dialog).evaluate().isEmpty; i++) {
        await tester.pump(const Duration(milliseconds: 125));
      }
      await tester.pumpAndSettle();
    }

    await approach(LogicalKeyboardKey.digit1);
    expect(s.seen, contains('map'));
    final int map = s.cell;
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await approach(LogicalKeyboardKey.keyE);
    for (final String stop in strings.explore.stops) {
      expect(find.text(stop), findsOneWidget);
    }
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await approach(LogicalKeyboardKey.digit2);
    expect(s.cell, isNot(map));
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    await approach(LogicalKeyboardKey.keyE);
    final Puzzle phone = s.story.discoveries['phone']!.puzzle!;
    for (final int wrong in [0, 2, 3]) {
      await tester.ensureVisible(find.text(phone.labels[wrong]).last);
      await tester.tap(find.text(phone.labels[wrong]).last);
      await tester.pumpAndSettle();
      expect(find.text(phone.replies[wrong]), findsOneWidget);
      expect(s.seen, isNot(contains('phone')));
    }
    await tester.tap(find.text('Market hall'));
    await tester.pumpAndSettle();
    expect(s.seen, contains('phone'));
  });
  testWidgets('A gesture inside a Mask phrase survives the title screen and a cold launch', (tester) async {
    reduceMotion(tester);
    final s = Session(stories)
      ..chapter = 1
      ..unlocked = 1
      ..phase = Phase.encounter;
    String? checkpoint;
    await tester.pumpWidget(
      GameApp(
        stages: stages,
        session: s,
        hasSave: true,
        save: (session) async {
          checkpoint = session.encode();
        },
      ),
    );
    Future<void> enter() async {
      await tester.tap(find.text('Return to the fire'));
      await tester.pumpAndSettle();
    }

    await enter();
    // Reading the rules is optional and its panel owns the keys.
    expect(find.text('Begin'), findsNothing);
    await tester.tap(find.byTooltip(strings.encounter.rulesButton));
    await tester.pumpAndSettle();
    expect(find.textContaining(s.encounter.rules), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(s.encounter.lastAction, 1);
    await tester.ensureVisible(find.text(strings.common.proceed));
    await tester.pumpAndSettle();
    await tester.tap(find.text(strings.common.proceed));
    await tester.pumpAndSettle();
    expect(find.textContaining(s.encounter.rules), findsNothing);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Left'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Left'));
    await tester.pumpAndSettle();
    expect(s.encounter.score, 1);
    expect(s.encounter.phraseStep, 1);
    await tester.tap(find.byTooltip('Title screen'));
    await tester.pumpAndSettle();
    await enter();
    expect(find.textContaining('MOVE 2'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    final Session restored = Session.decode(stories, checkpoint!);
    await tester.pumpWidget(GameApp(stages: stages, session: restored, hasSave: true));
    await enter();
    expect(find.textContaining('MOVE 2'), findsOneWidget);
    await tester.tap(find.text('Bow'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Right'));
    await tester.pumpAndSettle();
    expect(restored.encounter.score, 2);
    expect(restored.encounter.caught, isFalse);
  });
  testWidgets('The side-view campaign can be played to both endings', (tester) => playCampaign(tester, stories, stages: stages), timeout: const Timeout(Duration(minutes: 8)));
  testWidgets('Phone portrait resumes, examines a nearby object and returns to title', (tester) async {
    reduceMotion(tester);
    useWindow(tester, const Size(320, 568));
    final s = Session(stories)..begin();
    await tester.pumpWidget(GameApp(stages: stages, session: s, hasSave: true));
    await tester.ensureVisible(find.text('Return to the fire'));
    await tester.tap(find.text('Return to the fire'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Places'));
    await tester.pumpAndSettle();
    await tester.tap(find.descendant(of: find.byType(Dialog), matching: find.text('Detective’s office')));
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.digit3);
    for (int i = 0; i < 32; i++) {
      await tester.pump(const Duration(milliseconds: 90));
    }
    await tester.pumpAndSettle();
    expect(s.held, 'emptyTorch');
    expect(find.text('Continue'), findsNothing);
    expect(find.text(strings.explore.holding(item: s.story.itemName('emptyTorch'))), findsOneWidget);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Title screen'));
    await tester.pumpAndSettle();
    expect(find.text('Return to the fire'), findsOneWidget);
  });
}
