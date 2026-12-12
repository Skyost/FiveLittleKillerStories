import 'dart:developer' as developer;

import 'package:audioplayers/audioplayers.dart';
import 'package:five_little_killer_stories/i18n/strings.g.dart';

/// Loops the camp ambience or the current tale’s score.
class Soundscape {
  final AudioPlayer _player = AudioPlayer()..positionUpdater = null;
  String? _current;
  Future<void> _pending = Future.value();

  /// Playback problems leave all visual cues usable.
  String failure = '';

  /// Requests the latest foreground chapter or silence.
  Future<void> select(String? track) {
    if (track == _current || _closed != null) {
      return _pending;
    }
    _current = track;
    _cueRevision++;
    return _pending = _pending.then((_) async {
      if (track != _current) {
        return;
      }
      try {
        await _player.stop();
        // After the transmitter cuts, there are no insects or music.
        // Keep the effects channel available for the player's own steps.
        if (track == 'silence') {
          for (final AudioPlayer voice in _effects.values) {
            await voice.stop();
          }
        } else if (track != null) {
          await _player.setReleaseMode(ReleaseMode.loop);
          await _player.play(AssetSource('audio/$track.mp3'), volume: track == 'forest' ? .29 : .55);
        }
        failure = '';
      } catch (error, stack) {
        _current = null;
        failure = strings.errors.soundtrack;
        developer.log('Playing the soundtrack', error: error, stackTrace: stack);
      }
    });
  }

  final Map<String, AudioPlayer> _effects = {};
  Future<void> _foley = Future.value();
  Future<void>? _closed;
  int _cueRevision = 0;

  /// Localized device feedback when a short effect cannot be played.
  String effectFailure = '';

  /// Plays a short synchronized sound on top of the current ambience.
  Future<void> cue(String name) {
    final int ticket = ++_cueRevision;
    return _foley = _foley.then((_) async {
      if (_current == null || _closed != null || ticket != _cueRevision) {
        return;
      }
      // All presets feed one physical receiver. Switching stations cuts
      // the previous carrier even if its call sign is still playing.
      final bool receiver = name.startsWith('callsign-');
      final bool comparison = name.startsWith('comparison-');
      final String channel = receiver
          ? 'radio-calls'
          : comparison
          ? 'radio-comparison'
          : name;
      try {
        AudioPlayer? voice = _effects[channel];
        final bool first = voice == null;
        if (voice == null) {
          // The game does not display a timeline. No frame-based position polling is needed.
          voice = AudioPlayer()..positionUpdater = null;
          _effects[channel] = voice;
          await voice.setReleaseMode(ReleaseMode.stop);
          await voice.setVolume(name.startsWith('step-') ? .45 : .60);
        } else {
          await voice.stop();
        }
        if (first || receiver || comparison) {
          await voice.setSource(AssetSource('audio/$name.wav'));
        }
        if (_current != null && _closed == null && ticket == _cueRevision) {
          await voice.resume();
        }
        effectFailure = '';
      } catch (error, stack) {
        effectFailure = strings.errors.effects;
        developer.log('Playing the sound effect $name', error: error, stackTrace: stack);
        await _effects.remove(channel)?.dispose();
      }
    });
  }

  /// Releases every voice after queued playback changes.
  Future<void> dispose() => _closed ??= _release();

  Future<void> _release() async {
    _current = null;
    _cueRevision++;
    await Future.wait([_pending, _foley]);
    await Future.wait([_player.dispose(), for (final AudioPlayer voice in _effects.values) voice.dispose()]);
    _effects.clear();
  }
}
