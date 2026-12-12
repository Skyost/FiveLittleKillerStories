import 'dart:convert';

import 'package:five_little_killer_stories/adventure/confrontation.dart';
import 'package:five_little_killer_stories/adventure/mechanism.dart';
import 'package:five_little_killer_stories/adventure/session.dart';
import 'package:five_little_killer_stories/adventure/stage.dart';
import 'package:five_little_killer_stories/adventure/story.dart';
import 'package:five_little_killer_stories/ui/game_app.dart' show itemIcon;
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'walkthrough.dart';

// A full playthrough must work by walking through doors, including backtracking.
void _walkToRoom(Session s, int destination) {
  final prior = <int, int>{s.room: s.room};
  final queue = <int>[s.room];
  for (int i = 0; i < queue.length; i++) {
    final int at = queue[i];
    for (final int next in s.story.rooms[at].world.passages.keys.where(s.accessible)) {
      if (!prior.containsKey(next)) {
        prior[next] = at;
        queue.add(next);
      }
    }
  }
  expect(prior, contains(destination), reason: '${s.story.id}: ${s.room} to $destination');
  final path = <int>[];
  for (int room = destination; room != s.room; room = prior[room]!) {
    path.insert(0, room);
  }
  for (final room in path) {
    final int threshold = s.place.world.nearestThreshold(room, s.cell);
    s.stand(threshold);
    expect(s.passageAt(s.cell), room);
    expect(s.cross(room), isTrue);
    expect(s.place.world.open(s.cell), isTrue);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late List<Story> stories;
  setUpAll(() async {
    stories = await loadStories();
  });
  test('Every item the bag can hold has its own pixel icon', () async {
    for (final story in stories) {
      final Set<String> items = {
        for (final Discovery d in story.discoveries.values) ...[d.item, ...d.tools],
        for (final Recipe r in story.recipes) ...[...r.parts, r.result],
      }..remove('');
      for (final String item in items) {
        expect((await rootBundle.load(itemIcon(item))).lengthInBytes, greaterThan(80), reason: '${story.id}: $item');
      }
    }
  });
  test('Every bundled picture has a consumer in the shipped campaign', () async {
    final Map<String, Stage> stages = await loadStages();
    final Set<String> expected = {
      'assets/camp/clearing.png',
      'assets/camp/clearing-motion.png',
      'assets/camp/flame.png',
      'assets/camp/handoff.png',
      'assets/camp/freddy-bareheaded.png',
      'assets/figures/shadow.png',
      'assets/exploration/rooms/forest-floor.png',
      'assets/exploration/actors/blanc-camera.png',
      'assets/exploration/motion/gestures.png',
      'assets/exploration/motion/vignettes.png',
      'assets/exploration/motion/work.png',
      'assets/exploration/motion/firewood.png',
      'assets/exploration/motion/pickups.png',
    };
    for (final Story story in stories) {
      final Stage stage = stages[story.id]!;
      final String coverSheet = 'assets/exploration/covers/${story.id}.png';
      final ByteData cover = await rootBundle.load(coverSheet);
      expect((cover.getUint32(16), cover.getUint32(20)), (7 * 48, stage.hidingPlaces.length * 2 * 48), reason: 'two directional strips per shelter in ${story.id}');
      expected.addAll([
        coverSheet,
        'assets/exploration/actors/${story.id}.png',
        'assets/figures/${story.id}.png',
        'assets/figures/stand-${story.id}.png',
      ]);
      for (final StageRoom room in stage.rooms) {
        expected.add(room.image());
        for (final SceneryStrip strip in room.strips) {
          expect(expected.add(strip.asset), isTrue, reason: strip.name);
          final ByteData png = await rootBundle.load(strip.asset);
          expect((png.getUint32(16), png.getUint32(20)), (strip.bounds.width * strip.frames, strip.bounds.height), reason: strip.name);
          expect(strip.bounds.left, greaterThanOrEqualTo(0));
          expect(strip.bounds.top, greaterThanOrEqualTo(0));
          expect(strip.bounds.right, lessThanOrEqualTo(room.width));
          expect(strip.bounds.bottom, lessThanOrEqualTo(Stage.height));
          for (final String id in [strip.trigger, strip.after, strip.until].nonNulls) {
            expect(story.discoveries, contains(id), reason: strip.name);
          }
        }
        for (final String change in room.backdropsAfter.keys) {
          expected.add(room.image({change}));
        }
      }
      for (final Place place in story.rooms) {
        for (final Resident person in place.residents) {
          expected.add('assets/exploration/actors/${person.sprite}.png');
          if (story.discoveries.values.any((action) => person.speaksFor(action.id) && action.opensFieldNote)) {
            final String portrait = 'assets/portraits/${person.sprite}.png';
            expected.add(portrait);
            final ByteData png = await rootBundle.load(portrait);
            // IHDR stores the width and height in big-endian order.
            expect([png.getUint32(16), png.getUint32(20)], [6 * 48, 56], reason: portrait);
          }
        }
        for (final Discovery action in place.actions) {
          if (action.item.isNotEmpty) {
            expected.add(itemIcon(action.item));
          }
          final Puzzle? puzzle = action.puzzle;
          if (puzzle?.kind == PuzzleKind.mosaic) {
            expected.add('assets/puzzles/${puzzle!.image}.png');
          }
          if (puzzle?.kind == PuzzleKind.contact) {
            for (int i = 0; i < puzzle!.labels.length; i++) {
              expected.add('assets/puzzles/circus-proof-$i.png');
            }
          }
        }
      }
      for (final Recipe recipe in story.recipes) {
        expected.add(itemIcon(recipe.result));
      }
    }
    final AssetManifest manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
    final Set<String> pictures = manifest.listAssets().where((p) => p.startsWith('assets/') && p.endsWith('.png')).toSet();
    expect(pictures.difference(expected), isEmpty, reason: 'Unreferenced pictures');
    expect(expected.difference(pictures), isEmpty, reason: 'Missing pictures');
  });
  test('Every illustrated location, recording, and dependency exists in the bundle', () async {
    for (int section = 0; section < 3; section++) {
      expect((await rootBundle.load('assets/audio/comparison-$section.wav')).lengthInBytes, greaterThan(10000));
    }
    final Map<String, Stage> stages = await loadStages();
    for (final story in stories) {
      expect((await rootBundle.load('assets/audio/${story.id}.mp3')).lengthInBytes, greaterThan(10000));
      expect(story.rooms.length, story.id == 'dawn' ? 6 : 10);
      expect(story.discoveries.length, story.rooms.fold<int>(0, (n, r) => n + r.actions.length));
      for (int i = 0; i < story.rooms.length; i++) {
        final Place r = story.rooms[i];
        expect((await rootBundle.load(stages[story.id]!.rooms[i].image())).lengthInBytes, greaterThan(100));
        if (r.gate.isNotEmpty) {
          expect(story.discoveries, contains(r.gate));
        }
        for (final MapEntry<int, List<int>> passage in r.world.passages.entries) {
          expect(passage.value, isNotEmpty);
          for (final (int i, int cell) in passage.value.indexed) {
            expect(r.world.open(cell), isTrue);
            expect(r.world.path(r.world.spawn, cell), isNotEmpty);
            if (i > 0) {
              final int first = passage.value.first;
              expect(cell == first + i && cell ~/ r.world.width == first ~/ r.world.width || cell == first + i * r.world.width, isTrue, reason: '${r.name} / ${passage.key}');
            }
          }
          expect(story.rooms[passage.key].world.passages.containsKey(i), isTrue);
        }
        for (final Resident resident in r.residents) {
          expect(r.actions.any((a) => a.id == resident.action), isTrue);
          expect(r.world.targets, contains(resident.action));
        }
        for (final Discovery a in r.actions) {
          expect(story.discoveries.keys, containsAll(a.needs));
          final int target = r.world.targets[a.id]!;
          expect(r.world.open(target), isTrue);
          if (target != r.world.spawn) {
            expect(r.world.path(r.world.spawn, target), isNotEmpty, reason: a.id);
          }
        }
      }
      expect(story.discoveries.keys, containsAll(story.milestones.keys));
    }
  });
  for (final thorough in [false, true]) {
    test(
      thorough ? 'Six chapters from a blank save, all tools, every clue, five duels and both endings' : 'The main path carries the mystery without clues, keepsakes, cameos or optional conversations',
      () {
        Session s = Session(stories);
        for (int i = 0; i < stories.length; i++) {
          final Story story = stories[i];
          expect(s.phase, Phase.opening);
          s.begin();
          expect(s.chapter, i);
          s.travel(5);
          expect(s.room, 0);
          for (final String id in walks[i].split(' ')) {
            if (id.startsWith('&')) {
              final Recipe r = walkthroughRecipe(story, id);
              expect(s.bag, containsAll(r.parts));
              expect(s.combine(r.parts.first, r.parts.last), r.text);
              expect(s.bag, contains(r.result));
              expect(s.bag, isNot(contains(r.parts.first)));
              continue;
            }
            final Discovery a = story.discoveries[id]!;
            if (!thorough && (a.secret || a.cameo || a.clue)) {
              continue;
            }
            _walkToRoom(s, located(story, id));
            expect(s.place.actions, contains(a), reason: '${story.id}/$id');
            s.stand(s.place.world.targets[id]!);
            if (a.tools.isNotEmpty && !a.tools.contains(s.held)) {
              s.equip(a.tools.firstWhere(s.bag.contains));
            }
            expect(s.blocked(a), isEmpty, reason: '${story.id}/$id');
            if (a.puzzle case final Puzzle p) {
              expect(s.discover(a), isFalse);
              final m = Mechanism(p);
              expect(m.solved, isFalse, reason: id);
              for (final String ch in controlScripts[story.id]![id]!.split('')) {
                final int i = int.parse(ch, radix: 36);
                if (p.kind == PuzzleKind.interview && i >= p.labels.length) {
                  expect(m.canCompare, isTrue, reason: id);
                  exhibits[id]!.forEach(m.inspect);
                  expect(m.present(), isTrue, reason: id);
                }
                m.press(i);
              }
              expect(m.solved, isTrue, reason: '${story.id}/$id: ${m.values}, ${m.detail}, cell ${m.spot}');
            }
            expect(s.discover(a, solved: a.puzzle != null), isTrue);
            final String before = s.encode();
            s = Session.decode(stories, before);
            expect(s.encode(), before);
            if (s.phase == Phase.fireside) {
              expect(id, 'engineer');
              s.hearWitness(RadioWitness.freddy);
              s = Session.decode(stories, s.encode());
              expect(s.radioWitness, RadioWitness.freddy);
              s.resumeBroadcast();
            }
          }
          if (thorough) {
            expect(s.seen, story.discoveries.keys.where((id) => i < 5 || !['prompter', 'driver', 'bus'].contains(id)).toSet(), reason: story.id);
          } else {
            expect(s.clues, isEmpty);
            expect(s.asked, isEmpty);
            expect(s.cameos, isEmpty);
          }
          expect(s.beats, story.milestones.length - (i == 5 ? 1 : 0));
          if (i < 5) {
            expect(s.phase, Phase.encounter);
            final List<int> actions = switch (i) {
              0 => [0, 0, 1, 0, 1, 0, 0, 1, 0, 1, 0],
              1 => [2, 0, 0, 1, 2, 1, 2, 0, 0, 2, 0, 1, 2, 0],
              2 => woodWalk,
              3 => [1, 0, 2, 0, 2, 1, 2, 1, 0],
              _ => [2, 1, 0, 0, 2, 2],
            };
            for (final int action in actions) {
              s.playEncounter(action);
              final Session loaded = Session.decode(stories, s.encode());
              expect(loaded.encounter.checkpoint(), s.encounter.checkpoint());
              s = loaded;
            }
            final Confrontation c = s.encounter;
            expect(c.won, isTrue, reason: '${story.id} score ${c.score}, hiker ${c.hiker}, shadow ${c.shadow}, ${c.feedback}');
            s.endEncounter();
            expect(s.phase, Phase.closing);
            for (int moment = 1; moment <= 3; moment++) {
              s.next();
              s = Session.decode(stories, s.encode());
              expect(s.returnStep, moment);
              expect(s.phase, Phase.closing);
            }
            expect(s.insights, contains([Insight.four, Insight.fall, Insight.forgot, Insight.hidden, Insight.borrow][i]));
            s.next();
          }
        }
        expect(
          s.insights,
          containsAll([Insight.photo, Insight.rose, Insight.motive, Insight.four, Insight.fall, Insight.passenger, Insight.forgot, Insight.hidden, Insight.silence, Insight.borrow, Insight.seat]),
        );
        expect(s.memories.length, thorough ? 5 : 0);
        expect(s.phase, Phase.choice);
        s.answer(followRoad: false);
        expect(s.phase, Phase.trapped);
        s.retry();
        expect(s.phase, Phase.choice);
        s.answer(followRoad: true);
        expect(s.room, 5);
        expect(s.cameos, thorough ? chapterIds.take(5) : isEmpty);
        expect(s.present(s.place.residents.firstWhere((r) => r.curtainCall)), thorough);
        for (final id in [if (thorough) 'prompter', 'driver', 'bus']) {
          s.stand(s.place.world.targets[id]!);
          expect(s.discover(s.story.discoveries[id]!), isTrue);
        }
        expect(s.phase, Phase.survived);
        expect(s.won, isTrue);
        s.replay(1);
        expect(s.memories.length, thorough ? 5 : 0);
        expect(s.bag, isEmpty);
        expect(s.phase, Phase.opening);
      },
    );
  }

  test('An answer needs material testimony and a matching exhibit, including after a refusal', () {
    int count = 0;
    for (final story in stories) {
      for (final Discovery action in story.discoveries.values) {
        final Puzzle? p = action.puzzle;
        if (p == null || p.kind != PuzzleKind.interview) {
          continue;
        }
        count++;
        final m = Mechanism(p);
        final int answer = p.labels.length + p.answer.single;
        p.testimony.skip(1).forEach(m.press);
        m.inspect(p.exhibit!);
        expect(m.present(), isFalse);
        m.press(answer);
        expect(m.solved, isFalse);
        m.press(p.testimony.first);
        expect(m.canCompare, isTrue);
        m.inspect(p.exhibit!);
        if (p.samples.isNotEmpty) {
          expect(m.present(), isFalse);
          p.samples.forEach(m.inspect);
        }
        m.inspect((p.exhibit! + 1) % 3);
        expect(m.present(), isFalse);
        m.press(answer);
        expect(m.solved, isFalse);
        m.inspect(p.exhibit!);
        expect(m.present(), isTrue);
        m.press(p.labels.length + (p.answer.single + 1) % 3);
        expect(m.accepted, isFalse);
        m.press(answer);
        expect(m.solved, isFalse, reason: action.id);
        m.inspect(p.exhibit!);
        expect(m.present(), isTrue);
        m.press(answer);
        expect(m.solved, isTrue);
        m.reset();
        expect(m.heard, isEmpty);
        expect(m.inspected, isEmpty);
        expect(m.solved, isFalse);
      }
    }
    expect(count, 11);
  });

  test('Missed interviews block the next mechanism and remain reachable from an older save at the finale', () {
    for (final (int chapter, String witness, String interview, String mechanism) in const [
      (2, 'ferry', 'passenger', 'level'),
      (3, 'tailor', 'convoy', 'wagons'),
      (4, 'engineer', 'curfew', 'patch'),
    ]) {
      final Story story = stories[chapter];
      final Discovery reveal = story.discoveries[interview]!;
      final List<String> route = walks[chapter].split(' ');
      final s = Session(stories)
        ..unlocked = chapter
        ..replay(chapter)
        ..begin();
      s.seen.addAll(route.where((id) => !id.startsWith('&') && ![interview, mechanism, story.transition.id].contains(id)));
      s.crafted.addAll(route.where((id) => id.startsWith('&')).map((id) => id.substring(1)));
      s.travel(located(story, mechanism));
      s.stand(s.place.world.targets[mechanism]!);
      expect(s.blocked(story.discoveries[mechanism]!), reveal.hint);
      expect(s.discover(story.discoveries[mechanism]!, solved: true), isFalse);

      // Earlier versions let the player finish this mechanism without the interview.
      s.seen.add(mechanism);
      s.travel(story.finale);
      s.stand(s.place.world.targets[story.transition.id]!);
      if (story.transition.tools.isNotEmpty) {
        s.equip(story.transition.tools.first);
      }
      final Session old = Session.decode(stories, s.encode());
      expect(old.objective, story.milestones[interview]);
      expect(old.blocked(story.transition), reveal.hint);
      expect(old.discover(story.transition, solved: true), isFalse);
      _walkToRoom(old, located(story, witness));
      old.stand(old.place.world.targets[interview]!);
      expect(old.place.residents.singleWhere((r) => r.action == witness).followUps, contains(interview));
      expect(old.discover(reveal, solved: true), isTrue);
      _walkToRoom(old, story.finale);
      old.stand(old.place.world.targets[story.transition.id]!);
      expect(old.discover(story.transition, solved: true), isTrue);
      expect(Session.decode(stories, old.encode()).phase, Phase.encounter);
    }
  });

  test('Freddy’s clues and fireside questions outlast the tale, a reload and an older save', () {
    final s = Session(stories)
      ..startNewGame()
      ..begin()
      ..travel(1);
    final Discovery umbrella = s.story.discoveries['umbrella']!;
    s.stand(s.place.world.targets['umbrella']!);
    expect(s.discover(umbrella), isTrue);
    expect(s.clues, {'noir.umbrella'});
    expect(s.beats, 0, reason: 'a clue is never an objective');
    s
      ..unlocked = 1
      ..replay(1);
    expect(s.talks(3).map((t) => t.id), ['rain', 'umbrella']);
    expect(s.talks(0).map((t) => t.id), ['photo'], reason: 'the crockery question needs its clue');
    expect(s.talks(1), isEmpty, reason: 'the storyteller of the night is listened to, not questioned');
    s.ask(s.talks(3).last);
    expect(s.remarks.single.key, 'noir.umbrella');
    final Session reloaded = Session.decode(stories, s.encode());
    expect(reloaded.clues, s.clues);
    expect(reloaded.asked, s.asked);
    final Map<String, dynamic> older = jsonDecode(s.encode()) as Map<String, dynamic>
      ..remove('clues')
      ..remove('asked');
    final Session legacy = Session.decode(stories, jsonEncode(older));
    expect(legacy.clues, isEmpty);
    expect(legacy.talks(3).map((t) => t.id), ['rain']);
    legacy.ask(s.talks(3).last);
    expect(legacy.asked, isEmpty);
    older['asked'] = ['noir.umbrella'];
    expect(Session.decode(stories, jsonEncode(older)).remarks, isEmpty);
    final Map<String, dynamic> damaged = jsonDecode(s.encode()) as Map<String, dynamic>
      ..['clues'] = ['noir.umbrella', 'noir.nothing']
      ..['asked'] = ['noir.unknown'];
    expect(Session.decode(stories, jsonEncode(damaged)).clues, {'noir.umbrella'});
    expect(Session.decode(stories, jsonEncode(damaged)).asked, isEmpty);
    s.begin();
    expect(s.talks(3), isEmpty, reason: 'questions belong to the fire, not to the tale');
    s.startNewGame();
    expect(s.clues, isEmpty);
    expect(s.asked, isEmpty);
  });
  test('The prompter waits once in each tale, is remembered between tales and only comes to the road after all five', () {
    for (final Story story in stories) {
      final Set<String> required = {
        for (final Discovery d in story.discoveries.values) ...d.needs,
        for (final Place room in story.rooms) room.gate,
        ...story.milestones.keys,
      };
      final Resident prompter = story.rooms.expand((room) => room.residents).singleWhere((r) => r.sprite == 'prompter', orElse: () => throw StateError(story.id));
      expect(required, isNot(contains(prompter.action)), reason: '${story.id}: meeting the prompter stays optional');
      expect(story.discoveries[prompter.action]!.puzzle, isNull);
      expect(prompter.curtainCall, story.id == 'dawn');
      expect(story.cameo?.id, story.id == 'dawn' ? isNull : prompter.action);
    }
    final s = Session(stories)
      ..startNewGame()
      ..begin();
    final Resident finale = stories.last.rooms.last.residents.singleWhere((r) => r.curtainCall);
    expect(s.followedPrompter, isFalse);
    expect(s.present(finale), isFalse);
    final int junction = located(s.story, 'prompter');
    s.seen.add(s.story.rooms[junction].gate);
    s.travel(junction);
    s.stand(s.place.world.targets['prompter']!);
    expect(s.discover(s.story.discoveries['prompter']!), isTrue);
    expect(s.cameos, {'noir'});
    expect(s.clues, isEmpty, reason: 'the prompter is not a clue and does not change the ending');
    expect(s.beats, 0);
    final Session reloaded = Session.decode(stories, s.encode());
    expect(reloaded.cameos, {'noir'});
    final Map<String, dynamic> older = jsonDecode(s.encode()) as Map<String, dynamic>..remove('cameos');
    expect(Session.decode(stories, jsonEncode(older)).cameos, isEmpty);
    final Map<String, dynamic> damaged = jsonDecode(s.encode()) as Map<String, dynamic>..['cameos'] = ['noir', 'dawn', 'nowhere'];
    expect(Session.decode(stories, jsonEncode(damaged)).cameos, {'noir'});
    s
      ..unlocked = 5
      ..replay(1);
    expect(s.cameos, {'noir'}, reason: 'a meeting outlasts its tale');
    s.cameos.addAll(['stage', 'forest', 'circus']);
    expect(s.present(finale), isFalse);
    s.cameos.add('radio');
    expect(s.followedPrompter, isTrue);
    expect(s.present(finale), isTrue);
    s.startNewGame();
    expect(s.cameos, isEmpty);
  });
  test('Each tale hides three optional clues, and every fireside question has a friend who is not telling', () {
    for (final (int i, Story story) in stories.indexed) {
      final Set<String> required = {
        for (final Discovery d in story.discoveries.values) ...d.needs,
        for (final Place room in story.rooms) room.gate,
      };
      if (story.id == 'dawn') {
        expect(story.clues, isEmpty);
        continue;
      }
      expect(story.clues, hasLength(3), reason: story.id);
      for (final Discovery clue in story.clues) {
        expect(required, isNot(contains(clue.id)), reason: '${story.id}/${clue.id} must stay optional');
        expect(story.milestones.keys, isNot(contains(clue.id)));
      }
      for (final CampTalk talk in story.talks) {
        expect(talk.camper, inInclusiveRange(0, 4));
        expect(talk.camper, isNot(i + 1), reason: 'the next storyteller is listened to, not questioned');
        if (talk.clue.isNotEmpty) {
          expect(story.clues.map((c) => c.id), contains(talk.clue), reason: talk.key);
        }
      }
      expect(story.talks.isEmpty, story.id == 'radio', reason: 'no fire is lit again after the radio');
    }
    final s = Session(stories);
    expect(s.understood, isFalse);
    for (final Story story in stories) {
      s.clues.addAll(story.clues.map((c) => '${story.id}.${c.id}'));
    }
    expect(s.understood, isTrue);
  });
  test('Blanc answers for his alibi before the evidence, and the studio waits for the boy’s face', () {
    final s = Session(stories)
      ..startNewGame()
      ..begin();
    final Story noir = s.story;
    expect(noir.rooms.first.residents.firstWhere((r) => r.sprite == 'blanc').followUps, ['alibi', 'show']);
    expect(noir.discoveries['show']!.needs, contains('alibi'));
    expect(noir.discoveries['restore']!.needs, contains('camera'));
    expect(noir.recipes.map((r) => r.result), contains('wholeClassPhoto'));
    final int studio = noir.rooms.indexWhere((r) => r.actions.any((a) => a.id == 'camera'));
    s.seen.addAll(['phone', 'door', 'foot', 'breaker', 'negatives', 'threshold', 'rose', 'dispatch']);
    s.travel(studio);
    s.stand(s.place.world.targets['camera']!);
    expect(s.blocked(noir.discoveries['camera']!), contains('sailor collar'));
  });
  test('The landing leaves the choice of tool to the player even when it is in the bag', () {
    final s = Session(stories)
      ..startNewGame()
      ..begin();
    final Discovery breaker = s.story.discoveries['breaker']!;
    final Discovery latch = s.story.discoveries['latch']!;
    s.seen.addAll(['phone', 'door', 'foot']);
    s.travel(located(s.story, 'breaker'));
    expect(s.place.actions, contains(breaker));
    s.stand(s.place.world.targets['breaker']!);
    expect(s.blocked(breaker), breaker.hint);
    s.seen.addAll(['torch', 'cell', 'clip']);
    s.combine('emptyTorch', 'battery');
    s.equip('redPaperClip');
    expect(s.blocked(breaker), breaker.hint);
    s.equip('litTorch');
    expect(s.discover(breaker), isTrue);
    s.stand(s.place.world.targets['latch']!);
    expect(s.blocked(latch), latch.hint);
    expect(s.discover(latch), isFalse);
    s.equip('redPaperClip');
    expect(s.discover(latch), isTrue);
  });
  test('The theatre keepsake is optional and its magnet can be assembled before the ticket', () {
    for (final bool collectFlower in [false, true]) {
      final s = Session(stories)..unlocked = 1;
      s.replay(1);
      s.begin();
      for (final String token in walks[1].split(' ')) {
        if (!collectFlower && {'hem', 'mirror', '&magnetOnLace'}.contains(token)) {
          continue;
        }
        if (token.startsWith('&')) {
          final Recipe recipe = walkthroughRecipe(s.story, token);
          expect(s.combine(recipe.parts.last, recipe.parts.first), recipe.text);
          continue;
        }
        final Discovery a = s.story.discoveries[token]!;
        _walkToRoom(s, located(s.story, token));
        s.stand(s.place.world.targets[token]!);
        if (a.tools.isNotEmpty) {
          s.equip(a.tools.firstWhere(s.bag.contains));
        }
        expect(s.discover(a, solved: true), isTrue, reason: token);
      }
      expect(s.phase, Phase.encounter);
      expect(s.memories.contains('stage'), collectFlower);
    }
  });

  test('An old circus save can build, reload and use the viewer without recovering spent pieces', () {
    // At the railway before inventory puzzles were added. The player has the
    // negative and spoke to the photographer, but skipped the caravan mirror.
    const old =
        '{"version":1,"chapter":3,"unlocked":3,"room":9,"phase":"explore","seen":["coin","thread","photographer","song","wagons"],'
        '"crafted":["hangingSou"],"memories":["circus"],"held":"emileNegative"}';
    Session s = Session.decode(stories, old);
    expect(s.bag, containsAll(['hangingSou', 'emileNegative', 'glassLens']));
    expect(s.held, 'emileNegative');
    s.travel(1);
    s.stand(s.place.world.targets['diary']!);
    expect(s.discover(s.story.discoveries['diary']!), isTrue);
    final String before = s.encode();
    s.combine('emileNegative', 'hangingSou');
    expect(s.encode(), before);
    final RecordData invalid = jsonDecode(before) as RecordData;
    invalid['crafted'] = ['hangingSou', 'loadedViewer'];
    expect(Session.decode(stories, jsonEncode(invalid)).crafted, ['hangingSou']);

    // The film can be picked up before the empty viewer is put together.
    s.combine('glassLens', 'cardboardSleeve');
    s = Session.decode(stories, s.encode());
    expect(s.held, 'viewer');
    s.combine('emileNegative', s.held);
    s = Session.decode(stories, s.encode());
    expect(s.bag.toSet(), {'hangingSou', 'loadedViewer'});
    expect(s.held, 'loadedViewer');
    expect(s.memories, contains('circus'));
    s.travel(9);
    s.stand(s.place.world.targets['restore']!);
    expect(s.discover(s.story.discoveries['restore']!, solved: true), isTrue);
  });

  test('The studio accepts playback or the archive return, and both unlock the roof', () {
    for (final bool useCord in [false, true]) {
      // The old recording stays a complete solution with the optional
      // return lead still in pieces. The archive deck always keeps working.
      final s = Session(stories)..unlocked = 4;
      s.replay(4);
      s.begin();
      s.seen.addAll(['spool', 'tape', 'switch', 'manual', 'tune']);
      s.combine('lakeTape', 'emptyReel');
      if (useCord) {
        s.combine('plugAdapter', 'shortCord');
        expect(s.held, 'patchCord');
      }
      s.travel(4);
      s.stand(s.place.world.targets['mic']!);
      expect(s.discover(s.story.discoveries['mic']!), isTrue);
      expect(s.accessible(5), isTrue);
      expect(s.bag, contains('lakeReel'));
    }
  });

  test('Each antagonist can catch the player and restart at the confrontation', () {
    for (int i = 0; i < 5; i++) {
      final c = Confrontation(i);
      <List<int>>[
        [0, 0, 0],
        [0, 0],
        [0, 0, 0, 1, 1, 1],
        [0, 0],
        [0, 0],
      ][i].forEach(c.act);
      expect(c.caught, isTrue, reason: 'chapter $i at ${c.hiker}/${c.shadow}');
      c.reset();
      expect(c.caught, isFalse);
      expect(c.score, 0);
    }
  });
  test('Legacy and damaged duel checkpoints retain the investigation, and a failed attempt stays retryable', () {
    final s = Session(stories)
      ..unlocked = 1
      ..chapter = 1
      ..phase = Phase.encounter;
    s.seen.add('stub');
    final RecordData legacy = jsonDecode(s.encode()) as RecordData..remove('encounter');
    final Session restored = Session.decode(stories, jsonEncode(legacy));
    expect(restored.encounter.score, 0);
    expect(restored.seen, contains('stub'));
    restored.playEncounter(0);
    final Session practice = Session.decode(stories, restored.encode());
    expect(practice.encounter.caught, isFalse);
    expect(practice.encounter.turn, 0);
    expect(practice.encounter.feedback, isNotEmpty);
    practice.playEncounter(0);
    final Session failed = Session.decode(stories, practice.encode());
    expect(failed.encounter.caught, isTrue);
    expect(failed.encounter.feedback, practice.encounter.feedback);
    failed.retryEncounter();
    expect(Session.decode(stories, failed.encode()).encounter.caught, isFalse);
    final RecordData broken = jsonDecode(failed.encode()) as RecordData;
    (broken['encounter'] as RecordData)['phraseStep'] = 999;
    final Session recovered = Session.decode(stories, jsonEncode(broken));
    expect(recovered.phase, Phase.encounter);
    expect(recovered.seen, contains('stub'));
    expect(recovered.encounter.phraseStep, 0);
  });
  test('At every catch the three arcs reveal which ball is arriving and where to stand', () {
    final c = Confrontation(3);
    while (!c.won && !c.caught) {
      final List<CircusFlight> flights = List.generate(3, (ball) => Confrontation.circusFlight(ball, c.score.toDouble()));
      final CircusFlight falling = flights.singleWhere((arc) => arc.progress > .7);
      expect(falling.to, isNot(falling.from));
      c.act(falling.to);
    }
    expect(c.won, isTrue);
  });
  test('Locked routes, wrong items and unsupported saves cannot advance progress', () {
    final s = Session(stories)..begin();
    final Story noir = stories.first;
    s.travel(2);
    expect(s.room, 0);
    expect(s.discover(noir.discoveries['show']!, solved: true), isFalse);
    expect(s.discover(noir.discoveries['badge']!), isFalse);
    s.equip('blancBadge');
    expect(s.held, isEmpty);
    s.combine('emptyTorch', 'battery');
    expect(s.bag, isEmpty);
    final data = jsonDecode(s.encode()) as RecordData;
    data['version'] = 999;
    expect(() => Session.decode(stories, jsonEncode(data)), throwsFormatException);
  });
}
