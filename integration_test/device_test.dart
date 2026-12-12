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

import '../test/support.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  LocaleSettings.setLocaleSync(AppLocale.en);
  testWidgets('Native camp, walking, sound, loot and persistent resume', (tester) async {
    final List<Story> stories = await loadStories();
    final s = Session(stories)..chase = false;
    final store = CampaignStore(key: 'bluestock.device-test');
    final audio = Soundscape();
    final Map<String, Stage> stages = await loadStages();
    await tester.pumpWidget(GameApp(stages: stages, session: s, save: store.save, audio: audio));
    await tester.pump(const Duration(milliseconds: 500));
    Future<void> tap(String caption) async {
      final Finder target = (find.text(caption).evaluate().isEmpty ? find.byTooltip(caption) : find.text(caption)).last;
      await tester.ensureVisible(target);
      await tester.tap(target);
      await tester.pump(const Duration(milliseconds: 420));
    }

    await tap('New game');
    await tap('Skip the prologue');
    await tap('Join Billy');
    for (int tick = 0; tick < 45 && find.text('Billy').evaluate().isEmpty; tick++) {
      await tester.pump(const Duration(milliseconds: 125));
    }
    expect(find.text('Billy'), findsOneWidget);
    await tap('Join Freddy');
    for (int tick = 0; tick < 45 && find.text('Listen to Freddy').evaluate().isEmpty; tick++) {
      await tester.pump(const Duration(milliseconds: 125));
    }
    await tap('Listen to Freddy');
    await tap('Search the alley');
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
    await audio.cue('brakes');
    expect(audio.effectFailure, isEmpty);
    for (final effect in ['replay-step', 'shutter', 'receiver', 'applause', 'board', 'bell', 'spin', 'far-clap', 'embers-radio']) {
      await audio.cue(effect);
      expect(audio.effectFailure, isEmpty, reason: effect);
    }
    // The transmitter cuts the music. A single foreground cue must still work.
    await audio.select('silence');
    expect(audio.failure, isEmpty);
    await audio.cue('knocks');
    expect(audio.effectFailure, isEmpty);
    await audio.select('noir');
    expect(audio.failure, isEmpty);
    await walkNear(tester, s, stages[s.story.id]!.rooms[s.room], 'torch');
    await tap('Look around');
    await tap('The empty torch');
    for (int i = 0; i < 80 && s.held.isEmpty; i++) {
      await tester.pump(const Duration(milliseconds: 120));
    }
    expect(s.held, 'emptyTorch');
    await tester.pump(const Duration(milliseconds: 420));
    expect(find.text('Continue'), findsNothing);
    expect(find.text(strings.explore.holding(item: s.story.itemName('emptyTorch'))), findsOneWidget);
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
