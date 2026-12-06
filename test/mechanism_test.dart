import 'package:five_little_killer_stories/adventure/mechanism.dart';
import 'package:five_little_killer_stories/adventure/story.dart';
import 'package:five_little_killer_stories/i18n/strings.g.dart';
import 'package:flutter_test/flutter_test.dart';

/// Captions of a device built for a test rather than read from the catalogue.
class _Captions with PuzzleText {
  _Captions(this.labels, this.positions);
  @override
  final String prompt = '';
  @override
  final List<String> labels;
  @override
  final List<String>? positions;
}

Puzzle puzzle(Map<String, Object> data) => Puzzle(data, _Captions((data['labels']! as List<String>), data['positions'] as List<String>?));

void main() {
  test('Points send the tram along a traced route and only the right order solves', () {
    final m = Mechanism(
      puzzle({
        'kind': 'rails',
        'labels': ['1', '2', '3', '4'],
        'start': [1],
        'grid': ['./---\\.', '#/2-B0.', '.|\\A-3E', 'S+C--1.'],
        'answer': [3, 1, 2],
      }),
    );
    expect(m.route.arrived, isTrue, reason: 'The untouched points already reach the depot.');
    expect(m.route.stops, [3]);
    expect(m.solved, isFalse);
    m.press(1);
    expect(m.route.arrived, isFalse);
    m
      ..press(1)
      ..press(0);
    expect(m.route.arrived, isTrue);
    expect(m.detail, contains('right order'));
    m.press(3);
    expect(m.route.stops, [3, 1, 2]);
    expect(m.solved, isTrue);
    expect(m.route.cells.first, 21);
  });

  test('Linked vanes turn their neighbours back a quarter', () {
    final m = Mechanism(
      puzzle({
        'kind': 'vanes',
        'labels': ['a', 'b', 'c'],
        'start': [0, 1, 3],
        'answer': [3, 0, 1],
      }),
    );
    m.press(1);
    expect(m.values, [3, 2, 2]);
    m.reset();
    for (final i in [2, 0, 0, 0, 2]) {
      expect(m.solved, isFalse);
      m.press(i);
    }
    expect(m.solved, isTrue);
  });

  test('A punched roll keeps one hole per beat and can be corrected', () {
    final m = Mechanism(
      puzzle({
        'kind': 'roll',
        'labels': ['Rain', 'Moon', 'Sun'],
        'answer': [1, 1, 0, 2],
      }),
    );
    expect(m.values, [-1, -1, -1, -1]);
    m
      ..press(0)
      ..press(1);
    expect(m.values.first, 1, reason: 'Punching another row moves the hole.');
    m.press(1);
    expect(m.values.first, -1, reason: 'Punching the same hole again closes it.');
    [1, 4, 6, 11].forEach(m.press);
    expect(m.solved, isTrue);
    m.press(12);
    expect(m.values, [1, 1, 0, 2], reason: 'Out of range presses are ignored.');
  });

  test('The siding reverses wagons and an empty track refuses to give one', () {
    final m = Mechanism(
      puzzle({
        'kind': 'shunt',
        'labels': ['Shunt into siding', 'Send to the terminus', 'Pull out of the siding'],
        'positions': ['Blue', 'Yellow', 'Red'],
        'start': [2, 1, 0],
        'answer': [1, 0, 2],
      }),
    );
    m.press(2);
    expect(m.detail, contains('empty'));
    m
      ..press(0)
      ..press(1)
      ..press(1);
    expect(m.line, isEmpty);
    expect(m.yard, [2]);
    expect(m.solved, isFalse);
    m.press(2);
    expect(m.values, [1, 0, 2]);
    expect(m.solved, isTrue);
    m.reset();
    expect(m.line, [2, 1, 0]);
    expect(m.yard, isEmpty);
  });
}
