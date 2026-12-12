import 'dart:math' as math;

import 'package:five_little_killer_stories/adventure/story.dart';
import 'package:five_little_killer_stories/i18n/strings.g.dart';
import 'package:flutter/foundation.dart';

/// A player's reversible attempt at a device, independent of the UI.
class Mechanism {
  /// Resets the apparatus to its authored starting position.
  Mechanism(this.puzzle) {
    reset();
  }

  /// The device being manipulated.
  final Puzzle puzzle;

  /// Current sequence, dial positions, lighting, or mask positions.
  late List<int> values;

  /// Preset currently heard in the receiver.
  int station = -1;

  /// Current trail position, flattened by row.
  int spot = 0;

  /// Number of visited waypoints in the correct order.
  int passed = 0;

  /// Immediate feedback, including visible sound cues.
  String detail = '';

  /// Lines of testimony already heard in this attempt.
  final Set<int> heard = {};

  /// Parts of the exhibit inspected in this conversation.
  final Set<int> inspected = {};

  /// Detail currently under the player's finger.
  int? selected;

  /// Whether this witness has recognised the evidence.
  bool accepted = false;

  /// Has the player heard the specific facts needed to challenge this account?
  bool get canCompare => puzzle.kind == PuzzleKind.interview && heard.containsAll(puzzle.testimony);

  /// Examines a detail without submitting a conclusion.
  void inspect(int index) {
    if (canCompare && !solved && index >= 0 && index < 3) {
      selected = index;
      inspected.add(index);
      accepted = false;
      values.clear();
    }
  }

  /// Offers the chosen detail. Changing it invalidates a previous deduction.
  bool present() {
    if (solved || !canCompare || selected == null) {
      return false;
    }
    accepted = selected == puzzle.exhibit && inspected.containsAll(puzzle.samples);
    return accepted;
  }

  /// Wagons still waiting on the incoming line, the first one at the points.
  final List<int> line = [];

  /// Wagons parked on the siding, the last one nearest the points.
  final List<int> yard = [];

  /// The route a tram or a signal takes through the current points.
  ///
  /// It starts at `S`, heading in the direction given by the first value of
  /// [Puzzle.start], and stops at the terminus `E`, at a buffer, off the
  /// plan or when it would loop. `-` and `|` carry straight on in their own
  /// axis only, `+` and lettered stations in both, `/` and `\` always turn,
  /// and the digit `n` is a set of points turning like `/` or `\` depending
  /// on `values[n]`.
  Itinerary get route {
    final List<String> rows = puzzle.grid;
    final int width = rows.first.length;
    int at = rows.join().indexOf('S');
    int heading = puzzle.start.firstOrNull ?? 1;
    final List<int> cells = [at];
    final List<int> stops = [];
    final Set<int> been = {};
    while (true) {
      final int x = at % width + const [0, 1, 0, -1][heading];
      final int y = at ~/ width + const [-1, 0, 1, 0][heading];
      if (x < 0 || x >= width || y < 0 || y >= rows.length || !been.add((y * width + x) * 4 + heading)) {
        return Itinerary(cells, stops, arrived: false);
      }
      at = y * width + x;
      final String mark = rows[y][x];
      if (mark == '.' || mark == '#' || mark == '-' && heading.isEven || mark == '|' && heading.isOdd) {
        return Itinerary(cells, stops, arrived: false, stopped: at);
      }
      cells.add(at);
      if (mark == 'E') {
        return Itinerary(cells, stops, arrived: true);
      }
      if ('ABCD'.contains(mark)) {
        stops.add('ABCD'.indexOf(mark) + 1);
      }
      final int points = int.tryParse(mark) ?? -1;
      final bool slash = mark == '/' || points >= 0 && values[points] == 0;
      if (slash || mark == '\\' || points >= 0) {
        heading = slash ? const [1, 0, 3, 2][heading] : const [3, 2, 1, 0][heading];
      }
    }
  }

  /// Whether the current configuration solves the device.
  bool get solved => switch (puzzle.kind) {
    PuzzleKind.path => tile(spot) == 'E' && passed == puzzle.answer.length,
    PuzzleKind.measure => values.first == puzzle.answer.first,
    PuzzleKind.interview => accepted && canCompare && listEquals(values, puzzle.answer),
    PuzzleKind.rails => route.arrived && listEquals(route.stops, puzzle.answer),
    _ => listEquals(values, puzzle.answer),
  };

  /// Restores the device after an experiment.
  void reset() {
    values = switch (puzzle.kind) {
      PuzzleKind.dials || PuzzleKind.coupled => List.filled(puzzle.labels.length, 0),
      PuzzleKind.measure => [0, 0],
      PuzzleKind.sequence || PuzzleKind.path || PuzzleKind.interview || PuzzleKind.shunt => <int>[],
      PuzzleKind.rails => List.filled(puzzle.labels.length, 0),
      PuzzleKind.roll => List.filled(puzzle.answer.length, -1),
      _ => [...puzzle.start],
    };
    station = -1;
    heard.clear();
    inspected.clear();
    selected = null;
    accepted = false;
    line
      ..clear()
      ..addAll(puzzle.kind == PuzzleKind.shunt ? puzzle.start : const []);
    yard.clear();
    passed = 0;
    detail = '';
    if (puzzle.kind == PuzzleKind.path) {
      spot = puzzle.grid.join().indexOf('S');
    }
  }

