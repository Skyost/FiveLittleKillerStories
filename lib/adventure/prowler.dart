import 'dart:math' as math;

import 'package:five_little_killer_stories/adventure/stage.dart';

/// The lantern carried through dark side-view rooms. It burns while the
/// player walks in the dark and fills again under a lamp.
class Lantern {
  /// Seconds of walking in the dark that a full lantern lasts.
  static const double burnTime = 40;

  /// Seconds under a lamp that fill an empty lantern.
  static const double fillTime = 2.5;

  /// What is left, from empty to full.
  double oil = 1;

  /// Whether the flame is lit.
  bool lit = true;

  /// Whether the player has tried the switch, which retires its hint.
  bool tried = false;

  /// Whether the flame gives light.
  bool get shining => lit && oil > 0;

  /// Reach in room pixels, wavering by [walked] once the oil runs low.
  double reach(double walked) => 30 + 40 * oil - (oil < .2 ? 4 * (1 + math.sin(walked * .9)) : 0);

  /// Lights or puts out the flame.
  void toggle() {
    lit = !lit;
    tried = true;
  }

  /// Fills a full lantern again for a new tale.
  void refuel() {
    oil = 1;
    lit = true;
  }

  /// Burns [seconds] of walking. Returns whether the flame just went out.
  bool burn(double seconds) {
    final double before = oil;
    oil = math.max(0, oil - seconds / burnTime);
    return oil == 0 && before > 0;
  }

  /// Fills for [seconds] under a lamp.
  void fill(double seconds) => oil = math.min(1, oil + seconds / fillTime);
}

/// Phases of the prowler's visit to a side-view room.
enum Threat {
  /// Nobody comes.
  quiet,

  /// Footsteps behind a door, with dust falling and lamps trembling.
  steps,

  /// The prowler walks the room towards the player.
  hunting,

  /// The player is hidden: the prowler searches, then leaves.
  searching,
}

/// What happened during one [Prowler.advance], for the room to sound and show.
enum ProwlEvent {
  /// One more footstep behind the door, of parity [Prowler.footfall].
  footstep,

  /// The prowler comes through its door, hunting or searching.
  entered,

  /// The player left their hiding place under its eyes: the hunt resumes.
  sought,

  /// The prowler went back through its door.
  left,

  /// The prowler reached the player in the open.
  caught,
}

/// The killer who visits rooms without witnesses during an investigation:
/// footsteps first, then a figure through the farthest door that walks at
/// the player, searches the room when they hide, and leaves.
///
/// It knows nothing of Flutter. The room advances it frame by frame and
/// turns its events into sounds, warnings and a new position for a player
/// who was caught.
class Prowler {
  /// Draws the waits between visits from [fate].
  Prowler([math.Random? fate]) : _fate = fate ?? math.Random();

  final math.Random _fate;

  /// Current phase of the visit.
  Threat threat = Threat.quiet;

  /// Feet of the prowler along the room.
  double x = 0;

  /// Facing, 1 right or 3 left like the sprite rows.
  int facing = 3;

  /// Distance walked, which drives the walk cycle.
  double walked = 0;

  /// The door it comes through and leaves by.
  StageDoor? lair;

  /// Whether it watched the player slip into their hiding place.
  bool spotted = false;

  /// Parity of the last footstep heard behind the door.
  int footfall = 0;

  double _countdown = 0;
  double _inRoom = 0;
  StageSpot? _refuge;
  double _pause = 0;

  /// How far the handle has turned during the last second of footsteps.
  double get doorPressure => threat == Threat.steps ? (1 - _countdown).clamp(0, 1).toDouble() : 0;

  /// The searcher pauses to look behind one actual piece of furniture.
  bool get inspecting => threat == Threat.searching && _pause > 0;

  /// Whether the prowler is in the room.
  bool get present => threat == Threat.hunting || threat == Threat.searching;

  /// Seconds before the first visit to a room.
  int firstVisit() => 14 + _fate.nextInt(9);

  /// Seconds of calm after a visit.
  int rest() => 28 + _fate.nextInt(16);

  /// Footsteps start behind the door of [room] farthest from [player].
  void knock(StageRoom room, double player, {double escapeTime = 0}) {
    lair = room.doors.values.reduce((a, b) => (a.x - player).abs() >= (b.x - player).abs() ? a : b);
    _pause = 0;
    _refuge = null;
    threat = Threat.steps;
    _countdown = escapeTime > 4.5 ? escapeTime : 4.5;
  }

