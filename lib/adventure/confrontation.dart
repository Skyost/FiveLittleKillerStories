import 'package:five_little_killer_stories/i18n/strings.g.dart';

/// Horizontal endpoints and fraction of a single throw across the ring.
typedef CircusFlight = ({int from, int to, double progress});

/// The five duels, one per storyteller, in the order of the fire.
enum Duel {
  /// Freddy's detective against the photographer's flash.
  noir(goal: 7, prowler: 'blanc'),

  /// Billy's actress against the mirrored mask.
  stage(goal: 4, prowler: 'mask'),

  /// Jason's hiker against the forest shadow, on a board of its own.
  forest(goal: 1, prowler: 'shadow'),

  /// Michael's acrobat against the juggling clown.
  circus(goal: 9, prowler: 'clown'),

  /// Adrian's operator against the voice on the air.
  radio(goal: 6, prowler: 'radio');

  const Duel({required this.goal, required this.prowler});

  /// Required number of successful maneuvers.
  final int goal;

  /// Side-view sprite of the antagonist who prowls the tale's rooms.
  final String prowler;

  /// Name of this antagonist and confrontation.
  String get title => switch (this) {
    noir => strings.duel.noirTitle,
    stage => strings.duel.stageTitle,
    forest => strings.duel.forestTitle,
    circus => strings.duel.circusTitle,
    radio => strings.duel.radioTitle,
  };

  /// Complete rules without an audio or reaction-time requirement.
  String get rules => switch (this) {
    noir => strings.duel.noirRules,
    stage => strings.duel.stageRules,
    forest => strings.duel.forestRules,
    circus => strings.duel.circusRules,
    radio => strings.duel.radioRules,
  };
}

/// Turn-based confrontations with readable telegraphs. Time advances on input.
class Confrontation {
  /// Starts the encounter for one of the five storytellers.
  Confrontation(this.chapter) {
    reset();
  }

  /// Story index, from detective to radio operator.
  final int chapter;

  /// The duel played in this chapter.
  Duel get duel => Duel.values[chapter];

  /// Number of successful steps, calls, throws, or transmissions.
  int score = 0;

  /// Most recent gesture, for the arena animation.
  int lastAction = 1;

  /// Current measure.
  int turn = 0;

  /// Position of the hiker.
  int hiker = 0;

  /// Position of the forest shadow.
  int shadow = 0;

  /// Whether the hiker collected the bell.
  bool bell = false;

  /// Remaining echo diversion.
  int echo = 0;

  /// Current signal position.
  int signal = 0;

  /// Index within a choreography phrase.
  int phraseStep = 0;

  /// Last response from the world.
  String get feedback => _cue.message(strings, echo);
  _EncounterCue _cue = _EncounterCue.none;

  /// Whether the antagonist has caught the current attempt.
  bool caught = false;

  /// Required number of successful maneuvers.
  int get goal => duel.goal;

  /// Whether the safe opening has been reached.
  bool get won => score >= goal;

  /// Name of this antagonist and confrontation.
  String get title => duel.title;

  /// Complete rules without an audio or reaction-time requirement.
  String get rules => duel.rules;

  /// Forest board, including rocks, the bell and the exit.
  static const wood = ['....#E', '.##...', '....#.', '.#....', '...#..', '..B...'];

  /// Stage steps as seen in the mirror.
  static const phrases = [
    [0, 2],
    [2, 1, 0],
    [1, 0, 2, 2],
    [0, 2, 1, 0, 2],
  ];

  // The same ball crosses the ring again three catches after its last landing.
  static const _landings = [1, 0, 2, 0, 2, 1, 2, 1, 0];

  /// Flight across the three chalk rings at an interpolated beat of the act.
  /// Integer beats pause just before the next catch, leaving its arc readable.
  static CircusFlight circusFlight(int ball, double beat) {
    final double flight = (beat + 2.55 - ball) / 3;
    final int pass = flight.floor();
    final int catchBeat = pass * 3 + ball;
    return (
      from: pass == 0 ? const [0, 2, 1][ball] : _landings[(catchBeat - 3) % _landings.length],
      to: _landings[catchBeat % _landings.length],
      progress: flight - pass,
    );
  }

  /// Cyclic sequence of radio interference.
  static const drift = [1, 0, -1, -1, 1, 1, 0, -1];

  /// Whether the next detective exposure is dangerous.
  bool get flash => [2, 4].contains(turn % 5);

