import 'package:five_little_killer_stories/adventure/session.dart';
import 'package:five_little_killer_stories/adventure/story.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late List<Story> stories;
  setUpAll(() async {
    stories = await loadStories();
  });

  test('Every tile across an unlocked doorway leads into the room', () {
    final s = Session(stories)..begin();
    expect(s.passageAt(140), isNull);
    for (final int cell in [247, 248]) {
      s.travel(0);
      s.stand(cell);
      expect(s.passageAt(cell), 1);
      expect(s.cross(1), isTrue);
      expect(s.passageAt(s.cell), isNull);
    }
    expect(s.passageAt(246), isNull);
    expect(s.passageAt(249), isNull);
  });
}