  /// Symbol on the trail.
  String tile(int at) => puzzle.grid[at ~/ puzzle.grid.first.length][at % puzzle.grid.first.length];

  /// Applies a control once.
  void press(int index) {
    final int controls = switch (puzzle.kind) {
      PuzzleKind.interview => puzzle.labels.length + puzzle.positions.length,
      PuzzleKind.roll => puzzle.labels.length * puzzle.answer.length,
      _ => puzzle.labels.length,
    };
    if (index < 0 || index >= controls) {
      return;
    }
    detail = '';
    switch (puzzle.kind) {
      case PuzzleKind.receiver:
        if (index < puzzle.grid.length) {
          station = index;
          values.clear();
        } else if (station >= 0) {
          values = [station];
        }
      case PuzzleKind.contact:
      case PuzzleKind.sequence:
        if (values.length == puzzle.answer.length) {
          values.clear();
        }
        values.add(index);
      case PuzzleKind.dials:
      case PuzzleKind.coupled:
        values[index] = (values[index] + 1) % puzzle.positions.length;
        if (puzzle.kind == PuzzleKind.coupled && index + 1 < values.length) {
          values[index + 1] = (values[index + 1] + 1) % puzzle.positions.length;
        }
      case PuzzleKind.lights:
        for (int i = 0; i < values.length; i++) {
          if ((i - index).abs() <= 1) {
            values[i] = 1 - values[i];
          }
        }
      case PuzzleKind.carousel:
        if (index == 0) {
          values.add(values.removeAt(0));
        } else {
          final int first = values[0];
          values[0] = values[1];
          values[1] = first;
        }
      case PuzzleKind.vanes:
        // A rod links the vanes: each neighbour turns back a quarter.
        for (int i = index - 1; i <= index + 1; i++) {
          if (i >= 0 && i < values.length) {
            values[i] = (values[i] + (i == index ? 1 : 3)) % 4;
          }
        }
      case PuzzleKind.rails:
        values[index] = 1 - values[index];
        final Itinerary next = route;
        if (next.arrived && !solved) {
          detail = strings.device.wrongRoute;
        }
      case PuzzleKind.roll:
        final int column = index ~/ puzzle.labels.length;
        final int row = index % puzzle.labels.length;
        values[column] = values[column] == row ? -1 : row;
      case PuzzleKind.shunt:
        final List<int> from = index == 2 ? yard : line;
        if (from.isEmpty) {
          detail = index == 2 ? strings.device.emptySiding : strings.device.emptyEntrance;
          return;
        }
        final int wagon = index == 2 ? from.removeLast() : from.removeAt(0);
        (index == 0 ? yard : values).add(wagon);
      case PuzzleKind.interview:
        if (index < puzzle.labels.length) {
          heard.add(index);
          detail = puzzle.replies[index];
        } else if (accepted && !solved) {
          values = [index - puzzle.labels.length];
          if (!solved) {
            // The witness objects. Reconsider the evidence before trying again.
            accepted = false;
            selected = null;
          }
        }
      case PuzzleKind.measure:
        if (index < 2) {
          values[index] = puzzle.start[index];
        } else if (index < 4) {
          values[index - 2] = 0;
        } else {
          final int source = index - 4;
          final int destination = 1 - source;
          final int amount = math.min(values[source], puzzle.start[destination] - values[destination]);
          values[source] -= amount;
          values[destination] += amount;
        }
      case PuzzleKind.mosaic:
        final int hole = values.indexOf(0);
        if ((index % 3 - hole % 3).abs() + (index ~/ 3 - hole ~/ 3).abs() == 1) {
          values[hole] = values[index];
          values[index] = 0;
        } else {
          detail = strings.device.tileBlocked;
        }
      case PuzzleKind.path:
        _move(index);
    }
  }

  void _move(int direction) {
    final int width = puzzle.grid.first.length;
    final int x = spot % width + [0, 1, 0, -1][direction];
    final int y = spot ~/ width + [-1, 0, 1, 0][direction];
    if (x < 0 || x >= width || y < 0 || y >= puzzle.grid.length || puzzle.grid[y][x] == '#') {
      detail = strings.device.pathBlocked;
      return;
    }
    final int next = y * width + x;
    final String mark = tile(next);
    if ('ABC'.contains(mark)) {
      final int waypoint = 'ABC'.indexOf(mark) + 1;
      if (passed < puzzle.answer.length && puzzle.answer[passed] == waypoint) {
        passed++;
        detail = strings.device.landmark(mark: mark);
      } else if (!puzzle.answer.take(passed).contains(waypoint)) {
        reset();
        detail = strings.device.falseTrail;
        return;
      }
    }
    spot = next;
    if (mark == 'E' && !solved) {
      detail = strings.device.missingLandmark;
    }
  }
}

/// Where a tram or a signal goes through a set of points.
@immutable
class Itinerary {
  /// Records a traced journey.
  const Itinerary(this.cells, this.stops, {required this.arrived, this.stopped});

  /// Flattened plan positions crossed, from the start.
  final List<int> cells;

  /// Stations passed, numbered from 1 for `A`, in order.
  final List<int> stops;

  /// Whether the journey reaches the terminus.
  final bool arrived;

  /// The position where the journey left the track, if it did.
  final int? stopped;
}
