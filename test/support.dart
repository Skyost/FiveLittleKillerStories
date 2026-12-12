import 'package:five_little_killer_stories/adventure/session.dart';
import 'package:five_little_killer_stories/adventure/stage.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show Text, ValueKey;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show Dialog;

/// Turns animations off for the rest of the test, as a player who asked for
/// reduced motion would, so scenes settle at once.
void reduceMotion(WidgetTester tester) {
  tester.platformDispatcher.accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(disableAnimations: true);
  addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
}

/// Plays in a window of [size] logical pixels until the end of the test.
void useWindow(WidgetTester tester, Size size) {
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = size;
  addTearDown(tester.view.reset);
}

/// Walks with the arrow keys until the object or witness is nearby.
Future<void> walkNear(WidgetTester tester, Session session, StageRoom room, String id) async {
  final String? sprite = session.place.residents.where((r) => r.speaksFor(id)).firstOrNull?.sprite;
  final double target = (sprite == null ? room.spots[id] : room.residents[sprite])!.x;
  double distance() => target - session.sideX!;
  if (distance().abs() <= 32) {
    return;
  }
  final LogicalKeyboardKey key = distance() < 0 ? LogicalKeyboardKey.arrowLeft : LogicalKeyboardKey.arrowRight;
  await tester.sendKeyDownEvent(key);
  for (int frame = 0; frame < 150 && distance().abs() > 32; frame++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
  await tester.sendKeyUpEvent(key);
  expect(session.sideX, closeTo(target, 32), reason: 'Walking to ${session.story.id}/$id');
}

/// Reads every speech bubble on screen to its end, tapping through the
/// pages, so that whatever follows the speech can appear. A bubble left
/// under a panel is out of reach and keeps its own pace.
Future<void> readSpeech(WidgetTester tester) async {
  final Finder bubble = find.byKey(const ValueKey('speech-bubble'));
  for (int page = 0; page < 40 && bubble.evaluate().isNotEmpty && find.byType(Dialog).evaluate().isEmpty; page++) {
    await tester.tap(bubble, warnIfMissed: false);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
  }
}

/// The speech bubble showing the first page of [speech].
Finder bubbleSaying(String speech) => find.descendant(
  of: find.byKey(const ValueKey('speech-bubble')),
  matching: find.byWidgetPredicate((widget) => widget is Text && (widget.data?.isNotEmpty ?? false) && speech.startsWith(widget.data!)),
);
