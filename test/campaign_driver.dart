/// Plays the whole campaign through the on-screen controls, from the title
/// to the credits. Shared by the widget test and the on-device test.
library;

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
import 'walkthrough.dart';

/// Drives every chapter, puzzle, confrontation and ending of [stories], with
/// the tales of [stages] seen from the side.
Future<void> playCampaign(WidgetTester tester, List<Story> stories, {required Map<String, Stage> stages}) async {
  reduceMotion(tester);
  useWindow(tester, const Size(1280, 900));
  final s = Session(stories)..chase = false;
  final Set<String> spoken = {};
  String? lastSave;
  await tester.pumpWidget(
    GameApp(
      session: s,
      stages: stages,
      save: (s) async {
        lastSave = s.encode();
      },
    ),
  );
  Future<void> tap(Finder found) async {
    final Finder target = found.last;
    expect(target, findsOneWidget);
    await tester.ensureVisible(target);
    await tester.pumpAndSettle();
    await tester.tap(target);
    await tester.pumpAndSettle();
  }

  Future<void> button(String label) => tap(find.text(label).evaluate().isNotEmpty ? find.text(label) : find.byTooltip(label));
  Future<void> bag() => button('Bag · ${s.bag.length}');
  Future<void> observe(String id) async {
    await walkNear(tester, s, stages[s.story.id]!.rooms[s.room], id);
    await button('Look around');
    await tap(find.byKey(ValueKey('nearby-$id')));
    for (int tick = 0; tick < 90 && s.phase == Phase.explore && !s.seen.contains(id) && find.byType(Dialog).evaluate().isEmpty; tick++) {
      await tester.pump(const Duration(milliseconds: 90));
    }
    await tester.pump();
    // Finish the current speech before trying to interact again.
    await readSpeech(tester);
    await tester.pumpAndSettle();
  }

  await button('New game');
  await tester.tapAt(const Offset(640, 450));
  await tester.pumpAndSettle();
  for (int chapter = 0; chapter < 6; chapter++) {
    final Story story = stories[chapter];
    if (chapter < 5) {
      await button('Listen to ${story.who}');
    } else {
      await button('Freddy');
      await button('Continue');
    }
    await button(const ['Search the alley', 'Answer the call', 'Follow the trail markers', 'Approach the box office', 'Take the night shift', 'Go for help'][chapter]);
    final Finder sideRoom = find.byWidgetPredicate((w) => w is Image && w.image is AssetImage && (w.image as AssetImage).assetName.startsWith('assets/exploration/rooms/'));
    if (chapter < 5) {
      expect(sideRoom, findsOneWidget, reason: story.id);
    }
    for (final String id in walks[chapter].split(' ')) {
      if (id.startsWith('&')) {
        final Recipe recipe = walkthroughRecipe(story, id);
        await bag();
        await button('Combine');
        await button(story.itemName(recipe.parts.first));
        await button(story.itemName(recipe.parts.last));
        await button('Back to the place');
        expect(s.held, recipe.result);
        continue;
      }
      final Discovery a = story.discoveries[id]!;
      final int at = located(story, id);
      if (s.room != at) {
        await button('Places');
        await tap(find.descendant(of: find.byType(Dialog), matching: find.text(story.rooms[at].name)));
        expect(s.room, at);
      }
      if (a.tools.isNotEmpty && !a.tools.contains(s.held)) {
        await bag();
        await button(story.itemName(a.tools.firstWhere(s.bag.contains)));
        await button('Back to the place');
      }
      await observe(id);
      if (a.puzzle case final Puzzle p) {
        for (final String char in controlScripts[story.id]![id]!.split('')) {
          final int i = int.parse(char, radix: 36);
          if (p.kind == PuzzleKind.mosaic) {
            await tap(find.byKey(ValueKey('mosaic-$i')));
          } else if (const [PuzzleKind.rails, PuzzleKind.vanes, PuzzleKind.roll, PuzzleKind.shunt].contains(p.kind)) {
            await tap(find.byKey(ValueKey('control-$i')));
          } else if (p.kind == PuzzleKind.path) {
            await tap(find.byTooltip(p.labels[i]));
          } else if (p.kind == PuzzleKind.interview && i >= p.labels.length) {
            await button(strings.inquiry.cases[id]!.object);
            for (final int detail in exhibits[id]!) {
              await tap(find.byKey(ValueKey('detail-$detail')));
            }
            await button(strings.inquiry.show);
            await button(p.positions[i - p.labels.length]);
            expect(find.text(strings.inquiry.cases[id]!.closing), findsOneWidget);
            await button(strings.common.proceed);
          } else {
            await button(p.labels[i]);
          }
        }
        if (story.id == 'noir' && id == 'show') {
          expect(find.text(strings.inquiry.confession), findsNothing);
          await button(strings.inquiry.badge);
          expect(find.text(strings.inquiry.confession), findsOneWidget);
          await button(strings.common.proceed);
        }
        // A device closes on its own once set right, after a short success beat.
        await tester.pumpAndSettle();
        await readSpeech(tester);
        await tester.pumpAndSettle();
      }
      final String key = '${story.id}_$id';
      if (strings.staging.lines.containsKey(key)) {
        spoken.add(key);
        // Words alone are enough unless there is something to handle or keep.
        final bool account = a.item.isNotEmpty || a.clue || a.secret || key == 'noir_camera';
        expect(find.byType(Dialog), account ? findsOneWidget : findsNothing, reason: 'Field note after $key');
      }
      expect(s.seen, contains(id), reason: '${story.id}/$id');
      if (s.phase == Phase.fireside) {
        expect(find.text(strings.broadcast.interruption), findsOneWidget);
        await button(strings.broadcast.askBilly);
        expect(find.text(strings.broadcast.billy), findsOneWidget);
        await button('Back to the cutting lathe');
      } else if (id == 'threshold') {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
        await tester.pumpAndSettle();
        await button(chapter == 0 ? 'Join Rose' : 'Cross over');
        expect(s.place.gate, 'threshold');
      } else if (!a.finish && find.byType(Dialog).evaluate().isNotEmpty) {
        if (a.cameo) {
          expect(find.text('THE PROMPTER’S PAGE'), findsOneWidget, reason: 'the prompter shows his notebook after speaking');
        }
        await button('Continue');
        await readSpeech(tester);
      }
    }
    if (chapter < 5) {
      await button('Confrontation rules');
      expect(find.textContaining(story.transition.text), findsOneWidget);
      if (story.challenger case final Resident challenger) {
        expect(find.textContaining(challenger.greeting), findsOneWidget);
      }
      await button('Continue');
      final c = Confrontation(chapter);
      final List<int> moves = [
        [0, 0, 1, 0, 1, 0, 0, 1, 0, 1, 0],
        [2, 0, 0, 1, 2, 1, 2, 0, 0, 2, 0, 1, 2, 0],
        woodWalk,
        [1, 0, 2, 0, 2, 1, 2, 1, 0],
        [2, 1, 0, 0, 2, 2],
      ][chapter];
      for (final move in moves) {
        await button(c.controls[move]);
        c.act(move);
      }
      await button('See how the tale ends');
      await button(chapter == 4 ? strings.endings.returnToRadio : strings.camp.rejoinGroup);
      final List<String> exchange = strings.inquiry.returns[chapter];
      expect(find.text(exchange.first), findsOneWidget);
      // Pick the position on the print, the stair and the evidence to show Adrian.
      for (int i = 0; i < const [1, 5, 0, 1, 0][chapter]; i++) {
        await tester.sendKeyEvent(chapter == 3 ? LogicalKeyboardKey.arrowRight : LogicalKeyboardKey.arrowLeft);
        await tester.pumpAndSettle();
      }
      await button(exchange[1]);
      expect(find.text(exchange[2]), findsOneWidget);
      await button(strings.common.proceed);
      expect(find.text(exchange[3]), findsOneWidget);
      await button(chapter == 4 ? strings.camp.callFriends : strings.common.proceed);
    }
  }
  expect(spoken, strings.staging.lines.keys.toSet());
  expect(find.textContaining(stories.last.transition.text), findsOneWidget);
  await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
  await tester.pumpAndSettle();
  expect(find.textContaining('I heard you, Adrian'), findsOneWidget, reason: 'every clue was found on the way');
  await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
  await tester.pumpAndSettle();
  expect(s.phase, Phase.choice);
  await button('Tell the ending into the microphone');
  expect(s.phase, Phase.trapped);
  await button('Go back to the radio');
  await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
  await tester.pumpAndSettle();
  await button('Follow the headlights');
  expect(s.followedPrompter, isTrue);
  for (final id in ['prompter', 'driver', 'bus']) {
    await observe(id);
    if (id == 'prompter') {
      // He speaks in a bubble, then hands over the last page of his notebook.
      expect(find.text(s.story.discoveries['prompter']!.text), findsOneWidget, reason: 'the last page of his notebook');
      await button('Continue');
    }
  }
  expect(s.phase, Phase.survived);
  expect(find.textContaining('five reflections'), findsOneWidget);
  expect(find.textContaining('a single first name'), findsOneWidget);
  expect(Session.decode(stories, lastSave!).won, isTrue);
  await button('Credits');
  expect(find.textContaining('Skyost'), findsOneWidget);
}