  /// Control captions for the current antagonist.
  List<String> get controls => switch (duel) {
    Duel.noir => [strings.duel.advance, strings.duel.freeze],
    Duel.stage => [strings.duel.stageLeft, strings.duel.bow, strings.duel.stageRight],
    Duel.forest => [strings.direction.north, strings.direction.east, strings.direction.south, strings.direction.west, if (bell && echo == 0) strings.duel.ring],
    Duel.circus => [strings.duel.left, strings.duel.middle, strings.duel.right],
    Duel.radio => ['−1', strings.duel.holdFrequency, '+1'],
  };

  /// Resets a failed attempt without losing investigation progress.
  void reset() {
    score = 0;
    lastAction = 1;
    turn = 0;
    hiker = 30;
    shadow = 10;
    bell = false;
    echo = 0;
    signal = 1;
    phraseStep = 0;
    caught = false;
    _cue = _EncounterCue.none;
  }

  /// Fixed-size checkpoint, including the last cue and any unfinished gesture.
  Map<String, Object> checkpoint() => {
    'chapter': chapter,
    'turn': turn,
    'score': score,
    'lastAction': lastAction,
    'caught': caught,
    'feedback': _cue.name,
    if (duel == Duel.stage) 'phraseStep': phraseStep,
    if (duel == Duel.forest) ...{'hiker': hiker, 'shadow': shadow, 'bell': bell, 'echo': echo},
    if (duel == Duel.radio) 'signal': signal,
  };

  /// Older saves only recorded the encounter phase. Missing or damaged
  /// encounter data restarts this duel while retaining the investigation.
  factory Confrontation.resume(int chapter, Object? data) {
    final c = Confrontation(chapter);
    if (data is! Map<String, dynamic>) {
      return c;
    }
    if (data
        case {
          'chapter': final int savedChapter,
          'turn': final int turn,
          'score': final int score,
          'lastAction': final int action,
          'caught': final bool caught,
          'feedback': final String feedback,
        }
        when savedChapter == chapter &&
            turn >= 0 &&
            score >= 0 &&
            score <= c.goal &&
            score <= turn &&
            !(caught && score == c.goal) &&
            action >= 0 &&
            action < (c.duel == Duel.forest ? 5 : c.controls.length)) {
      switch (c.duel) {
        case Duel.noir || Duel.circus:
          break;
        case Duel.stage:
          if (data['phraseStep'] case final int step when step >= 0 && (score == c.goal ? step == 0 : step < phrases[score].length)) {
            c.phraseStep = step;
          } else {
            return c;
          }
        case Duel.forest:
          bool onTrail(int cell) => cell >= 0 && cell < 36 && wood[cell ~/ 6][cell % 6] != '#';
          if (data case {'hiker': final int hiker, 'shadow': final int shadow, 'bell': final bool bell, 'echo': final int echo} when onTrail(hiker) && onTrail(shadow) && echo >= 0 && echo <= 4) {
            c.hiker = hiker;
            c.shadow = shadow;
            c.bell = bell;
            c.echo = echo;
          } else {
            return c;
          }
        case Duel.radio:
          if (data['signal'] case final int signal when signal >= 0 && signal < 4) {
            c.signal = signal;
          } else {
            return c;
          }
      }
      c.turn = turn;
      c.score = score;
      c.lastAction = action;
      c.caught = caught;
      c._cue = _EncounterCue.values.asNameMap()[feedback] ?? _EncounterCue.none;
    }
    return c;
  }

  void _lose(_EncounterCue reason) {
    // Give the player one safe rehearsal on the opening beat. The cue
    // doubles as the checkpoint, so reloading cannot restore that chance.
    if (turn == 0 && _cue == _EncounterCue.none) {
      _cue = _EncounterCue.rehearse;
      return;
    }
    caught = true;
    _cue = reason;
  }

  /// Plays one beat, with visible feedback for invalid or unsafe decisions.
  void act(int action) {
    if (caught || won || action < 0 || action >= controls.length) {
      return;
    }
    lastAction = action;
    switch (duel) {
      case Duel.noir:
        if (action == 0 && flash) {
          _lose(_EncounterCue.exposed);
          return;
        }
        if (action == 0) {
          score++;
        }
        _cue = action == 0
            ? _EncounterCue.nextPorch
            : flash
            ? _EncounterCue.escapedFlash
            : _EncounterCue.cameraWinds;
      case Duel.stage:
        final List<int> phrase = phrases[score];
        if (action != 2 - phrase[phraseStep]) {
          _lose(_EncounterCue.maskCaught);
          return;
        }
        phraseStep++;
        if (phraseStep == phrase.length) {
          score++;
          phraseStep = 0;
          _cue = _EncounterCue.aligned;
        } else {
          _cue = _EncounterCue.reflected;
        }
      case Duel.forest:
        if (!_forest(action)) {
          return;
        }
      case Duel.circus:
        if (action != _landings[score]) {
          _lose(_EncounterCue.droppedBall);
          return;
        }
        score++;
        _cue = won ? _EncounterCue.circusComplete : _EncounterCue.juggled;
      case Duel.radio:
        final int change = drift[turn % drift.length];
        if (action - 1 != change) {
          _lose(_EncounterCue.jammed);
          return;
        }
        signal = (signal + change) % 4;
        score++;
        _cue = _EncounterCue.transmitted;
    }
    turn++;
  }

