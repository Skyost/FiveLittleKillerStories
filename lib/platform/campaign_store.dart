import 'dart:developer' as developer;

import 'package:five_little_killer_stories/adventure/session.dart';
import 'package:five_little_killer_stories/adventure/story.dart';
import 'package:five_little_killer_stories/i18n/strings.g.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Local campaign storage with ordered writes.
class CampaignStore {
  /// Uses the platform's asynchronous preferences adapter.
  CampaignStore({this._key = 'bluestock.campaign.v1'}) : _preferences = SharedPreferencesAsync();
  final SharedPreferencesAsync _preferences;
  Future<void> _pending = Future.value();
  final String _key;
  int _revision = 0;

  /// Loads a checkpoint and distinguishes a first launch from recovery.
  Future<(Session, bool)> open(List<Story> stories) async {
    try {
      final String? raw = await _preferences.getString(_key);
      if (raw != null) {
        final Session s = Session.decode(stories, raw);
        return (s, s.started);
      }
    } catch (error, stack) {
      developer.log('Reading the save', error: error, stackTrace: stack);
      return (Session(stories)..storageMessage = strings.errors.unreadableSave, false);
    }
    return (Session(stories), false);
  }

  /// Language chosen in the settings, or `null` to follow the device. It is
  /// kept apart from the campaign so that starting over keeps it.
  Future<AppLocale?> language() async {
    try {
      final String? code = await _preferences.getString('$_key.language');
      return AppLocale.values.where((locale) => locale.languageCode == code).firstOrNull;
    } catch (error, stack) {
      developer.log('Reading the language', error: error, stackTrace: stack);
      return null;
    }
  }

  /// Remembers [locale], or forgets the choice when it is `null`.
  Future<void> setLanguage(AppLocale? locale) async {
    try {
      if (locale == null) {
        await _preferences.remove('$_key.language');
      } else {
        await _preferences.setString('$_key.language', locale.languageCode);
      }
    } catch (error, stack) {
      developer.log('Writing the language', error: error, stackTrace: stack);
    }
  }

  /// Snapshots immediately so later state cannot overtake an earlier write.
  Future<void> save(Session s) {
    final String state = s.encode();
    final int ticket = ++_revision;
    return _pending = _pending.then((_) async {
      if (ticket != _revision) {
        return;
      }
      try {
        await _preferences.setString(_key, state);
        s.storageMessage = '';
      } catch (error, stack) {
        developer.log('Writing the save', error: error, stackTrace: stack);
        s.storageMessage = strings.errors.saveUnavailable;
      }
    });
  }
}
