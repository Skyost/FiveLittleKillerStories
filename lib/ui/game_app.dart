import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;
import 'dart:ui' show PointerDeviceKind;

import 'package:five_little_killer_stories/adventure/confrontation.dart';
import 'package:five_little_killer_stories/adventure/mechanism.dart';
import 'package:five_little_killer_stories/adventure/prowler.dart';
import 'package:five_little_killer_stories/adventure/session.dart';
import 'package:five_little_killer_stories/adventure/stage.dart';
import 'package:five_little_killer_stories/adventure/story.dart';
import 'package:five_little_killer_stories/adventure/vigil.dart';
import 'package:five_little_killer_stories/adventure/world_map.dart';
import 'package:five_little_killer_stories/i18n/strings.g.dart';
import 'package:five_little_killer_stories/platform/language.dart';
import 'package:five_little_killer_stories/platform/soundscape.dart';
import 'package:flutter/foundation.dart' show LicenseEntry, LicenseRegistry, listEquals, setEquals, visibleForTesting;
import 'package:flutter/scheduler.dart' show Ticker, TickerCanceled;
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

part 'camp/traces.dart';
part 'camp/atmosphere.dart';
part 'camp/walk_on.dart';
part 'camp/arrival.dart';
part 'camp/finale.dart';
part 'camp/coach.dart';
part 'camp/camp_world.dart';
part 'camp/cinema.dart';
part 'camp/shots.dart';
part 'camp/raccord.dart';
part 'camp/negative.dart';
part 'camp/campfire.dart';
part 'camp/conversation.dart';
part 'camp/gestures.dart';
part 'common/exchange_bubble.dart';
part 'camp/occlusion.dart';
part 'camp/title_and_interludes.dart';
part 'common/actor.dart';
part 'common/animation.dart';
part 'common/markers.dart';
part 'common/style.dart';
part 'common/widgets.dart';
part 'duel/arena.dart';
part 'duel/forest_board.dart';
part 'duel/pursuit.dart';
part 'duel/entrance.dart';
part 'investigation/prints.dart';
part 'investigation/reconstruction.dart';
part 'investigation/keepsakes.dart';
part 'investigation/evidence.dart';
part 'investigation/interview.dart';
part 'investigation/exhibits.dart';
part 'camp/return.dart';
part 'camp/evidence.dart';
part 'investigation/field_note.dart';
part 'investigation/inventory.dart';
part 'investigation/investigation.dart';
part 'investigation/journal_and_map.dart';
part 'menus/menus.dart';
part 'puzzles/controls.dart';
part 'puzzles/devices.dart';
part 'puzzles/machines.dart';
part 'side/consequences.dart';
part 'side/omens.dart';
part 'side/echoes.dart';
part 'side/stagecraft.dart';
part 'side/exploration.dart';
part 'side/scene.dart';
part 'side/witnesses.dart';
part 'side/performance.dart';

/// Flutter entry point, with injectable local storage and sound for playtests.
class GameApp extends StatefulWidget {
  /// Opens on the title screen with an optional existing checkpoint.
  const GameApp({super.key, required this.session, this.hasSave = false, this.save, this.audio, required this.stages, this.language, this.saveLanguage});

  /// Campaign state.
  final Session session;

  /// Whether to offer resume on launch.
  final bool hasSave;

  /// Persists a new checkpoint.
  final Future<void> Function(Session)? save;

  /// Optional audio backend.
  final Soundscape? audio;

  /// Layouts for all six tales, keyed by the same chapter IDs as the save.
  final Map<String, Stage> stages;

  /// Language chosen in the settings, or `null` to follow the device.
  final AppLocale? language;

  /// Remembers a new choice of [language].
  final Future<void> Function(AppLocale?)? saveLanguage;
  @override
  State<GameApp> createState() => _GameAppState();
}

class _GameAppState extends State<GameApp> with WidgetsBindingObserver {
  Session get s => widget.session;
  bool menu = true;
  bool started = false;

  /// Whether the prologue plays before the first tale of a new vigil.
  bool prologue = false;
  bool foreground = true;
  // Only a live cut from exploration carries the last camera into the duel.
  // A restored checkpoint or a retry already belongs to the arena.
  late Phase _previous;
  Confrontation? _arrival;
  final _keyboard = ValueNotifier<bool?>(null);
  final _navigator = GlobalKey<NavigatorState>();

  final Set<String> _visitedSets = {};
  Lantern _lantern = Lantern();
  String? _lanternStory;
  late AppLocale? _language = widget.language;
  BuildContext get page => _navigator.currentContext!;
  @override
  void initState() {
    super.initState();
    started = widget.hasSave;
    _previous = s.phase;
    HardwareKeyboard.instance.addHandler(_keyboardUsed);
    s.addListener(_changed);
    WidgetsBinding.instance.addObserver(this);
  }

  bool _keyboardUsed(KeyEvent event) {
    if (event is KeyDownEvent) {
      _keyboard.value = true;
    }
    return false;
  }

  void _changed() {
    if (s.phase != _previous) {
      _arrival = s.phase == Phase.encounter && _previous == Phase.explore && !menu ? s.encounter : null;
      _previous = s.phase;
    }
    setState(() {});
    widget.save?.call(s);
    _syncAudio();
  }

