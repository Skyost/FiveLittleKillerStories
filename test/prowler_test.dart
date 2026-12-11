import 'dart:math' as math;

import 'package:five_little_killer_stories/adventure/prowler.dart';
import 'package:five_little_killer_stories/adventure/stage.dart';
import 'package:flutter_test/flutter_test.dart';

/// A room with a back door on the left and an opening in the right wall.
final StageRoom hall = StageRoom({
  'width': 400,
  'backdrop': 'hall',
  'spawn': 200,
  'doors': {
    '1': {'x': 60},
    '2': {'x': 396, 'kind': 'edge'},
  },
});

/// Advances [prowler] for [seconds] in small frames and gathers its events.
List<ProwlEvent> play(Prowler prowler, double seconds, {required double player, bool hidden = false, bool exposed = true}) => [
  for (int frame = 0; frame < seconds * 20; frame++) ...prowler.advance(.05, hall, player: player, hidden: hidden, exposed: exposed),
];

void main() {
  test('A lantern burns out in forty seconds of walking and fills under a lamp', () {
    final lantern = Lantern();
    expect(lantern.burn(20), isFalse);
    expect(lantern.oil, closeTo(.5, 1e-9));
    expect(lantern.burn(30), isTrue, reason: 'the flame goes out once');
    expect(lantern.burn(1), isFalse);
    expect(lantern.shining, isFalse);
    lantern.fill(1.25);
    expect(lantern.oil, closeTo(.5, 1e-9));
    lantern.toggle();
    expect((lantern.lit, lantern.tried), (false, true));
    lantern.refuel();
    expect((lantern.oil, lantern.lit, lantern.tried), (1.0, true, true));
  });

  test('Doors, openings and lamps of a side-view room', () {
    expect(hall.outward(hall.doors[1]!), 0);
    expect(hall.outward(hall.doors[2]!), 1);
    expect(hall.inside(hall.doors[2]!), 378);
    expect(hall.threshold(hall.doors[2]!, -8), 408);
    expect(hall.threshold(hall.doors[1]!, 6), 60);
    expect(hall.walkable(2), 10);
  });

  test('A long route out of an exposed room extends the warning', () {
    final prowler = Prowler()..knock(hall, 60, escapeTime: 7);
    expect(play(prowler, 6, player: 60), isNot(contains(ProwlEvent.entered)));
    expect(play(prowler, 1.1, player: 60), contains(ProwlEvent.entered));
  });

  test('The handle turns just before entry and the search stops at a real hiding place', () {
    final StageRoom bedroom = StageRoom({
      'width': 400,
      'backdrop': 'bedroom',
      'spawn': 200,
      'doors': {
        '1': {'x': 60},
      },
      'hides': [
        [105, 0, 40],
      ],
    });
    final prowler = Prowler(math.Random(1))..knock(bedroom, 350);
    void step() => prowler.advance(.05, bedroom, player: 350, hidden: true, exposed: false);
    expect(prowler.doorPressure, 0);
    for (int i = 0; i < 80; i++) {
      step();
    }
    expect(prowler.doorPressure, closeTo(.5, .001));
    for (int i = 0; i < 80 && !prowler.inspecting; i++) {
      step();
    }
    expect(prowler.inspecting, isTrue);
    expect(prowler.doorPressure, 0);
    final double pause = prowler.x;
    expect(pause, closeTo(bedroom.hides.single.x, 16));
    for (int i = 0; i < 10; i++) {
      step();
    }
    expect(prowler.x, pause);
    for (int i = 0; i < 15; i++) {
      step();
    }
    expect(prowler.x, greaterThan(pause));
  });

  test('The prowler knocks at the farthest door, comes in and catches a player in the open', () {
    final prowler = Prowler(math.Random(1));
    prowler.knock(hall, 350);
    expect(prowler.lair, hall.doors[1], reason: 'the back door is the farthest from the player');
    final List<ProwlEvent> knocking = play(prowler, 4.6, player: 350);
    expect(knocking.where((e) => e == ProwlEvent.footstep), isNotEmpty);
    expect(knocking.last, ProwlEvent.entered);
    expect((prowler.threat, prowler.x, prowler.facing), (Threat.hunting, 60.0, 1));
    expect(play(prowler, 12, player: 350), contains(ProwlEvent.caught));
    expect(prowler.wakeUpPlace(hall), 60, reason: 'the player comes to by the back door, far behind the prowler');
  });

  test('A hidden player is searched for, then left alone, unless the prowler saw them hide', () {
    final prowler = Prowler(math.Random(1))..knock(hall, 350);
    play(prowler, 4.6, player: 350);
    expect(prowler.watchHide(350, exposed: true), isFalse, reason: 'it is still far away');
    expect(prowler.threat, Threat.searching);
    final List<ProwlEvent> search = play(prowler, 20, player: 350, hidden: true);
    expect(search, isNot(contains(ProwlEvent.caught)));
    expect(search.last, ProwlEvent.left);

    final watcher = Prowler(math.Random(1))..knock(hall, 350);
    play(watcher, 4.6, player: 350);
    play(watcher, 6, player: 350);
    watcher.facing = 1;
    expect(watcher.watchHide(watcher.x + 20, exposed: true), isTrue);
    expect(play(watcher, 4, player: watcher.x + 20, hidden: true), contains(ProwlEvent.caught));
  });
}
