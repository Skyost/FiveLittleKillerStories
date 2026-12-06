import 'package:five_little_killer_stories/adventure/session.dart';
import 'package:five_little_killer_stories/adventure/stage.dart';
import 'package:five_little_killer_stories/adventure/story.dart';
import 'package:five_little_killer_stories/i18n/strings.g.dart';
import 'package:five_little_killer_stories/platform/campaign_store.dart';
import 'package:five_little_killer_stories/platform/language.dart';
import 'package:five_little_killer_stories/platform/soundscape.dart';
import 'package:five_little_killer_stories/ui/game_app.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Loads the local campaign before opening the campfire.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (!kIsWeb && (defaultTargetPlatform == TargetPlatform.android || defaultTargetPlatform == TargetPlatform.iOS)) {
    await SystemChrome.setPreferredOrientations([DeviceOrientation.landscapeLeft, DeviceOrientation.landscapeRight]);
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(statusBarColor: Color(0x00000000), systemNavigationBarColor: Color(0x00000000)));
  }
  LicenseRegistry.addLicense(() async* {
    for (final font in ['barlowcondensed', 'spectral']) {
      yield LicenseEntryWithLineBreaks([font], await rootBundle.loadString('assets/fonts/$font-OFL.txt'));
    }
    yield LicenseEntryWithLineBreaks(['FluidR3 SoundFont'], await rootBundle.loadString('assets/audio/FluidR3-LICENSE.txt'));
  });
  final store = CampaignStore();
  final AppLocale? language = await store.language();
  LocaleSettings.setLocaleSync(language ?? deviceLanguage());
  final (List<Story> stories, Map<String, Stage> stages) = await (loadStories(), loadStages()).wait;
  final (Session, bool) checkpoint = await store.open(stories);
  runApp(GameApp(session: checkpoint.$1, hasSave: checkpoint.$2, save: store.save, audio: Soundscape(), stages: stages, language: language, saveLanguage: store.setLanguage));
}
