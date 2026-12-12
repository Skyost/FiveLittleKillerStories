import 'dart:io';
import 'dart:ui' as ui;

import 'package:five_little_killer_stories/adventure/session.dart';
import 'package:five_little_killer_stories/adventure/stage.dart';
import 'package:five_little_killer_stories/adventure/story.dart';
import 'package:five_little_killer_stories/i18n/strings.g.dart';
import 'package:five_little_killer_stories/ui/game_app.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'support.dart';
import 'walkthrough.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late List<Story> stories;
  late Map<String, Stage> stages;
  setUpAll(() async {
    stories = await loadStories();
    stages = await loadStages();
  });

  /// Opens [s] on its checkpoint, seen from the side, in a window of [size].
  Future<void> resume(WidgetTester tester, Session s, {Size size = const Size(1280, 720), Phase phase = Phase.explore}) async {
    reduceMotion(tester);
    useWindow(tester, size);
    s
      ..started = true
      ..phase = phase
      ..sound = false;
    await tester.pumpWidget(GameApp(session: s, hasSave: true, stages: stages));
    await tester.ensureVisible(find.text(strings.title.resume));
    await tester.pumpAndSettle();
    await tester.tap(find.text(strings.title.resume));
    await tester.pumpAndSettle();
  }

  Session noir({int room = 0, List<String> seen = const [], bool chase = false}) {
    final s = Session(stories)
      ..chase = chase
      ..phase = Phase.explore
      ..room = room;
    s.cell = s.place.world.spawn;
    s.seen.addAll(seen);
    return s;
  }

  Rect backdrop(WidgetTester tester) => tester.getRect(find.byKey(const ValueKey('side-backdrop')));

  String paintedRoom(WidgetTester tester) {
    final Finder image = find.descendant(of: find.byKey(const ValueKey('side-backdrop')), matching: find.byType(Image));
    return (tester.widget<Image>(image).image as AssetImage).assetName;
  }

  /// Feet of the player in room pixels, read back from the screen.
  double feet(WidgetTester tester, Session s) {
    final Rect room = backdrop(tester);
    final double scale = room.width / stages['noir']!.rooms[s.room].width;
    return (tester.getRect(find.byKey(const ValueKey('side-player'))).center.dx - room.left) / scale;
  }

  /// Column of the player's sheet currently on screen.
  int pose(WidgetTester tester) {
    final Positioned sheet = tester.widget<Positioned>(find.descendant(of: find.byKey(const ValueKey('side-player')), matching: find.byType(Positioned)).last);
    return (-sheet.left! / (sheet.width! / 10)).round();
  }

  Future<void> pumpUntil(WidgetTester tester, bool Function() done, {Duration step = const Duration(milliseconds: 100), int limit = 300, String reason = ''}) async {
    for (int i = 0; i < limit && !done(); i++) {
      await tester.pump(step);
    }
    expect(done(), isTrue, reason: '$reason ${find.byType(Text).evaluate().map((e) => (e.widget as Text).data).join(' | ')}');
  }

  test('One-off performances follow a visit or a discovery and settle back into the set', () {
    final Map<String, SceneryStrip> strips = {
      for (final Stage stage in stages.values)
        for (final StageRoom room in stage.rooms)
          for (final SceneryStrip strip in room.strips) strip.name: strip,
    };
    final SceneryStrip watcher = strips['watcher']!;
    expect(watcher.active({}, {}, revisiting: false), isTrue);
    expect(watcher.active({}, {}, revisiting: true), isFalse);
    expect([42, 43, 46, 47, 180].map(watcher.frameAt), [null, 0, 3, null, null]);
    final SceneryStrip portrait = strips['portrait']!;
    expect(portrait.active({}, {}, revisiting: false), isFalse);
    expect(portrait.active({}, {}, revisiting: true), isTrue);
    expect(portrait.frameAt(portrait.lastTick!), portrait.frames - 1);
    final SceneryStrip receiver = strips['receiver']!;
    expect(receiver.active({}, {}, revisiting: false), isFalse);
    expect(receiver.active({'map'}, {}, revisiting: true), isTrue);
    expect(receiver.active({'map', 'phone'}, {}, revisiting: true), isFalse);
    expect([25, 26, 34, 149].map(receiver.frameAt), [null, 0, null, 0]);
  });

  Finder motion(String name) => find.byWidgetPredicate((w) => w is Image && w.image is AssetImage && (w.image as AssetImage).assetName == 'assets/exploration/motion/$name.png');

  testWidgets('A quiet moment, a pickup and a move to reduced motion never lose or duplicate the ticket', (tester) async {
    final Session s = noir()..sideX = 220;
    await resume(tester, s);
    expect(motion('puddles'), findsNothing);
    tester.platformDispatcher.clearAccessibilityFeaturesTestValue();
    await tester.pump();
    await tester.pump();
    expect(motion('puddles'), findsOneWidget);
    await tester.pump(const Duration(seconds: 6));
    expect(motion('gestures'), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyE);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 205));
    expect(s.seen, isNot(contains('ticket')));
    expect(motion('gestures'), findsOneWidget);
    final Positioned sheet = tester.widget<Positioned>(find.descendant(of: find.byKey(const ValueKey('side-player')), matching: find.byType(Positioned)).last);
    expect(-sheet.left! / (sheet.width! / 20), closeTo(6, .001));
    expect(motion('pickups'), findsNothing);
    await tester.pump(const Duration(milliseconds: 45));
    expect(motion('pickups'), findsOneWidget);
    expect(paintedRoom(tester), endsWith('without-ticket.png'));
    expect(s.seen, isNot(contains('ticket')), reason: 'the save should still be safe to resume');
    reduceMotion(tester);
    await tester.pumpAndSettle();
    expect(s.seen, contains('ticket'));
    expect(paintedRoom(tester), endsWith('without-ticket.png'));
    expect(motion('puddles'), findsNothing);
    expect(motion('gestures'), findsNothing);
    expect(find.byType(Dialog), findsOneWidget);
  });

  // The full campaign uses reduced motion, which skips the simultaneous
  // clocks for a new discovery and each door opened by it.
  for (final (chapter, id, x, destinations) in const [
    (0, 'foot', 232.0, [4]),
    (1, 'piano', 140.0, [5]),
    (3, 'till', 202.0, [2]),
    (3, 'photographer', 76.0, [7, 8]),
    (5, 'wheel', 250.0, [4]),
  ]) {
    testWidgets('The $id discovery animates every newly opened door independently', (tester) async {
      final Story story = stories[chapter];
      final Discovery action = story.discoveries[id]!;
      final s = Session(stories)
        ..chapter = chapter
        ..chase = false
        ..room = located(story, id)
        ..sideX = x;
      s.cell = s.place.world.spawn;
      s.seen.addAll(walks[chapter].split(' ').takeWhile((step) => step != id).where((step) => !step.startsWith('&')));
      if (action.tools.isNotEmpty) {
        s.equip(action.tools.first);
      }
      await resume(tester, s, size: id == 'foot' ? const Size(390, 844) : const Size(1280, 900));
      tester.platformDispatcher.clearAccessibilityFeaturesTestValue();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.keyE);
      if (action.puzzle case final Puzzle puzzle) {
        await pumpUntil(tester, () => find.byType(Dialog).evaluate().isNotEmpty);
        await tester.pump(const Duration(milliseconds: 400));
        final List<String> labels = [...puzzle.labels, ...puzzle.positions];
        for (final String digit in controlScripts[story.id]![id]!.split('')) {
          if (puzzle.kind == PuzzleKind.interview && int.parse(digit) >= puzzle.labels.length) {
            await tester.tap(find.text(strings.inquiry.cases[id]!.object));
            await tester.pump();
            await tester.tap(find.byKey(ValueKey('detail-${exhibits[id]!.single}')));
            await tester.pump();
            await tester.tap(find.text(strings.inquiry.show));
            await tester.pump();
          }
          final Finder button = find.text(labels[int.parse(digit)]).last;
          await tester.ensureVisible(button);
          await tester.pump();
          await tester.tap(button);
          await tester.pump();
        }
        if (puzzle.kind == PuzzleKind.interview) {
          await tester.tap(find.text(strings.common.proceed));
        }
      }
      await pumpUntil(tester, () => s.seen.contains(id));
      // The room reacts without a field note or a travel button over speech.
      if (!s.place.residents.any((r) => r.action == id)) {
        await tester.pump(const Duration(milliseconds: 100));
        expect(find.byType(Dialog), findsNothing);
        expect(find.byKey(const ValueKey('speech-bubble')), findsOneWidget);
        await readSpeech(tester);
        expect(s.room, located(story, id));
      }
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 250));
      for (final destination in destinations) {
        expect(find.byKey(ValueKey('door-effect-$destination')), findsOneWidget);
      }
      if (id != 'photographer') {
        expect(find.byKey(ValueKey('effect-$id')), findsOneWidget);
      }
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('The actor walks through the open leaf before committing the new room', (tester) async {
    final Session s = noir()..sideX = 60;
    await resume(tester, s);
    tester.platformDispatcher.clearAccessibilityFeaturesTestValue();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.keyE);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 260));
    expect(find.byKey(const ValueKey('opening-door')), findsOneWidget);
    expect(s.room, 0);
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pump();
    expect(s.room, 1);
    expect(find.byKey(const ValueKey('opening-door')), findsNothing);
    expect(feet(tester, s), closeTo(30, 1));
  });

  testWidgets('A held arrow carries all four running poses through the warning with a continuous camera', (tester) async {
    final Session s = noir(room: 4, seen: ['ticket', 'door', 'breaker', 'latch', 'badge'], chase: true)..sideX = 152;
    await resume(tester, s, size: const Size(390, 844));
    tester.platformDispatcher.clearAccessibilityFeaturesTestValue();
    await tester.pump();
    await pumpUntil(tester, () => find.text(strings.explore.footstepsFlee).evaluate().isNotEmpty, step: const Duration(milliseconds: 250));
    final double start = feet(tester, s);
    double previous = backdrop(tester).left;
    final Set<int> frames = {};
    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowRight);
    for (int i = 0; i < 30; i++) {
      await tester.pump(const Duration(milliseconds: 25));
      final Rect room = backdrop(tester);
      expect(previous - room.left, inInclusiveRange(0, 2 * room.width / stages['noir']!.rooms[4].width));
      previous = room.left;
      final Positioned sheet = tester.widget<Positioned>(find.descendant(of: find.byKey(const ValueKey('side-player')), matching: find.byType(Positioned)).last);
      frames.add((-sheet.left! / (sheet.width! / 20)).round());
    }
    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(frames, containsAll([11, 12, 13, 14]));
    expect(feet(tester, s) - start, closeTo(54 * 1.32 * .75, 3));
    expect(motion('gestures'), findsNothing);
  });

  testWidgets('The puppet carries on speaking only after the player closes the first note', (tester) async {
    final Session s = Session(stories)
      ..chapter = 3
      ..sideX = 217;
    await resume(tester, s);
    tester.platformDispatcher.clearAccessibilityFeaturesTestValue();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.keyE);
    await pumpUntil(tester, () => find.byType(Dialog).evaluate().isNotEmpty);
    await tester.pump(const Duration(milliseconds: 350));
    expect(s.seen, contains('puppet'));
    expect(motion('murmur'), findsNothing);
    await tester.tap(find.text(strings.common.proceed));
    await pumpUntil(tester, () => motion('murmur').evaluate().isNotEmpty);
    await tester.pump(const Duration(milliseconds: 2300));
    await tester.pump();
    expect(motion('murmur'), findsNothing);
  });

  test('Every object, witness and passage of every tale has its place along the side-view floor', () {
    expect(stages.keys, unorderedEquals(chapterIds));
    for (final Story story in stories) {
      final Stage stage = stages[story.id]!;
      expect(stage.rooms, hasLength(story.rooms.length));
      for (final (int i, StageRoom room) in stage.rooms.indexed) {
        final Place place = story.rooms[i];
        final Uint8List png = File('assets/exploration/rooms/${room.backdrop}.png').readAsBytesSync();
        final ByteData header = ByteData.sublistView(png, 16, 24);
        expect((header.getUint32(0), header.getUint32(4)), (room.width, Stage.height), reason: room.backdrop);
        expect(room.doors.keys.toSet(), place.world.passages.keys.toSet(), reason: 'doors of ${room.backdrop}');
        for (final Discovery a in place.actions) {
          final Resident? person = place.residents.where((r) => r.speaksFor(a.id)).firstOrNull;
          final StageSpot? spot = person == null ? room.spots[a.id] : room.residents[person.sprite];
          expect(spot, isNotNull, reason: '${room.backdrop}/${a.id}');
          expect(spot!.x, inInclusiveRange(10, room.width - 10));
          expect(spot.y, inInclusiveRange(0, Stage.floor));
          if (person == null) {
            expect(spot.hitBox.contains(Offset(spot.x, spot.y)), isTrue);
            expect(spot.hitBox.left, greaterThanOrEqualTo(0));
            expect(spot.hitBox.right, lessThanOrEqualTo(room.width));
            expect(spot.hitBox.bottom, lessThanOrEqualTo(Stage.height));
          }
        }
        for (final StageDoor door in room.doors.values) {
          expect(door.x, inInclusiveRange(0, room.width));
        }
        for (final StageSpot refuge in room.hides) {
          expect(refuge.x - refuge.extra / 2, greaterThanOrEqualTo(0));
          expect(refuge.x + refuge.extra / 2, lessThanOrEqualTo(room.width));
        }
        expect(room.residents.keys.every((sprite) => place.residents.any((r) => r.sprite == sprite)), isTrue);
        for (final String sprite in room.residents.keys) {
          expect(File('assets/exploration/actors/$sprite.png').existsSync(), isTrue, reason: sprite);
        }
        expect(File('assets/exploration/actors/${story.id}.png').existsSync(), isTrue);
        expect(const ['', 'clear', 'rain', 'fog', 'spray', 'ash'], contains(room.weather), reason: room.backdrop);
        expect(StageRoom.ambiences, containsAll(room.ambience), reason: room.backdrop);
        // A dark room always has a lamp to fill the lantern under.
        if (room.dark) {
          expect(room.lights, isNotEmpty, reason: room.backdrop);
        }
        if (room.litBy.isNotEmpty) {
          expect(place.actions.map((a) => a.id), contains(room.litBy));
        }
      }
    }
  });

  test('Standing on a tile keeps the top-down rules and refuses walls', () {
    final Session s = noir(room: 1);
    final int map = s.place.world.targets['map']!;
    s.stand(map);
    expect(s.cell, map);
    expect(s.blocked(s.place.actions.firstWhere((a) => a.id == 'map')), isEmpty);
    s.stand(0);
    expect(s.cell, map, reason: 'the corner of the map is a wall');
    s.phase = Phase.opening;
    s.stand(s.place.world.spawn);
    expect(s.cell, map, reason: 'only an investigation moves the player');
  });

  Future<void> tapClue(WidgetTester tester, Session session, double x, double y, {String? pickup}) async {
    final Rect rect = backdrop(tester);
    final double scale = rect.width / stages[session.story.id]!.rooms[session.room].width;
    await tester.tapAt(rect.topLeft + Offset(x, y) * scale);
    await pumpUntil(tester, () => pickup == null ? find.byType(Dialog).evaluate().isNotEmpty : session.seen.contains(pickup));
    await tester.pumpAndSettle();
  }

  /// Reads the bubbles, then closes the field note that follows them.
  Future<void> readOn(WidgetTester tester) async {
    await readSpeech(tester);
    await tester.pumpAndSettle();
    if (find.text(strings.common.proceed).evaluate().isNotEmpty) {
      await tester.tap(find.text(strings.common.proceed));
      await tester.pumpAndSettle();
    }
  }

  test('Only simple pickups skip their first note and only single keys can be offered', () {
    for (final Story story in stories) {
      expect(strings.camp.enterStory, contains(story.id));
      for (final Discovery action in story.discoveries.values) {
        if (action.brief) {
          expect(action.item, isNotEmpty);
          expect(action.clue || action.secret || action.cameo || action.finish || action.escape, isFalse);
          expect(action.puzzle, isNull);
          expect(story.rooms.any((r) => r.gate == action.id || r.residents.any((p) => p.speaksFor(action.id))), isFalse);
        }
        if (action.offerTool) {
          expect(action.tools, hasLength(1));
          expect(story.rooms.any((r) => r.gate == action.id), isTrue);
        }
      }
    }
  });

  for (final (chapter, item, point) in [
    (0, 'ticket', const Offset(210, 115)),
    (3, 'coin', const Offset(179, 110)),
    (4, 'spool', const Offset(60, 87)),
  ]) {
    testWidgets('The painted $item stays gone after picking it up and resuming', (tester) async {
      final s = Session(stories)
        ..chapter = chapter
        ..unlocked = chapter;
      s.cell = s.place.world.spawn;
      await resume(tester, s, size: const Size(390, 844));
      final String before = paintedRoom(tester);
      await tapClue(tester, s, point.dx, point.dy, pickup: item == 'ticket' ? null : item);
      expect(s.seen, contains(item));
      final String after = paintedRoom(tester);
      expect(after, isNot(before));
      await tester.pumpWidget(const SizedBox());
      await resume(tester, Session.decode(stories, s.encode()));
      expect(paintedRoom(tester), after);
    });
  }

  testWidgets('The third window can be examined in the water without blocking the door', (tester) async {
    final s = Session(stories)
      ..chapter = 4
      ..unlocked = 4
      ..sideX = 380;
    s.cell = s.place.world.spawn;
    await resume(tester, s);
    await tapClue(tester, s, 402, 128);
    expect(s.seen, contains('window'));
    await tester.tap(find.text(strings.common.proceed));
    await tester.pumpAndSettle();
    final Rect rect = backdrop(tester);
    await tester.tapAt(rect.topLeft + const Offset(412, 88) * (rect.width / 448));
    await pumpUntil(tester, () => s.room == 1);
  });

  testWidgets('A replay from the notebook cannot take a passage or change a checkpoint', (tester) async {
    final Session s = noir(room: 6, seen: ['threshold']);
    await resume(tester, s, size: const Size(844, 390));
    final String before = s.encode();
    await tester.sendKeyEvent(LogicalKeyboardKey.keyJ);
    await tester.pumpAndSettle();
    final Discovery crossing = s.story.discoveries['threshold']!;
    await tester.tap(find.text(crossing.name));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text(strings.explore.replayScene));
    await tester.pumpAndSettle();
    await tester.tap(find.text(strings.explore.replayScene));
    await tester.pumpAndSettle();
    expect(find.descendant(of: find.byType(Dialog).last, matching: find.text(crossing.text)), findsOneWidget);
    expect(find.text(s.place.name).hitTestable(), findsNothing);
    await tester.tap(find.text(strings.common.proceed));
    await tester.pumpAndSettle();
    expect(find.text(strings.common.fieldNotes), findsOneWidget);
    expect(s.encode(), before);
  });

  testWidgets('Turning Rose’s ticket draws the player to the lieutenant even offscreen', (tester) async {
    final Session s = noir();
    await resume(tester, s, size: const Size(390, 844));
    expect(s.objective, strings.explore.trace);
    await tapClue(tester, s, 210, 115, pickup: 'ticket');
    await readSpeech(tester);
    await tester.pumpAndSettle();
    expect(s.objective, strings.explore.report);
    expect(find.text(strings.explore.hand), findsNothing);
    await tester.tap(find.text(strings.explore.turn));
    await tester.pumpAndSettle();
    expect(find.text(strings.explore.hand), findsOneWidget);
    final Session resumed = Session.decode(stories, s.encode());
    expect(resumed.seen, isNot(contains('lieutenant')));
    expect(resumed.objective, strings.explore.report);
    await tester.tap(find.text(strings.common.proceed));
    await pumpUntil(tester, () => s.seen.contains('lieutenant'));
    await tester.pump();
    expect(bubbleSaying(s.place.residents.singleWhere((r) => r.sprite == 'lieutenant').greeting), findsOneWidget);
    expect(s.objective, s.story.milestones['phone']);
    await readSpeech(tester);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.keyJ);
    await tester.pumpAndSettle();
    await tester.tap(find.text(s.story.discoveries['ticket']!.name).last);
    await tester.pumpAndSettle();
    expect(find.text(strings.explore.turn), findsOneWidget);
    expect(find.text(s.story.discoveries['ticket']!.text), findsOneWidget);
  });

  test('Dispatch points to the missing witness or evidence on an old checkpoint', () {
    for (final missing in ['ticket', 'map', 'lieutenant', '']) {
      final Session s = noir(room: 1, seen: ['ticket', 'map', 'lieutenant']..remove(missing));
      s.stand(s.place.world.targets['phone']!);
      final Session restored = Session.decode(stories, s.encode());
      expect(restored.readyToCall, missing.isEmpty);
      expect(restored.blocked(restored.story.discoveries['phone']!), switch (missing) {
        'ticket' => strings.explore.returnForTicket,
        'lieutenant' => strings.explore.missingOfficer,
        'map' => strings.explore.missingMap,
        _ => '',
      });
    }
  });

  testWidgets('The painted telephone and timer can be touched with all markers off', (tester) async {
    final Session s = noir(room: 1, seen: ['ticket', 'lieutenant', 'map'])..markers = false;
    await resume(tester, s);
    await tapClue(tester, s, 194, 88);
    expect(find.text('Market hall'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    final Session kitchen = noir(room: 2, seen: ['phone'])..markers = false;
    kitchen.cell = kitchen.place.world.targets['letter']!;
    await resume(tester, kitchen);
    await tapClue(tester, kitchen, 236, 88, pickup: 'cell');
    expect(find.byType(Dialog), findsNothing);
    final String text = kitchen.story.discoveries['cell']!.text;
    expect(find.text(strings.explore.holding(item: kitchen.story.itemName('battery'))), findsOneWidget);
    expect(find.text(text), findsNothing);
    await tester.pump(const Duration(seconds: 7));
    expect(find.text(text), findsNothing);
    await tapClue(tester, kitchen, 236, 88);
    expect(find.text(text), findsOneWidget);
    expect(kitchen.seen, contains('cell'));
  });

  testWidgets('The clip and the class print can be picked off the same frame and stay gone on reload', (tester) async {
    final Session s = noir(room: 1)
      ..sideX = 162
      ..markers = false;
    await resume(tester, s);
    expect(paintedRoom(tester), endsWith('noir-office.png'));
    await tapClue(tester, s, 183, 64, pickup: 'clip');
    expect(s.held, 'redPaperClip');
    expect(paintedRoom(tester), endsWith('noir-office-unclipped.png'));
    await readOn(tester);
    await tapClue(tester, s, 166, 54);
    expect(s.held, 'holedClassPhoto');
    expect(paintedRoom(tester), endsWith('noir-office-empty-frame.png'));
    await tester.pumpWidget(const SizedBox());
    await resume(tester, Session.decode(stories, s.encode()));
    expect(paintedRoom(tester), endsWith('noir-office-empty-frame.png'));
  });

  test('Object diamonds are opt-in, including older saves without a preference', () {
    final Session s = noir();
    expect(s.markers, isFalse);
    s.settings(hotspots: true);
    expect(Session.decode(stories, s.encode()).markers, isTrue);
    expect(Session.decode(stories, s.encode().replaceFirst('"markers":true,', '')).markers, isFalse);
    s.settings(hotspots: false);
    expect(Session.decode(stories, s.encode()).markers, isFalse);
  });

  testWidgets('Escape opens the menu and dismisses it without leaving the investigation', (tester) async {
    final Session s = noir();
    await resume(tester, s);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text(strings.common.settings), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.byType(Dialog), findsNothing);
    expect(s.phase, Phase.explore);
  });

  testWidgets('Escape opens the menu on the first press while hovering an object', (tester) async {
    final Session s = noir();
    await resume(tester, s);
    final TestGesture mouse = await tester.createGesture(kind: ui.PointerDeviceKind.mouse);
    await mouse.addPointer();
    await mouse.moveTo(tester.getCenter(find.byKey(const ValueKey('side-object-ticket'))));
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    final String caption = '${s.story.discoveries['ticket']!.target}\n${strings.guide.inspectTitle}';
    expect(find.text(caption), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text(caption), findsNothing);
    expect(find.text(strings.common.settings), findsOneWidget);
    await mouse.removePointer();
  });

  for (final AppLocale locale in AppLocale.values) {
    testWidgets('A long speech chains its bubbles above the speaker (${locale.languageTag})', (tester) async {
      final bool tapping = locale == AppLocale.fr;
      if (tapping) {
        await tester.runAsync(() => LocaleSettings.setLocale(locale));
        addTearDown(() => LocaleSettings.setLocaleSync(AppLocale.en));
      }
      final List<Story> told = tapping ? (await tester.runAsync(loadStories))! : stories;
      final s = Session(told)
        ..chase = false
        ..phase = Phase.explore
        ..sideX = 247;
      s.cell = s.place.world.spawn;
      s.seen.add('ticket');
      await resume(tester, s, size: tapping ? const Size(844, 390) : const Size(1280, 720));
      final Resident lieutenant = s.place.residents.singleWhere((r) => r.sprite == 'lieutenant');
      await tester.tap(find.byKey(const ValueKey('side-witness-lieutenant')));
      await pumpUntil(tester, () => s.seen.contains('lieutenant'));
      await tester.pump();
      final Finder bubble = find.byKey(const ValueKey('speech-bubble'));
      final List<String> pages = [];
      while (bubble.evaluate().isNotEmpty) {
        expect(find.descendant(of: bubble, matching: find.text(lieutenant.name.toUpperCase())), findsOneWidget);
        final Text words = tester.widgetList<Text>(find.descendant(of: bubble, matching: find.byType(Text))).last;
        pages.add(words.data!);
        // The arrow promises a following bubble on every page but the last.
        expect(find.descendant(of: bubble, matching: find.byIcon(Icons.keyboard_arrow_down)), pages.join(' ') == lieutenant.greeting ? findsNothing : findsOneWidget);
        expect(tester.getRect(bubble).bottom, lessThan(tester.getRect(find.byKey(const ValueKey('side-witness-lieutenant'))).top + 12), reason: 'the bubble sits above the speaker');
        if (tapping) {
          await tester.tap(bubble);
        } else {
          await tester.sendKeyEvent(LogicalKeyboardKey.keyE);
        }
        await tester.pump();
        expect(pages, hasLength(lessThan(6)));
      }
      expect(pages.length, greaterThan(1), reason: 'the greeting is too long for one bubble');
      expect(pages.join(' '), lieutenant.greeting);
      expect(find.byType(Dialog), findsNothing);
      // A missed instruction is still available before the phone call.
      await tester.tap(find.byKey(const ValueKey('side-witness-lieutenant')));
      await pumpUntil(tester, () => bubble.evaluate().isNotEmpty);
      expect(find.descendant(of: bubble, matching: find.text(pages.first)), findsOneWidget);
      expect(find.text(lieutenant.aside), findsNothing);
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('An unread speech bubble is part of the witness target with diamonds off', (tester) async {
    final Session s = noir(seen: ['ticket'])..sideX = 247;
    await resume(tester, s);
    await tapClue(tester, s, 336, 61, pickup: 'lieutenant');
    expect(find.descendant(of: find.byKey(const ValueKey('speech-bubble')), matching: find.text(s.place.residents.last.name.toUpperCase())), findsOneWidget);
    expect(find.byType(Dialog), findsNothing);
  });

  testWidgets('Tapping the lieutenant below the speech bubble never ducks behind the bins', (tester) async {
    final Session s = noir(seen: ['ticket'])..sideX = 247;
    await resume(tester, s);
    await tapClue(tester, s, 330, 87, pickup: 'lieutenant');
    await readOn(tester);
    final Rect rect = backdrop(tester);
    await tester.tapAt(rect.topLeft + const Offset(290, 98) * (rect.width / 448));
    await pumpUntil(tester, () => find.text(strings.explore.hidden).evaluate().isNotEmpty);
  });

  for (final (room, column, tool, found, lock) in [
    (2, 320.0, 'bedroomKey', ['phone', 'key'], 'door'),
    (4, 216.0, 'redPaperClip', ['phone', 'door', 'clip', 'breaker'], 'latch'),
  ]) {
    testWidgets('The lower half of the door operates the $lock and the marker then opens the passage', (tester) async {
      final Session s = noir(room: room, seen: found)
        ..sideX = column - 45
        ..equip(tool)
        ..markers = room == 4;
      await resume(tester, s);
      await tapClue(tester, s, column, 98, pickup: lock);
      expect(s.seen, contains(lock));
      await readOn(tester);
      final Rect rect = backdrop(tester);
      await tester.tapAt(rect.topLeft + Offset(column, 52) * (rect.width / stages['noir']!.rooms[room].width));
      await pumpUntil(tester, () => s.room == room + 1);
    });
  }

  testWidgets('The bedroom key can be used from the bag, or left there without losing the held item', (tester) async {
    final Session s = noir(room: 2, seen: ['phone', 'key', 'cell'])
      ..sideX = 320
      ..equip('battery');
    await resume(tester, s);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyE);
    await tester.pumpAndSettle();
    expect(find.text(strings.explore.keyInBag), findsOneWidget);
    await tester.tap(find.text(strings.common.cancel));
    await tester.pumpAndSettle();
    expect(s.held, 'battery');
    expect(s.seen, isNot(contains('door')));
    await tapClue(tester, s, 320, 92);
    await tester.tap(find.text(strings.explore.useKey));
    await tester.pumpAndSettle();
    expect(s.held, 'bedroomKey');
    expect(s.seen, contains('door'));
  });

  testWidgets('The landing tells the player to leave instead of looking for cover', (tester) async {
    final Session s = noir(room: 4, seen: ['ticket', 'door', 'breaker', 'latch', 'badge'], chase: true)..sideX = 152;
    await resume(tester, s);
    await pumpUntil(tester, () => find.text(strings.explore.footstepsFlee).evaluate().isNotEmpty, step: const Duration(milliseconds: 250));
    expect(find.text(strings.explore.footsteps), findsNothing);
    await pumpUntil(tester, () => find.text(strings.explore.prowlerFlee).evaluate().isNotEmpty);
  });

  testWidgets('Touching the same latch after unlocking the door enters the bedroom', (tester) async {
    final Session s = noir(room: 2, seen: ['phone', 'door']);
    s.cell = s.place.world.targets['door']!;
    await resume(tester, s);
    final Rect rect = backdrop(tester);
    final double scale = rect.width / stages['noir']!.rooms[2].width;
    await tester.tapAt(rect.topLeft + const Offset(320, 80) * scale);
    await pumpUntil(tester, () => s.room == 3);
  });

  testWidgets('Closing the shutters changes the illustrated room and restores it on reload', (tester) async {
    final Session s = noir(room: 3, seen: ['door']);
    s.cell = s.place.world.targets['shutters']!;
    await resume(tester, s);
    expect(paintedRoom(tester), endsWith('noir-bedroom.png'));
    await tester.tap(find.bySemanticsLabel('${s.story.discoveries['shutters']!.target}\n${strings.guide.inspectTitle}'));
    await tester.pumpAndSettle();
    expect(paintedRoom(tester), endsWith('noir-bedroom-closed.png'));
    await tester.pumpWidget(const SizedBox());
    await resume(tester, Session.decode(stories, s.encode()));
    expect(paintedRoom(tester), endsWith('noir-bedroom-closed.png'));
  });

  testWidgets('Holding a direction walks the detective with a continuous camera and step cycle', (tester) async {
    final Session s = noir();
    await resume(tester, s);
    expect(feet(tester, s), closeTo(stages['noir']!.rooms[0].spawn, 1));
    final double start = feet(tester, s);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowRight);
    final List<double> cameras = [];
    final List<double> positions = [];
    final Set<int> poses = {};
    for (int frame = 0; frame < 60; frame++) {
      await tester.pump(const Duration(milliseconds: 16));
      cameras.add(backdrop(tester).left);
      positions.add(feet(tester, s));
      poses.add(pose(tester));
    }
    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump(const Duration(milliseconds: 16));
    expect(positions.last - start, closeTo(54 * 60 * .016, 6));
    for (int i = 1; i < positions.length; i++) {
      expect(positions[i] - positions[i - 1], inInclusiveRange(0, 1.5), reason: 'step $i');
      expect(cameras[i - 1] - cameras[i], inInclusiveRange(0, 1.5 * backdrop(tester).width / 448), reason: 'camera $i');
    }
    expect(cameras.first, greaterThan(cameras.last), reason: 'the camera follows the walk');
    expect(poses, containsAll([6, 7, 8, 9]));
    expect(pose(tester), lessThan(6), reason: 'the detective stands still once the key is released');
    expect(s.room, 0);
  });

  testWidgets('Witnesses, objects and doors answer a tap, the E key and a walk through', (tester) async {
    final Session s = noir();
    await resume(tester, s);
    await tester.tap(find.byKey(const ValueKey('side-witness-blanc')));
    await pumpUntil(tester, () => s.seen.contains('blanc'));
    await tester.pump();
    expect(bubbleSaying(s.place.residents.first.greeting), findsOneWidget);
    expect(find.byType(Dialog), findsNothing);
    await readSpeech(tester);
    await tester.pumpAndSettle();

    // The office door: a tap walks to it and opens it.
    await tester.tap(find.bySemanticsLabel(strings.explore.passage(destination: s.story.rooms[1].name)));
    await pumpUntil(tester, () => s.room == 1);
    await tester.pumpAndSettle();
    expect(feet(tester, s), closeTo(stages['noir']!.rooms[1].doors[0]!.x, 1), reason: 'the detective comes in by the alley door');

    // Back out with the keyboard, onto the alley side of the same door.
    await tester.sendKeyEvent(LogicalKeyboardKey.keyE);
    await tester.pumpAndSettle();
    expect(s.room, 0);
    expect(feet(tester, s), closeTo(stages['noir']!.rooms[0].doors[1]!.x, 1));

    // At the far end of the alley, a locked door says so instead of opening.
    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowRight);
    await pumpUntil(tester, () => feet(tester, s) >= stages['noir']!.rooms[0].doors[2]!.x, step: const Duration(milliseconds: 50));
    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(find.bySemanticsLabel(strings.explore.locked), findsWidgets, reason: 'the door and the HUD action both say it is locked');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await pumpUntil(tester, () => find.byType(Dialog).evaluate().isNotEmpty);
    await tester.pumpAndSettle();
    expect(find.text(strings.explore.locked), findsWidgets);
    expect(s.room, 0);
  });

  test('Each killer prowls from one turn of its tale to another, only in its own rooms', () {
    for (final Story story in stories) {
      final Hunt? hunt = story.hunt;
      if (story.id == 'dawn') {
        expect(hunt, isNull, reason: 'nobody prowls the sixth tale');
        continue;
      }
      expect(hunt, isNotNull, reason: story.id);
      expect(story.discoveries.keys, containsAll([hunt!.from, hunt.until]), reason: story.id);
      expect((hunt.start, hunt.end), isNot(('', '')));
      for (final String id in hunt.rooms) {
        final int index = story.rooms.indexWhere((room) => room.id == id);
        expect(index, isNonNegative, reason: '${story.id}.$id');
        expect(index, isNot(story.finale), reason: 'the room of the duel belongs to the duel');
        expect(stages[story.id]!.rooms[index].doors, isNotEmpty, reason: 'the killer needs a door into ${story.id}.$id');
      }
    }

    final Session s = noir(room: 1, chase: true);
    expect(s.haunted, isFalse, reason: 'Blanc has not missed his badge yet');
    s.seen.add('badge');
    expect((s.hunting, s.haunted), (true, true));
    s.room = 0;
    expect((s.hunting, s.haunted), (true, false), reason: 'he does not search the alley he guards');
    s
      ..room = 1
      ..chase = false;
    expect(s.haunted, isFalse, reason: 'the settings keep him away');
    s
      ..chase = true
      ..seen.add('restore');
    expect(s.hunting, isFalse, reason: 'once the witness is saved, he waits in the alley');
  });

  testWidgets('Before the tale wakes the killer, an empty room stays quiet', (tester) async {
    final Session s = noir(room: 1, seen: ['blanc', 'lieutenant', 'ticket'], chase: true);
    await resume(tester, s);
    for (int second = 0; second < 50; second++) {
      await tester.pump(const Duration(seconds: 1));
      expect(find.text(strings.explore.footsteps), findsNothing);
    }
    expect(find.byKey(const ValueKey('side-prowler')), findsNothing);
  });

  test('A hidden actor is visible only in the gap under either bed, from both sides', () async {
    const int size = 48;
    for (final (chapter, backdrop, gapHeight) in [('noir', 'noir-bedroom', 10), ('forest', 'forest-refuge', 5)]) {
      final Stage stage = stages[chapter]!;
      final StageRoom room = stage.rooms.singleWhere((room) => room.backdrop == backdrop);
      final int firstRow = 2 * stage.hidingPlaces.indexOf(room.hides.last);
      final ByteData sheet = await rootBundle.load('assets/exploration/covers/$chapter.png');
      final ui.Codec codec = await ui.instantiateImageCodec(Uint8List.sublistView(sheet));
      addTearDown(codec.dispose);
      final ui.Image image = (await codec.getNextFrame()).image;
      addTearDown(image.dispose);
      final ByteData rgba = (await image.toByteData(format: ui.ImageByteFormat.rawRgba))!;
      for (final int row in [firstRow, firstRow + 1]) {
        final Set<int> visibleRows = {};
        for (int y = 0; y < size; y++) {
          for (int x = 6 * size; x < 7 * size; x++) {
            final int pixel = (row * size + y) * image.width + x;
            if (rgba.getUint8(4 * pixel + 3) != 0) {
              visibleRows.add(y);
              break;
            }
          }
        }
        // The floor is at y=45 in a hiding frame. The gap ends at the floorboards.
        expect(visibleRows, isNotEmpty, reason: backdrop);
        expect(visibleRows, everyElement(inInclusiveRange(45 - gapHeight, 44)), reason: '$backdrop, strip $row');
      }
    }
  });

  testWidgets('Hiding selects the prop and approach side, reverses on input and respects reduced motion', (tester) async {
    final Stage stage = stages['noir']!;
    final List<StageSpot> places = stage.rooms[3].hides;
    final Finder player = find.byKey(const ValueKey('side-player'));
    Positioned strip() => tester.widget<Positioned>(find.descendant(of: player, matching: find.byType(Positioned)).last);
    int column() => (-strip().left! / (strip().width! / 7)).round();
    int row() => (-strip().top! / (strip().height! / (stage.hidingPlaces.length * 2))).round();
    Future<void> toggle() async {
      await tester.sendKeyEvent(LogicalKeyboardKey.keyH);
      await tester.pump();
    }

    for (final (i, refuge) in places.indexed) {
      final Session s = noir(room: 3, seen: ['door'])..sideX = refuge.x + (i == 0 ? -8 : 8);
      await resume(tester, s);
      await toggle();
      expect(column(), 6, reason: 'reduced motion goes straight to the hidden pose');
      expect(row(), stage.hidingPlaces.indexOf(refuge) * 2 + i, reason: 'wardrobe from the left, bed from the right');
      await toggle();
      expect(pose(tester), inInclusiveRange(0, 2));
      await tester.pumpWidget(const SizedBox());
    }

    await resume(tester, noir(room: 3, seen: ['door'])..sideX = places.last.x);
    tester.platformDispatcher.clearAccessibilityFeaturesTestValue();
    await tester.pump();
    await toggle();
    await tester.pump(const Duration(milliseconds: 280));
    final int crouching = column();
    expect(crouching, inInclusiveRange(2, 4));
    await toggle();
    expect(column(), crouching, reason: 'emerging starts at the same pose');
    await tester.pump(const Duration(milliseconds: 120));
    expect(column(), lessThan(crouching));
    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump(const Duration(milliseconds: 100));
    expect(pose(tester), inInclusiveRange(6, 9));
    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowRight);
  });

  testWidgets('Footsteps warn, a hiding place keeps the detective safe, and the open does not', (tester) async {
    final Session s = noir(room: 1, seen: ['blanc', 'lieutenant', 'ticket', 'badge'], chase: true);
    await resume(tester, s);
    // The office spawn is beside the armchair the detective can hide behind.
    await pumpUntil(tester, () => find.text(strings.explore.footsteps).evaluate().isNotEmpty, step: const Duration(milliseconds: 250), limit: 120);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(find.text(strings.explore.hidden), findsOneWidget);
    expect(find.byTooltip(strings.explore.leaveHiding), findsOneWidget);
    await pumpUntil(tester, () => find.byKey(const ValueKey('side-prowler')).evaluate().isNotEmpty, limit: 80);
    bool caught = false;
    await pumpUntil(tester, () {
      caught |= find.text(strings.explore.caught).evaluate().isNotEmpty;
      return find.text(strings.explore.passedBy).evaluate().isNotEmpty;
    }, limit: 300);
    expect(caught, isFalse);
    expect(find.byKey(const ValueKey('side-prowler')), findsNothing);

    // Next visit, out in the open by the bookcase.
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump(const Duration(milliseconds: 100));
    await pumpUntil(tester, () => feet(tester, s) > 200, step: const Duration(milliseconds: 50));
    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowRight);
    await pumpUntil(tester, () => find.text(strings.explore.footsteps).evaluate().isNotEmpty, step: const Duration(milliseconds: 250), limit: 240);
    await pumpUntil(tester, () => find.text(strings.explore.caught).evaluate().isNotEmpty, limit: 200);
    await tester.pump();
    expect(feet(tester, s), closeTo(stages['noir']!.rooms[1].doors[0]!.x, 1), reason: 'the detective comes to by the door');
    expect(s.room, 1);
    expect(s.phase, Phase.explore);
  });

  testWidgets('A hiding place is no use once the figure has watched the detective slip into it', (tester) async {
    final Session s = noir(room: 1, seen: ['blanc', 'lieutenant', 'ticket', 'badge'], chase: true);
    await resume(tester, s);
    // The office door is a few steps from the armchair: the figure walks in facing the detective.
    await pumpUntil(tester, () => find.byKey(const ValueKey('side-prowler')).evaluate().isNotEmpty, step: const Duration(milliseconds: 250), limit: 160);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(find.text(strings.explore.spotted), findsOneWidget);
    await pumpUntil(tester, () => find.text(strings.explore.caught).evaluate().isNotEmpty, limit: 200);
    expect(find.byTooltip(strings.explore.leaveHiding), findsNothing, reason: 'the figure pulls the detective out');
    await tester.pump();
    expect(feet(tester, s), greaterThan(200), reason: 'the only door is the figure\'s way in: the detective comes to at the far end');
    expect(s.phase, Phase.explore);
    // It comes back later, even to a detective who stays by the door.
    await pumpUntil(tester, () => find.text(strings.explore.footsteps).evaluate().isNotEmpty, step: const Duration(milliseconds: 250), limit: 240);
  });

  testWidgets('Small windows, wide screens and an upright phone keep the room and the HUD in view', (tester) async {
    for (final Size size in const [Size(640, 360), Size(844, 390), Size(1920, 1080), Size(390, 844)]) {
      final Session s = noir(seen: ['blanc']);
      await resume(tester, s, size: size);
      final Rect room = backdrop(tester);
      expect(room.left, lessThanOrEqualTo(0), reason: '$size');
      expect(room.right, greaterThanOrEqualTo(size.width), reason: '$size');
      expect(room.top, lessThanOrEqualTo(0), reason: '$size');
      expect(room.bottom, greaterThanOrEqualTo(size.height), reason: '$size');
      final Rect player = tester.getRect(find.byKey(const ValueKey('side-player')));
      expect(player.left, greaterThanOrEqualTo(0), reason: '$size');
      expect(player.right, lessThanOrEqualTo(size.width), reason: '$size');
      expect(find.text(s.place.name), findsWidgets);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    }
  });

  testWidgets('A checkpoint on an object or a witness resumes the side view in front of it', (tester) async {
    final Session s = noir(room: 1);
    s.cell = s.place.world.targets['torch']!;
    await resume(tester, s);
    expect(feet(tester, s), closeTo(stages['noir']!.rooms[1].spots['torch']!.x, 1));
    await tester.pumpWidget(const SizedBox());
    final Session depot = noir(room: 6, seen: ['threshold']);
    depot.cell = depot.place.world.targets['rose']!;
    await resume(tester, depot);
    final double rose = tester.getRect(find.byKey(const ValueKey('side-witness-rose'))).center.dx;
    final double player = tester.getRect(find.byKey(const ValueKey('side-player'))).center.dx;
    expect((rose - player).abs(), greaterThan(10 * backdrop(tester).width / 448), reason: 'the two figures stand apart');
  });

  testWidgets('A cold reload keeps the portrait side of Rose’s room and the direction of a free walk', (tester) async {
    final Session original = noir(room: 3, seen: ['door', 'uv', 'keepsake']);
    original
      ..cell = original.place.world.targets['keepsake']!
      ..held = 'uvLamp';
    expect(original.cell, original.place.world.targets['uv']);
    // Version 1 without a floor coordinate falls back to the last discovery on this tile.
    await resume(tester, Session.decode(stories, original.encode()));
    expect(feet(tester, original), greaterThan(280));
    await tester.pumpWidget(const SizedBox());
    final Session s = Session.decode(stories, original.encode());
    await resume(tester, s);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowLeft);
    await pumpUntil(tester, () => feet(tester, s) < 265);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowLeft);
    final double stop = feet(tester, s);
    final Session restored = Session.decode(stories, s.encode());
    await tester.pumpWidget(const SizedBox());
    await resume(tester, restored);
    expect(feet(tester, restored), closeTo(stop, .5));
    expect(restored.facing, 3);
    expect(restored.held, 'uvLamp');
  });

  testWidgets('The map stays readable during footsteps and a hunt, and reopens after the alarm', (tester) async {
    final Session s = noir(room: 1, seen: ['ticket', 'map', 'lieutenant', 'badge'], chase: true);
    await resume(tester, s);
    Future<void> checkMap({required bool byKey, required bool allowed}) async {
      if (byKey) {
        await tester.sendKeyEvent(LogicalKeyboardKey.keyM);
      } else {
        await tester.tap(find.byTooltip(strings.common.locations));
      }
      await tester.pump(const Duration(milliseconds: 350));
      await tester.pump(const Duration(milliseconds: 350));
      final Finder row = find.widgetWithText(ListTile, stories.first.rooms.first.name);
      expect(tester.widget<ListTile>(row).enabled, allowed);
      expect(find.text(strings.travel.danger), allowed ? findsNothing : findsOneWidget);
      await tester.tap(row);
      await tester.pump(const Duration(milliseconds: 350));
      if (!allowed) {
        expect(s.room, 1);
        await tester.tap(find.byTooltip(strings.common.close));
        await tester.pump(const Duration(milliseconds: 350));
      }
    }

    await pumpUntil(tester, () => find.text(strings.explore.footsteps).evaluate().isNotEmpty, step: const Duration(milliseconds: 250));
    await checkMap(byKey: true, allowed: false);
    await pumpUntil(tester, () => find.byKey(const ValueKey('side-prowler')).evaluate().isNotEmpty);
    await checkMap(byKey: false, allowed: false);
    s.settings(pursuit: false);
    await tester.pump();
    await checkMap(byKey: true, allowed: true);
    expect(s.room, 0);
  });

  /// The hotspot of an object, found by its name.
  Finder marker(String name) => find.bySemanticsLabel('$name\n${strings.guide.inspectTitle}');

  /// What is left in the lantern, as the gauge reads it out.
  String oil(WidgetTester tester) => tester.getSemantics(find.byKey(const ValueKey('side-lantern'))).value;

  testWidgets('Look around lists the nearby ticket without offering to walk to either end of the alley', (tester) async {
    final Session s = noir()..sideX = 226;
    await resume(tester, s);
    await tester.tap(find.byTooltip(strings.explore.observe));
    await tester.pumpAndSettle();
    expect(find.byType(ListTile), findsOneWidget);
    expect(find.byKey(const ValueKey('nearby-ticket')), findsOneWidget);
    expect(find.text(strings.explore.nothingNearby), findsNothing);
  });

  for (final AppLocale locale in AppLocale.values) {
    testWidgets('Look around explains an empty area without moving the player (${locale.languageTag})', (tester) async {
      LocaleSettings.setLocaleSync(locale);
      addTearDown(() => LocaleSettings.setLocaleSync(AppLocale.en));
      final Session s = Session((await tester.runAsync(loadStories))!)
        ..chase = false
        ..sideX = 20;
      await resume(tester, s, size: const Size(390, 844));
      await tester.sendKeyEvent(LogicalKeyboardKey.keyE);
      await tester.pumpAndSettle();
      expect(find.text(strings.explore.nothingNearby), findsOneWidget);
      expect(find.byType(ListTile), findsNothing);
      await tester.tap(find.byTooltip(strings.common.close));
      await tester.pumpAndSettle();
      expect(s.sideX, 20);
    });
  }

  testWidgets('In the dark, the lantern shows what it reaches, burns as the detective walks and fills under a lamp', (tester) async {
    final Session s = noir(room: 7, seen: ['rose']);
    await resume(tester, s);
    final Story story = stories.first;
    expect(find.byKey(const ValueKey('side-darkness')), findsOneWidget);
    expect(oil(tester), strings.explore.lanternLeft(percent: 100));
    // The jar is lit by the safelight; the caption at the far end is only a shape.
    expect(marker(story.discoveries['jar']!.name), findsOneWidget);
    expect(marker(story.discoveries['caption']!.name), findsNothing);
    await tester.tap(find.byTooltip(strings.explore.observe));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('nearby-caption')), findsNothing);
    expect(find.byKey(const ValueKey('nearby-jar')), findsOneWidget);
    await tester.tap(find.byTooltip(strings.common.close));
    await tester.pumpAndSettle();
    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowRight);
    await pumpUntil(tester, () => feet(tester, s) >= 231);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowRight);
    expect(s.seen, isNot(contains('caption')));
    await tester.tap(find.byTooltip(strings.explore.observe));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('nearby-caption')));
    await tester.pumpAndSettle();
    expect(s.seen, contains('caption'));
    expect(find.text(strings.staging.lines['noir_caption']!), findsOneWidget);
    await readSpeech(tester);
    expect(find.text(strings.explore.noted), findsOneWidget, reason: 'the account waits in the notebook');
    expect(find.byType(Dialog), findsNothing);
    await tester.pumpAndSettle();
    expect(marker(story.discoveries['caption']!.name), findsOneWidget, reason: 'the lantern now reaches it');
    expect(oil(tester), isNot(strings.explore.lanternLeft(percent: 100)), reason: 'walking in the dark burns oil');

    // Put out, the lantern stops burning; under the safelight it fills again.
    await tester.sendKeyEvent(LogicalKeyboardKey.keyF);
    await tester.pump();
    String lanternCaption() => tester.widget<Tooltip>(find.descendant(of: find.byKey(const ValueKey('side-lantern')), matching: find.byType(Tooltip))).message!;
    expect(lanternCaption(), '${oil(tester)}\n${strings.explore.lanternOn}');
    expect(marker(story.discoveries['caption']!.target), findsNothing, reason: 'extinguishing the lantern hides the name even within reach');
    expect(marker(strings.explore.inTheDark), findsOneWidget);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowLeft);
    await pumpUntil(tester, () => feet(tester, s) < 140, step: const Duration(milliseconds: 50));
    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowLeft);
    await pumpUntil(tester, () => oil(tester) == strings.explore.lanternLeft(percent: 100), reason: 'the safelight fills the lantern');
    await tester.tap(find.byKey(const ValueKey('side-lantern')));
    await tester.pump();
    expect(lanternCaption(), '${oil(tester)}\n${strings.explore.lanternOff}');
  });

  testWidgets('Hover identifies the prop before examining it, even with markers off', (tester) async {
    final Session s = noir(room: 3, seen: ['door'])..markers = false;
    s.cell = s.place.world.targets['shutters']!;
    await resume(tester, s);
    final String caption = '${s.story.discoveries['shutters']!.target}\n${strings.guide.inspectTitle}';
    final TestGesture mouse = await tester.createGesture(kind: ui.PointerDeviceKind.mouse);
    await mouse.addPointer();
    await mouse.moveTo(tester.getCenter(find.bySemanticsLabel(caption)));
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text(caption), findsNothing);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    expect(find.text(caption), findsOneWidget);
    expect(tester.getRect(find.text(caption)).overlaps(tester.getRect(find.byKey(const ValueKey('side-object-shutters')))), isFalse);
    expect(s.seen, isNot(contains('shutters')));
    await mouse.moveTo(Offset.zero);
    await tester.pumpAndSettle();
    expect(find.text(caption), findsNothing);
    await mouse.removePointer();
  });

  testWidgets('The breaker brings the light back to the landing', (tester) async {
    await resume(tester, noir(room: 4, seen: ['foot']));
    expect(find.byKey(const ValueKey('side-darkness')), findsOneWidget);
    expect(find.byKey(const ValueKey('side-lantern')), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await resume(tester, noir(room: 4, seen: ['foot', 'breaker']));
    expect(find.byKey(const ValueKey('side-darkness')), findsNothing);
    expect(find.byKey(const ValueKey('side-lantern')), findsNothing);
  });

  testWidgets('With the lantern out, the prowler paces the dark without finding the detective', (tester) async {
    final Session s = noir(room: 7, seen: ['rose', 'jar', 'caption', 'badge'], chase: true);
    await resume(tester, s);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowRight);
    await pumpUntil(tester, () => feet(tester, s) > 262, step: const Duration(milliseconds: 50));
    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowRight);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyF);
    await pumpUntil(tester, () => find.text(strings.explore.footsteps).evaluate().isNotEmpty, step: const Duration(milliseconds: 250), limit: 120);
    await pumpUntil(tester, () => find.byKey(const ValueKey('side-prowler')).evaluate().isNotEmpty, limit: 80);
    bool caught = false;
    await pumpUntil(tester, () {
      caught |= find.text(strings.explore.caught).evaluate().isNotEmpty;
      return find.text(strings.explore.passedBy).evaluate().isNotEmpty;
    }, limit: 300);
    expect(caught, isFalse);
  });

  testWidgets('The fifth ending and the sixth opening share the silent clearing', (tester) async {
    final s = Session(stories)
      ..chapter = 4
      ..unlocked = 4;
    await resume(tester, s, phase: Phase.closing);
    expect(find.byKey(const ValueKey('camp-embers')), findsOneWidget);
    for (int i = 0; i < 4; i++) {
      expect(find.descendant(of: find.byKey(ValueKey('seat-$i')), matching: find.byType(Transform)), findsWidgets);
    }
    for (final String label in [strings.endings.returnToRadio, strings.inquiry.returns[4][1], strings.common.proceed]) {
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
    }
    await tester.ensureVisible(find.text(strings.camp.callFriends));
    await tester.pumpAndSettle();
    await tester.tap(find.text(strings.camp.callFriends));
    await tester.pumpAndSettle();
    expect((s.chapter, s.phase), (5, Phase.opening));
    expect(find.byKey(const ValueKey('camp-embers')), findsOneWidget);
    final String before = s.encode();
    expect(find.text(strings.camp.enterStory['dawn']!), findsNothing);
    expect(strings.camp.goodbyes, hasLength(4));
    for (final (int i, String memory) in strings.camp.goodbyes.indexed) {
      final Finder friend = find.text(strings.camp.names[i]);
      await tester.ensureVisible(friend);
      await tester.pumpAndSettle();
      await tester.tap(friend);
      await tester.pumpAndSettle();
      expect(find.text(memory), findsOneWidget);
      await tester.tap(find.text(strings.common.proceed));
      await tester.pumpAndSettle();
      expect(s.encode(), before);
      expect(find.text(strings.camp.enterStory['dawn']!), findsOneWidget);
    }
  });

  testWidgets('On a short screen the radio choices follow the warning and can be reached with the keyboard', (tester) async {
    final s = Session(stories)
      ..chapter = 5
      ..unlocked = 5;
    await resume(tester, s, phase: Phase.choice, size: const Size(844, 390));
    final Finder answer = find.text(strings.endings.answer);
    expect(find.text(strings.endings.echoVoice.toUpperCase()), findsOneWidget);
    expect(find.text(s.story.transition.text), findsOneWidget);
    expect(answer, findsNothing);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(find.text(strings.endings.followHeadlights).hitTestable(), findsOneWidget);
    expect(s.phase, Phase.choice);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pumpAndSettle();
    expect(find.text(strings.endings.radioCall), findsOneWidget);
    expect(find.text(strings.endings.warning), findsOneWidget);
    expect(answer.hitTestable(), findsOneWidget);
    expect(s.phase, Phase.choice);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyE);
    await tester.pumpAndSettle();
    expect(s.phase, Phase.trapped);
  });

  testWidgets('The duel is played from the side in the room where the tale ends, the forest keeps its board', (tester) async {
    reduceMotion(tester);
    tester.view.devicePixelRatio = 1;
    for (final Size size in const [Size(1280, 720), Size(844, 390), Size(390, 844)]) {
      tester.view.physicalSize = size;
      for (final int chapter in [0, 1, 2, 3, 4]) {
        final Session s = Session(stories)
          ..chapter = chapter
          ..unlocked = chapter
          ..started = true
          ..sound = false
          ..phase = Phase.encounter;
        await tester.pumpWidget(GameApp(session: s, hasSave: true, stages: stages));
        await tester.ensureVisible(find.text('Return to the fire'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Return to the fire'));
        await tester.pumpAndSettle();
        expect(find.byKey(const ValueKey('duel-backdrop')), chapter == 2 ? findsNothing : findsOneWidget, reason: '$chapter at $size');
        if (chapter != 2) {
          final Rect arena = tester.getRect(find.byKey(const ValueKey('duel-backdrop')));
          final Rect player = tester.getRect(find.byKey(const ValueKey('duel-player')));
          final Rect foe = tester.getRect(find.byKey(const ValueKey('duel-foe')));
          expect(player.center.dx, lessThan(foe.center.dx), reason: 'the player faces the antagonist from the left');
          expect(arena.height, greaterThan(player.height * 1.5));
          expect(arena.left, lessThanOrEqualTo(.01));
          expect(arena.right, greaterThanOrEqualTo(size.width - .01));
          expect(foe.right, lessThanOrEqualTo(size.width));
          expect(player.left, greaterThanOrEqualTo(0));
          expect(player.bottom, lessThan(tester.getRect(find.text(s.encounter.controls.first).last).top));
        }
        final double before = chapter == 2 ? 0 : tester.getRect(find.byKey(const ValueKey('duel-player'))).left;
        expect(find.text(s.encounter.controls.first).last.hitTestable(), findsOneWidget, reason: '$chapter at $size');
        await tester.tap(find.text(s.encounter.controls.first).last);
        await tester.pumpAndSettle();
        if (chapter == 0) {
          expect(tester.getRect(find.byKey(const ValueKey('duel-player'))).left, greaterThan(before), reason: 'stepping forward');
        }
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox());
      }
    }
    tester.view.reset();
  });
}
