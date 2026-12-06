import 'package:five_little_killer_stories/adventure/stage.dart';
import 'package:five_little_killer_stories/adventure/story.dart';
import 'package:five_little_killer_stories/i18n/strings.g.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import '../test/campaign_driver.dart';

/// Plays the entire campaign inside the native application.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  LocaleSettings.setLocaleSync(AppLocale.en);
  testWidgets('The whole campaign can be played to the credits on the device', (tester) async {
    await playCampaign(tester, await loadStories(), stages: await loadStages());
  }, timeout: const Timeout(Duration(minutes: 20)));
}
