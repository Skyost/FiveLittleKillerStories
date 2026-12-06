import 'dart:async';

import 'package:five_little_killer_stories/i18n/strings.g.dart';

/// Every test plays in English unless it switches language itself.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  LocaleSettings.setLocaleSync(AppLocale.en);
  await testMain();
}