  /// Ends the visit.
  void leave() {
    threat = Threat.quiet;
    spotted = false;
  }

  /// The player slips into a hiding place at [player]. Returns whether the
  /// prowler saw it, in which case the hiding place is no use.
  bool watchHide(double player, {required bool exposed}) {
    final bool seen = threat == Threat.hunting && exposed && (x - player).abs() < 44 && (x < player) == (facing == 1);
    spotted = seen;
    if (threat == Threat.hunting && !seen) {
      threat = Threat.searching;
    }
    return seen;
  }

  /// Moves the visit on by [dt] seconds in [room], where the player stands
  /// at [player], [hidden] or not, and [exposed] when it can be seen from afar.
  List<ProwlEvent> advance(double dt, StageRoom room, {required double player, required bool hidden, required bool exposed}) {
    switch (threat) {
      case Threat.quiet:
        return const [];
      case Threat.steps:
        final List<ProwlEvent> events = [];
        final int before = (_countdown / .6).floor();
        _countdown -= dt;
        if ((_countdown / .6).floor() != before) {
          footfall = before % 2;
          events.add(ProwlEvent.footstep);
        }
        if (_countdown > 0) {
          return events;
        }
        x = room.threshold(lair!, 6);
        facing = x < player ? 1 : 3;
        _inRoom = 0;
        final List<StageSpot> nearby = room.hides.where((h) => (h.x - x).abs() < 166).toList();
        if (nearby.isNotEmpty) {
          _refuge = nearby[_fate.nextInt(nearby.length)];
        }
        threat = hidden ? Threat.searching : Threat.hunting;
        return [...events, ProwlEvent.entered];
      case Threat.hunting:
      case Threat.searching:
        _inRoom += dt;
        // It stops on the threshold to look around before it moves.
        if (_inRoom < .8) {
          return const [];
        }
        final List<ProwlEvent> events = [];
        if (threat == Threat.hunting && hidden && !spotted) {
          threat = Threat.searching;
        } else if (threat == Threat.searching && !hidden && _inRoom < 12) {
          threat = Threat.hunting;
          events.add(ProwlEvent.sought);
        }
        final bool leaving = _inRoom > 14 || threat == Threat.searching && _inRoom > 9;
        if (threat == Threat.searching && !leaving) {
          if (_pause > 0) {
            _pause -= dt;
            return events;
          }
          if (_refuge case final StageSpot refuge) {
            final double distance = refuge.x - x;
            if (distance.abs() <= 16) {
              facing = distance < 0 ? 3 : 1;
              _pause = .85;
              _refuge = null;
              return events;
            }
          }
        }
        // Hunting walks at the player when it can see them; otherwise it
        // sweeps the room, past the hiding place and back.
        final bool tracking = threat == Threat.hunting && (exposed || spotted && hidden || (x - player).abs() < 30);
        final double target = leaving
            ? room.threshold(lair!, -8)
            : tracking
            ? player
            : threat == Threat.hunting
            // Blind in the dark, it paces the room at random rather than at the player.
            ? room.width * (_inRoom % 8 < 4 ? .3 : .7)
            : _refuge?.x ?? (_inRoom % 6 < 3 ? player + 40 : player - 40).clamp(10, room.width - 10).toDouble();
        final double speed = tracking && !leaving ? 36 : 22;
        final double gap = target - x;
        if (gap.abs() > 1) {
          facing = gap > 0 ? 1 : 3;
          final double step = math.min(gap.abs(), speed * dt);
          x += gap.sign * step;
          walked += step;
        } else if (leaving) {
          return [...events, ProwlEvent.left];
        }
        if (threat == Threat.hunting && !leaving && (x - player).abs() < 10) {
          events.add(ProwlEvent.caught);
        }
        return events;
    }
  }

  /// Where a caught player comes to: by the door farthest from the prowler
  /// or, when every door is close to it, at the far end of the room, never
  /// in its path on its next visit.
  double wakeUpPlace(StageRoom room) {
    final List<double> doors = [for (final StageDoor door in room.doors.values) room.inside(door)]..sort((a, b) => (b - x).abs().compareTo((a - x).abs()));
    final double end = x < room.width / 2 ? room.width - 20.0 : 20;
    return room.walkable(doors.isNotEmpty && (doors.first - x).abs() > room.width / 3 ? doors.first : end);
  }
}
