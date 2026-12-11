import 'package:five_little_killer_stories/adventure/session.dart';
import 'package:five_little_killer_stories/adventure/stage.dart';
import 'package:five_little_killer_stories/adventure/story.dart';
import 'package:five_little_killer_stories/i18n/strings.g.dart';
import 'package:five_little_killer_stories/platform/campaign_store.dart';
import 'package:five_little_killer_stories/platform/soundscape.dart';
import 'package:five_little_killer_stories/ui/game_app.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  LocaleSettings.setLocaleSync(AppLocale.en);
  testWidgets('Native camp, walking, sound, loot and persistent resume', (tester) async {
    final List<Story> stories = await loadStories();
    final s = Session(stories)..chase = false;
    final store = CampaignStore(key: 'bluestock.device-test');
    final audio = Soundscape();
    await tester.pumpWidget(GameApp(stages: await loadStages(), session: s, save: store.save, audio: audio));
    await tester.pump(const Duration(milliseconds: 500));
    Future<void> tap(String caption) async {
      final Finder target = (find.text(caption).evaluate().isEmpty ? find.byTooltip(caption) : find.text(caption)).last;
      await tester.ensureVisible(target);
      await tester.tap(target);
      await tester.pump(const Duration(milliseconds: 420));
    }

    await tap('New game');
    await tap('Skip the prologue');
    await tap('Next person');
    for (int tick = 0; tick < 45 && find.text('Billy').evaluate().isEmpty; tick++) {
      await tester.pump(const Duration(milliseconds: 125));
    }
    expect(find.text('Billy'), findsOneWidget);
    await tap('Join Freddy');
    for (int tick = 0; tick < 45 && find.text('Listen to Freddy').evaluate().isEmpty; tick++) {
      await tester.pump(const Duration(milliseconds: 125));
    }
    await tap('Listen to Freddy');
    await tap('Take the hat');
    await audio.select('noir');
    expect(audio.failure, isEmpty);
    await tap('Places');
    await tap('Detective’s office');
    expect(s.room, 1);
    await tap('Hide');
    final Finder hiding = find.byWidgetPredicate((w) => w is Image && w.image is AssetImage && (w.image as AssetImage).assetName == 'assets/exploration/covers/noir.png');
    expect(hiding, findsOneWidget);
    await tap('Come out of hiding');
    await tester.pump(const Duration(milliseconds: 600));
    expect(hiding, findsNothing);
    await audio.cue('finding');
    expect(audio.effectFailure, isEmpty);
    await audio.cue('telephone');
    expect(audio.effectFailure, isEmpty);
    await tap('Look around');
    for (int step = 0; step < s.place.actions.length && find.text('The empty torch').evaluate().isEmpty; step++) {
      await tap('Search further right');
      // The room advances by at most 100 ms per frame, even after a long pause.
      // Let the detective finish walking before opening the panel again.
      for (int frame = 0; frame < 32; frame++) {
        await tester.pump(const Duration(milliseconds: 80));
      }
      await tap('Look around');
    }
    await tap('The empty torch');
    for (int i = 0; i < 80 && s.held.isEmpty; i++) {
      await tester.pump(const Duration(milliseconds: 120));
    }
    expect(s.held, 'emptyTorch');
    await tester.pump(const Duration(milliseconds: 420));
    expect(find.text('Continue'), findsNothing);
    expect(find.text(s.story.discoveries['torch']!.text), findsOneWidget);
    await store.save(s);
    final (Session, bool) restored = await store.open(stories);
    expect(restored.$2, isTrue);
    expect(restored.$1.cell, s.cell);
    expect(restored.$1.held, 'emptyTorch');
    expect(restored.$1.room, 1);
    await tap('Bag · 1');
    expect(find.text('Empty torch'), findsWidgets);
    await audio.select(null);
    await tester.pumpWidget(const SizedBox.shrink());
    await audio.dispose();
  });
}
