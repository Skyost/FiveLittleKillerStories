import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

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