  Iterable<int> _neighbors(int cell) sync* {
    for (final delta in [(-1, 0), (0, 1), (1, 0), (0, -1)]) {
      final int y = cell ~/ 6 + delta.$1;
      final int x = cell % 6 + delta.$2;
      if (x >= 0 && x < 6 && y >= 0 && y < 6 && wood[y][x] != '#') {
        yield y * 6 + x;
      }
    }
  }

  int _pursue() {
    final List<int> queue = [hiker];
    final Map<int, int> previous = {hiker: hiker};
    for (int i = 0; i < queue.length; i++) {
      final int current = queue[i];
      if (current == shadow) {
        return previous[current]!;
      }
      for (final int n in _neighbors(current)) {
        if (!previous.containsKey(n)) {
          previous[n] = current;
          queue.add(n);
        }
      }
    }
    return shadow;
  }

  bool _forest(int action) {
    if (action == 4) {
      echo = 4;
      _cue = _EncounterCue.bellEcho;
      return true;
    }
    final int next = hiker + [-6, 1, 6, -1][action];
    if (!_neighbors(hiker).contains(next)) {
      _cue = _EncounterCue.brambles;
      return false;
    }
    hiker = next;
    if (hiker == 32) {
      bell = true;
    }
    if (hiker == shadow) {
      _lose(_EncounterCue.intoShadow);
      return false;
    }
    if (echo > 0) {
      echo--;
    } else if (turn.isOdd) {
      shadow = _pursue();
    }
    if (hiker == shadow) {
      _lose(_EncounterCue.shadowCaught);
      return false;
    }
    if (hiker == 5 && bell) {
      score = 1;
    }
    _cue = hiker == 5 && !bell
        ? _EncounterCue.needBell
        : echo > 0
        ? _EncounterCue.echoSteps
        : bell
        ? _EncounterCue.haveBell
        : _EncounterCue.bellSouth;
    return true;
  }
}

// Save the gesture outcome independently of the language in which it was played.
enum _EncounterCue {
  none,
  rehearse,
  exposed,
  nextPorch,
  escapedFlash,
  cameraWinds,
  maskCaught,
  aligned,
  reflected,
  droppedBall,
  circusComplete,
  juggled,
  jammed,
  transmitted,
  bellEcho,
  brambles,
  intoShadow,
  shadowCaught,
  needBell,
  echoSteps,
  haveBell,
  bellSouth;

  String message(Translations copy, int echo) => switch (this) {
    _EncounterCue.none => '',
    _EncounterCue.rehearse => copy.staging.tryAgain,
    _EncounterCue.exposed => copy.response.exposed,
    _EncounterCue.nextPorch => copy.response.nextPorch,
    _EncounterCue.escapedFlash => copy.response.escapedFlash,
    _EncounterCue.cameraWinds => copy.response.cameraWinds,
    _EncounterCue.maskCaught => copy.response.maskCaught,
    _EncounterCue.aligned => copy.response.aligned,
    _EncounterCue.reflected => copy.response.reflected,
    _EncounterCue.droppedBall => copy.response.droppedBall,
    _EncounterCue.circusComplete => copy.response.circusComplete,
    _EncounterCue.juggled => copy.response.juggled,
    _EncounterCue.jammed => copy.response.jammed,
    _EncounterCue.transmitted => copy.response.transmitted,
    _EncounterCue.bellEcho => copy.response.bellEcho,
    _EncounterCue.brambles => copy.response.brambles,
    _EncounterCue.intoShadow => copy.response.intoShadow,
    _EncounterCue.shadowCaught => copy.response.shadowCaught,
    _EncounterCue.needBell => copy.response.needBell,
    _EncounterCue.echoSteps => copy.response.echoSteps(steps: echo),
    _EncounterCue.haveBell => copy.response.haveBell,
    _EncounterCue.bellSouth => copy.response.bellSouth,
  };
}