  void _syncAudio() {
    final String? track = !foreground || menu || !s.sound
        ? null
        : switch (s.phase) {
            Phase.opening when s.isDawn => 'silence',
            Phase.closing when s.isLastTale => 'silence',
            Phase.opening || Phase.closing || Phase.fireside => 'camp',
            Phase.explore || Phase.encounter || Phase.choice || Phase.trapped => s.story.id,
            Phase.survived => 'dawn',
          };
    widget.audio?.select(track);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    foreground = state == AppLifecycleState.resumed;
    _syncAudio();
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_keyboardUsed);
    _keyboard.dispose();
    s.removeListener(_changed);
    WidgetsBinding.instance.removeObserver(this);
    widget.audio?.dispose();
    super.dispose();
  }

  void _enter() {
    setState(() {
      menu = false;
      prologue = false;
      started = true;
      s.started = true;
    });
    widget.save?.call(s);
    _syncAudio();
  }

  /// A first vigil opens on the prologue rather than straight on the fire.
  void _begin() {
    setState(() {
      menu = false;
      prologue = true;
    });
    _syncAudio();
  }

  void _home() {
    _arrival = null;
    widget.save?.call(s);
    setState(() {
      menu = true;
      prologue = false;
    });
    _syncAudio();
  }

  Future<void> _restart() async {
    final bool? confirmed = await _confirm(page, strings.title.restartPrompt, strings.title.restartMessage, strings.title.restartAction);
    if (confirmed == true && mounted) {
      setState(() {
        menu = false;
        prologue = true;
      });
      _lantern = Lantern();
      _visitedSets.clear();
      s.startNewGame();
    }
  }

  void _cue(String name) {
    if (foreground && s.sound && !menu) {
      widget.audio?.cue(name);
    }
  }

  Future<void> _settings() => _preferences(page, s, [widget.audio?.failure, widget.audio?.effectFailure].nonNulls.where((message) => message.isNotEmpty).join('\n'), _language, _speak);

  /// Switches the whole game to [choice], or back to the device language, and
  /// rereads the tales in it. The open settings sheet is reopened so that its
  /// own title follows.
  Future<void> _speak(AppLocale? choice) async {
    _language = choice;
    await LocaleSettings.setLocale(choice ?? deviceLanguage());
    final List<Story> tales = await loadStories();
    if (!mounted) {
      return;
    }
    s.retell(tales);
    unawaited(widget.saveLanguage?.call(choice));
    Navigator.of(page).popUntil((route) => route.isFirst);
    unawaited(_settings());
  }

  Future<void> _library() async {
    final int? choice = await _chapters(page, s, widget.stages);
    if (choice == null || !mounted) {
      return;
    }
    if (started && s.phase != Phase.survived && !(s.phase == Phase.opening && s.chapter == choice)) {
      final bool? ok = await _confirm(
        page,
        strings.menu.replayPrompt,
        strings.menu.replaceCheckpoint,
        strings.menu.replayStory,
      );
      if (ok != true || !mounted) {
        return;
      }
    }
    started = true;
    _lantern = Lantern();
    _visitedSets.clear();
    s.replay(choice);
    _enter();
  }

  Widget _scene() {
    if (_lanternStory != s.story.id) {
      _lanternStory = s.story.id;
      _lantern.refuel();
    }
    final Stage stage = widget.stages[s.story.id]!;
    if (menu) {
      return _TitlePage(s: s, started: started, enter: started ? _enter : _begin, restart: _restart, library: _library, settings: _settings);
    }
    if (prologue) {
      return _Prologue(done: _enter, home: _home, cue: _cue);
    }
    return switch (s.phase) {
      Phase.opening when !s.isDawn => _CampVisit(cue: _cue, key: ValueKey(s.chapter), s: s, home: _home, library: _library),
      Phase.explore => _SideExploration(
        visited: _visitedSets,
        cue: _cue,
        key: ValueKey('side-${s.story.id}-${s.room}'),
        s: s,
        stage: stage,
        lantern: _lantern,
        savePosition: () => widget.save?.call(s),
        home: _home,
        settings: _settings,
      ),
      Phase.encounter => _Pursuit(arriving: _arrival == s.encounter, cue: _cue, key: ValueKey(s.chapter), s: s, home: _home, stage: stage),
      _ => _Interlude(
        cue: _cue,
        s: s,
        home: _home,
        library: _library,
      ),
    };
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
    navigatorKey: _navigator,
    debugShowCheckedModeBanner: false,
    title: strings.common.app,
    locale: LocaleSettings.currentLocale.flutterLocale,
    supportedLocales: AppLocaleUtils.supportedLocales,
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    theme: _theme(),
    builder: (context, child) => Listener(
      onPointerDown: (event) {
        if (event.kind == PointerDeviceKind.touch || event.kind == PointerDeviceKind.stylus) {
          _keyboard.value = false;
        }
      },
      child: _InputMode(keyboard: _keyboard, child: child!),
    ),
    home: Builder(
      builder: (context) => PopScope(
        canPop: menu,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop && !menu) {
            _home();
          }
        },
        child: Scaffold(
          body: _Curtain(
            scene: menu
                ? 'menu'
                : prologue
                ? 'prologue'
                : '${s.phase.name}-${s.chapter}',
            room: s.phase == Phase.explore && !menu ? s.room : -1,
            child: _scene(),
          ),
        ),
      ),
    ),
  );
}
