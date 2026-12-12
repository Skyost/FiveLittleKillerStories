part of '../game_app.dart';

// Coordinates on the 600 × 400 background, at the center of each seat.
const _seats = [Offset(402, 192), Offset(349, 214), Offset(457, 214), Offset(349, 274), Offset(456, 274), Offset(402, 307)];
const _hearth = Offset(402, 239);

/// The sixth seat, the player's, facing the storytellers across the fire.
const _playerSeat = 5;

// Seat IDs follow the tales. The arrows follow the logs, starting at Freddy.
const List<int> _clockwiseSeats = [0, 2, 4, _playerSeat, 3, 1];

final WorldMap _campGround = _makeCampGround();
WorldMap _makeCampGround() {
  final meadow = Path()
    ..addPolygon(const [
      Offset(309, 148),
      Offset(462, 148),
      Offset(493, 206),
      Offset(500, 264),
      Offset(467, 288),
      Offset(447, 329),
      Offset(414, 349),
      Offset(362, 345),
      Offset(323, 305),
      Offset(288, 272),
      Offset(302, 202),
    ], true);
  final rows = <String>[];
  for (int y = 0; y < 40; y++) {
    final row = StringBuffer();
    for (int x = 0; x < 60; x++) {
      final center = Offset(x * 10 + 5.0, y * 10 + 5.0);
      final bool obstacle = (center - _hearth).distance < 23 || _seats.any((seat) => (center.dx - seat.dx).abs() < 22 && (center.dy - seat.dy).abs() < 9);
      row.write(meadow.contains(center) && !obstacle ? '.' : '#');
    }
    rows.add(row.toString());
  }
  return WorldMap({
    'rows': rows,
    'spawn': 1960,
    'targets': <String, int>{},
    'scenery': [
      [199, 382, 185, 422, 185, 425, 189, 425, 196, 422, 199, 383, 199, 379, 195, 379, 189],
      [220, 330, 213, 364, 202, 369, 206, 370, 215, 337, 226, 331, 224],
      [220, 439, 203, 472, 211, 477, 216, 475, 225, 470, 226, 435, 215, 435, 208],
      [279, 333, 262, 366, 271, 370, 276, 368, 284, 363, 287, 330, 276, 329, 269],
      [279, 437, 272, 468, 262, 473, 265, 475, 274, 442, 286, 436, 283, 434, 278],
      [314, 382, 299, 422, 299, 425, 303, 425, 311, 422, 314, 383, 314, 379, 310, 379, 303],
    ],
  });
}

Offset _campPosition(int cell) => Offset((cell % 60) * 10 + 5.0, (cell ~/ 60) * 10 + 5.0);
int _campCell(Offset position) => (position.dy ~/ 10).clamp(0, 39) * 60 + (position.dx ~/ 10).clamp(0, 59);
// Stand beside the log so the player's back doesn't hide the speaker's hands.
int _meeting(int person) {
  final Offset seat = _seats[person];
  final double side = seat.dx < _hearth.dx ? 24 : -24;
  return _campCell(seat + Offset(person == _playerSeat ? 0 : side, 16));
}

class _CampWorld extends StatelessWidget {
  const _CampWorld(
    this.chapter, {
    this.speaker,
    this.circle,
    this.reply,
    this.gesture,
    this.turn = 0,
    this.onPerson,
    this.onGround,
    this.walk,
    this.from = 1960,
    this.to = 1960,
    this.direction = 2,
    this.onFoot = false,
    this.stride = 0,
    this.fallen = false,
    this.hatOff = false,
    this.returning = false,
    this.confronted = false,
    this.cue,
    this.vacant = false,
    this.checking,
    this.onCheck,
    this.pending = const {},
  });
  final int chapter;

  /// Friends with a question the player has not asked yet.
  final Set<int> pending;

  /// After the fifth tale: the four storytellers lie on the moss and Adrian
  /// stands among them, his finger on the transmit button.
  final bool fallen;
  final bool hatOff;
  final bool returning;
  final bool confronted;
  final ValueChanged<String>? cue;
  int get completed => returning ? chapter + 1 : chapter;
  int get coinHolder => completed >= 4 ? 4 : 3;

  final bool vacant;
  final int? checking;
  final ValueChanged<int>? onCheck;
  Offset _rest(int i) => _seats[i] + const [Offset(0, -25), Offset(-14, -25), Offset(12, -25), Offset(-13, 26)][i];
  final int? speaker;
  final FireCircle? circle;
  final String? reply;
  final _CampGesture? gesture;
  final int turn;

  Offset get voicePosition {
    if (speaker == _playerSeat && onFoot) {
      return _campPosition(to);
    }
    if (fallen && speaker == 4) {
      return _seat(4) + const Offset(-13, -17);
    }
    if (fallen && speaker == 5) {
      return _seat(5) + const Offset(31, 6);
    }
    return _seat(speaker ?? 0) + _shift(gesture, speaker ?? 0, 14);
  }

  final ValueChanged<int>? onPerson;
  final ValueChanged<int>? onGround;
  final AnimationController? walk;
  final int from;
  final int to;
  final int direction;
  final int stride;
  final bool onFoot;

  // They lean closer as the fire dies. The logs and walking grid stay put.
  Offset _seat(int i) {
    final Offset seat = _seats[i];
    if (fallen) {
      return seat;
    }
    final Offset move = switch (i) {
      0 when circle?.wary ?? false => const Offset(-6, 0),
      1 when circle?.shaken ?? false => const Offset(-4, 1),
      2 when completed >= 3 => const Offset(6, -2),
      4 when circle?.isolated ?? false => const Offset(-13, 6),
      _ => Offset.zero,
    };
    final Offset closer = Offset.lerp(seat, _hearth, chapter * .017)! + move;
    return Offset(closer.dx.roundToDouble(), closer.dy.roundToDouble());
  }

  Widget _seated(BuildContext context, int i, int tick, int toss) {
    if (i == 2 && toss >= 0 && toss < 10) {
      return _Actor.scenery('firewood', const [0, 1, 1, 2, 3, 3, 4, 4, 5, 0][toss], columns: 6);
    }
    if (confronted && chapter == 0 && (i == 0 || i == 4)) {
      final bool turns = tick >= (i == 0 ? 5 : 7) || MediaQuery.disableAnimationsOf(context);
      return _Actor.topDown(chapterIds[i], turns ? 1 : (i == 4 ? 3 : 0), _expression(tick, i, speaking: speaker == i));
    }
    final int focus = speaker ?? (tick ~/ 50) % 5;
    final bool talking = focus == i;
    final int beat = tick - (i * 3 % 7) - 1;
    final bool still = !talking && (i == 4 && chapter >= 4 || chapter >= 3 && i < chapter && i.isEven);
    final bool reacts = !still && !talking && reply != null && beat >= 0 && beat < 8;
    final bool listening = !still && !talking && beat >= 0 && beat % 50 < (speaker == null ? 16 : 33);
    final int moment = turn > 0 || MediaQuery.disableAnimationsOf(context) ? 21 : tick;
    final int facing = switch ((gesture, i)) {
      (_CampGesture.room, 1) => 0,
      (_CampGesture.ferry, 2) || (_CampGesture.log, 4) => _look(_seat(i), _seat(i == 2 ? 4 : 2)),
      (_CampGesture.lake, 4) || (_CampGesture.listen, 2) => 1,
      (_CampGesture.turnAway, _) when talking => moment < 9 ? _look(_seat(i), _seat(4)) : 3,
      (_CampGesture.knocks, 1) => 1,
      (_, 0) when (circle?.wary ?? false) && !talking => 1,
      (_, 1) when (circle?.shaken ?? false) && !talking => 3,
      (_, 2) when completed >= 3 && (focus == 4 || (circle?.remembers ?? false)) => 1,
      (_, 4) when circle?.isolated ?? false => 3,
      (_, 4) when vacant => 0,
      _ => _look(_seats[i], listening ? _seats[focus] : _hearth),
    };
    final int pose = switch ((gesture, i)) {
      (_CampGesture.room, 1) || (_CampGesture.burr, 2) || (_CampGesture.cup, 2) || (_CampGesture.spool, 4) || (_CampGesture.scar, 1) when moment < 12 => moment < 5 ? 4 : 5,
      (_CampGesture.clap, 1) || (_CampGesture.emptyHands, 3) when moment < 12 => moment % 4 < 2 ? 4 : 5,
      (_, 1) when (circle?.shaken ?? false) && !talking => 0,
      (_, 3) when completed >= 4 && tick % 38 < 13 => tick % 38 < 6 ? 4 : 5,
      (_, 0) when (circle?.wary ?? false) && !talking => tick % 41 < 8 ? 4 : 0,
      (_CampGesture.knocks, 0) when moment >= 8 && moment < 16 => moment.isEven ? 4 : 5,
      (_CampGesture.holdCoin, 3) || (_CampGesture.sleeves, 3) => 0,
      _ =>
        i == coinHolder && completed < 4 && tick % 46 < 12
            ? (tick % 46 < 5 ? 4 : 5)
            : still
            ? (tick % 91 == 76 ? 1 : 0)
            : reacts
            ? const [1, 2, 2, 0, 3, 0, 2, 0][beat]
            : _expression(i == 4 && !talking ? tick ~/ (1 + chapter) : tick, i, speaking: talking),
    };
    if (i == 4 && !talking && completed > 0 && completed < 4 && tick % 55 > 35) {
      // Adrian borrows the last teller's gestures a beat late.
      final int source = completed - 1;
      return _Actor.topDown('radio', facing, _expression(tick - 3, source, speaking: focus == source));
    }
    return hatOff && i == 0 ? _Actor.campStrip('freddy-bareheaded', pose, columns: 6) : _Actor.topDown(chapterIds[i], facing, pose);
  }

  /// A storyteller slumped off their log, or Adrian on his feet.
  Widget _fall(int i, int tick) {
    final Offset seat = _seats[i];
    if (i >= 4) {
      final Offset feet = i == 5 && checking != null
          ? _rest(checking!) + const [Offset(-16, 38), Offset(-15, 33), Offset(16, 33), Offset(0, 32)][checking!]
          : seat + (i == 4 ? const Offset(-13, -17) : const Offset(31, 6));
      return Positioned(
        key: ValueKey('seat-$i'),
        left: feet.dx - 24,
        top: feet.dy - 50,
        width: 48,
        height: 56,
        child: IgnorePointer(
          child: _Actor.topDown(
            'stand-${chapterIds[i]}',
            i == _playerSeat ? 2 : 0,
            i == 5 && checking != null
                ? 4
                : tick % 43 == i
                ? 1
                : 0,
          ),
        ),
      );
    }
    // Each body fits on a clear patch of moss beyond the silhouette of
    // its log. Rotating a standing sprite about its seat leaves it on the wood.
    final Offset rest = _rest(i) + Offset(checking == i && tick < 6 ? (tick.isOdd ? -1 : 1) : 0, 0);
    final Offset away = rest - _hearth;
    return Positioned(
      key: ValueKey('seat-$i'),
      left: rest.dx - 24,
      top: rest.dy - 30,
      width: 48,
      height: 56,
      child: IgnorePointer(
        child: Transform.rotate(
          angle: (away.dx < 0 || away.dx == 0 && i.isEven ? -1 : 1) * math.pi / 2,
          child: _Actor.topDown('stand-${chapterIds[i]}', 0, 0),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final int flameOffset = chapter >= 4 ? 8 : 0;
    const Size canvas = Size(600, 400);
    final Size view = MediaQuery.sizeOf(context);
    final double paintScale = math.max(view.width / canvas.width, view.height / canvas.height);
    return ClipRect(
      child: FittedBox(
        fit: BoxFit.cover,
        alignment: fallen ? const Alignment(.47, .37) : const Alignment(.47, .16),
        child: SizedBox(
          width: canvas.width,
          height: canvas.height,
          child: Stack(
            fit: StackFit.expand,
            children: [
              const _ClearingBackdrop(),
              if (circle != null) Positioned.fill(child: IgnorePointer(child: _ForestVoices(chapter, cue))),
              if (onGround != null) GestureDetector(excludeFromSemantics: true, behavior: HitTestBehavior.opaque, onTapUp: (event) => onGround!(_campCell(event.localPosition))),
              IgnorePointer(
                child: fallen
                    ? const CustomPaint(key: ValueKey('camp-embers'), painter: _LastEmbers())
                    : _SceneClock(
                        builder: (tick) => Stack(
                          fit: StackFit.expand,
                          children: [
                            CustomPaint(painter: _CampElements(tick, chapter)),
                            Positioned(
                              left: _hearth.dx - 16,
                              top: _hearth.dy - 29,
                              width: 32,
                              height: 32,
                              child: _Actor.campStrip('flame', flameOffset + tick % 8, columns: 16),
                            ),
                          ],
                        ),
                      ),
              ),
              _SceneClock(
                key: ValueKey((speaker, reply, checking, gesture, turn)),
                onTick: (tick) {
                  if (turn == 0 && tick == 3) {
                    if (gesture == _CampGesture.clap) {
                      cue?.call('clap');
                    }
                    if (gesture == _CampGesture.breakfast || gesture == _CampGesture.trick || gesture == _CampGesture.sleeves) {
                      cue?.call('coin');
                    }
                    if (gesture == _CampGesture.listen && speaker == 2) {
                      cue?.call('static');
                    }
                  }
                },
                builder: (tick) {
                  final bool still = MediaQuery.disableAnimationsOf(context);
                  final int moment = still || turn > 0 ? 21 : tick;
                  final int toss = vacant
                      ? (tick + 51) % 88 - 54
                      : gesture == _CampGesture.log
                      ? moment
                      : fallen || speaker == 2
                      ? -1
                      : tick % 139 - 54;
                  Offset position(int i) => _seat(i) + _shift(gesture, i, moment);
                  Widget cast() {
                    final pictures = <(double, Widget)>[];
                    for (int i = 0; i < 6; i++) {
                      if (i == _playerSeat && (onFoot || vacant)) {
                        continue;
                      }
                      final Offset seat = position(i);
                      if (fallen) {
                        pictures.add((seat.dy, _fall(i, tick)));
                        continue;
                      }
                      if (i == 1 && !(circle?.shaken ?? false) && gesture == null && completed >= 2 && tick % 140 >= 40 && tick % 140 < 66 && speaker != 1 && !onFoot) {
                        final int beat = tick % 140 - 40;
                        final int step = beat < 13 ? beat : 25 - beat;
                        final double d = step * 1.12;
                        final bool limp = step % 7 >= 4;
                        pictures.add((
                          seat.dy + d,
                          _GroundFigure(
                            key: const ValueKey('billy-limp'),
                            feet: seat + Offset(-d, d + (limp ? 2 : 0)),
                            world: _campGround,
                            px: 1,
                            child: IgnorePointer(child: _Actor.topDown('stand-stage', beat < 13 ? 3 : 1, limp ? 7 : 6)),
                          ),
                        ));
                        continue;
                      }
                      pictures.add((
                        seat.dy,
                        Positioned(
                          key: ValueKey('seat-$i'),
                          left: seat.dx - 24,
                          top: seat.dy - 44,
                          width: 48,
                          height: 56,
                          child: IgnorePointer(child: _seated(context, i, tick, toss)),
                        ),
                      ));
                    }
                    if (onFoot) {
                      final bool moving = walk!.isAnimating;
                      final Offset feet = Offset.lerp(_campPosition(from), _campPosition(to), moving ? walk!.value : 1)!;
                      pictures.add((
                        feet.dy,
                        _GroundFigure(
                          key: const ValueKey('walking-camper'),
                          world: _campGround,
                          feet: feet,
                          px: 1,
                          child: IgnorePointer(child: _Actor.topDown('stand-dawn', direction, moving ? (walk!.value > .14 && walk!.value < .82 ? 6 + stride % 2 : 0) : _expression(tick, 5))),
                        ),
                      ));
                    }
                    pictures.sort((a, b) => a.$1.compareTo(b.$1));
                    return Stack(
                      children: [
                        if (!fallen && completed >= 3 && tick % 123 >= 24 && tick % 123 < 44)
                          Positioned(
                            left: 297 + (tick % 123 - 24) * 2,
                            top: 116,
                            width: 28,
                            height: 36,
                            child: IgnorePointer(
                              child: Opacity(opacity: .55 * math.sin(math.pi * (tick % 123 - 24) / 20), child: _Actor.topDown('shadow', 1, 6 + tick % 2)),
                            ),
                          ),
                        for (final picture in pictures) picture.$2,
                        if (!fallen && (vacant || circle != null))
                          Positioned.fill(
                            child: IgnorePointer(
                              child: CustomPaint(
                                painter: _CampManners(circle, tick, List.generate(6, position), completed),
                              ),
                            ),
                          ),
                        if (!fallen && !vacant)
                          Positioned.fill(
                            child: IgnorePointer(
                              child: CustomPaint(
                                key: ValueKey('coin-seat-$coinHolder'),
                                painter: _Traces(
                                  completed,
                                  tick,
                                  position(0),
                                  position(coinHolder),
                                  position(4),
                                  hold: gesture == _CampGesture.holdCoin || gesture == _CampGesture.sleeves,
                                  hide: gesture == _CampGesture.trick || gesture == _CampGesture.knocks,
                                ),
                              ),
                            ),
                          ),
                        if (gesture case final _CampGesture action)
                          Positioned.fill(
                            child: IgnorePointer(
                              child: CustomPaint(key: ValueKey('camp-${action.name}'), painter: _CampProps(action, moment, List.generate(6, position))),
                            ),
                          ),
                        if (toss >= 6 && toss < 18)
                          Positioned.fill(
                            child: IgnorePointer(child: CustomPaint(painter: _Twig(_seat(2), toss - 5))),
                          ),
                      ],
                    );
                  }

                  return onFoot ? AnimatedBuilder(animation: walk!, builder: (_, _) => cast()) : cast();
                },
              ),
              IgnorePointer(
                child: fallen ? const ColoredBox(color: Color(0x40112236)) : _SceneClock(builder: (tick) => CustomPaint(painter: _Nightfall(tick, chapter))),
              ),
              for (final int friend in pending)
                if (friend != speaker) Positioned(left: _seat(friend).dx + 5, top: _seat(friend).dy - 40, width: 13, height: 10, child: const _SpeechMark(pending: true)),
              if (speaker != null && (speaker != 5 || !onFoot)) Positioned(left: voicePosition.dx + 5, top: voicePosition.dy - 40, width: 13, height: 10, child: const _SpeechMark()),
              if (onCheck != null)
                for (int i = 0; i < 4; i++)
                  Positioned(
                    left: _rest(i).dx - 25,
                    top: _rest(i).dy - 20,
                    width: 50,
                    height: 40,
                    child: _SceneTarget(_campers[i], () => onCheck!(i), paintScale: paintScale),
                  ),
              if (onPerson != null)
                for (int i = 0; i < 6; i++)
                  if (i != 5 || !onFoot)
                    Positioned(
                      left: _seat(i).dx - (gesture == _CampGesture.room && i == 1 ? 31 : 19),
                      top: _seat(i).dy - 42,
                      width: gesture == _CampGesture.room && i == 1 ? 50 : 38,
                      height: 45,
                      child: _SceneTarget(i == _playerSeat ? strings.camp.yourSeat : strings.camp.speak(who: _campers[i]), () => onPerson!(i), paintScale: paintScale),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The release point is Jason's palm in the fourth firewood pose.
class _Twig extends CustomPainter {
  const _Twig(this.seat, this.tick);
  final Offset seat;
  final int tick;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint ink = Paint()..isAntiAlias = false;
    final Offset flame = _hearth - const Offset(0, 8);
    if (tick <= 5) {
      final double t = tick / 5;
      final Offset centre = Offset.lerp(seat - const Offset(15, 18), flame, t)! - Offset(0, 48 * t * (1 - t));
      canvas.translate(centre.dx.roundToDouble(), centre.dy.roundToDouble());
      canvas.rotate(.35 - t * math.pi);
      canvas.drawRect(const Rect.fromLTWH(-6, -1, 12, 2), ink..color = const Color(0xffc68a53));
      canvas.drawRect(const Rect.fromLTWH(-3, -4, 1, 4), ink..color = const Color(0xffe7ae6e));
    } else {
      final int age = tick - 5;
      for (int i = -2; i <= 2; i++) {
        final Offset spark = flame + Offset((i * age).toDouble(), age * (age / 3 - 5 + i.abs()));
        canvas.drawRect(spark & const Size(1.5, 2), ink..color = _lampLight.withValues(alpha: 1 - age / 8));
      }
    }
  }

  @override
  bool shouldRepaint(_Twig old) => tick != old.tick || seat != old.seat;
}

class _LastEmbers extends CustomPainter {
  const _LastEmbers();
  @override
  void paint(Canvas canvas, Size size) {
    // Let the firelit ground cool along with the fire, before drawing the coals.
    final Rect hearthLight = Rect.fromCenter(center: _hearth, width: 184, height: 172);
    final Paint dusk = Paint()
      ..shader = const RadialGradient(
        colors: [Color(0xc5172634), Color(0xb9172634), Color(0x00172634)],
        stops: [0, .38, 1],
      ).createShader(hearthLight);
    canvas.drawOval(hearthLight, dusk);
    final Paint coal = Paint()..isAntiAlias = false;
    for (final (x, y, w) in const [(-6, 1, 4), (0, 3, 3), (4, -1, 2)]) {
      canvas.drawRect(Rect.fromLTWH(_hearth.dx + x, _hearth.dy + y, w.toDouble(), 1), coal..color = const Color(0xffa45539));
    }
  }

  @override
  bool shouldRepaint(_LastEmbers old) => false;
}

/// Strength of the wind over the clearing at [tick], from a breeze (0) to a
/// gust (1). The pines, the lake and the blown needles share it.
double _gust(int tick) {
  final double t = tick / 8;
  return (.5 + .42 * math.sin(t * .29) + .22 * math.sin(t * .73 + 1.7)).clamp(0, 1).toDouble();
}

/// The painted clearing. Once its shader is ready, the pines lean in the
/// wind and the lake moves; until then, or where shaders are unavailable,
/// the painting stays still.
class _ClearingBackdrop extends StatefulWidget {
  const _ClearingBackdrop();
  @override
  State<_ClearingBackdrop> createState() => _ClearingBackdropState();
}

class _ClearingBackdropState extends State<_ClearingBackdrop> {
  static Future<_ClearingMotion?>? _loading;
  _ClearingMotion? motion;

  @override
  void initState() {
    super.initState();
    unawaited(
      (_loading ??= _ClearingMotion.load()).then((ready) {
        if (mounted && ready != null) {
          setState(() => motion = ready);
        }
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final _ClearingMotion? ready = motion;
    return ready == null ? const _Art(_camp, fit: BoxFit.fill) : _SceneClock(builder: (tick) => CustomPaint(painter: _ClearingPainter(ready, tick)));
  }
}

/// The wind shader with the painting and the map of what may move.
class _ClearingMotion {
  _ClearingMotion(this.shader, this.image, this.mask);
  final ui.FragmentShader shader;
  final ui.Image image;
  final ui.Image mask;

  static Future<_ClearingMotion?> load() async {
    try {
      final ui.FragmentProgram program = await ui.FragmentProgram.fromAsset('shaders/clearing.frag');
      final (ui.Image image, ui.Image mask) = await (_decode(_camp), _decode(_campMotion)).wait;
      return _ClearingMotion(program.fragmentShader(), image, mask);
    } on Object catch (error) {
      // Some renderers cannot run shaders. The still painting is complete on its own.
      debugPrint('The clearing stays still: $error');
      return null;
    }
  }

  static Future<ui.Image> _decode(String asset) async {
    final ByteData bytes = await rootBundle.load(asset);
    final ui.Codec codec = await ui.instantiateImageCodec(bytes.buffer.asUint8List(bytes.offsetInBytes, bytes.lengthInBytes));
    return (await codec.getNextFrame()).image;
  }
}

class _ClearingPainter extends CustomPainter {
  const _ClearingPainter(this.motion, this.tick);
  final _ClearingMotion motion;
  final int tick;

  // Every wave of the shader completes whole cycles in this many seconds,
  // so wrapping the clock never makes the trees jump.
  static const double _period = 200 * math.pi;

  @override
  void paint(Canvas canvas, Size size) {
    final ui.FragmentShader shader = motion.shader
      ..setFloat(0, 600)
      ..setFloat(1, 400)
      ..setFloat(2, (tick / 8) % _period)
      ..setFloat(3, _gust(tick))
      ..setImageSampler(0, motion.image)
      ..setImageSampler(1, motion.mask);
    canvas
      ..save()
      ..scale(size.width / 600, size.height / 400)
      ..drawRect(const Rect.fromLTWH(0, 0, 600, 400), Paint()..shader = shader)
      ..restore();
  }

  @override
  bool shouldRepaint(_ClearingPainter old) => tick != old.tick || motion != old.motion;
}

/// White flowers in the grass, where fireflies gather.
const _flowers = [Offset(287, 207), Offset(470, 136), Offset(505, 225), Offset(240, 287), Offset(387, 345), Offset(380, 24)];

class _CampElements extends CustomPainter {
  const _CampElements(this.tick, this.chapter);
  final int tick;
  final int chapter;
  @override
  void paint(Canvas canvas, Size size) {
    final Paint p = Paint()..isAntiAlias = false;
    // A log cracks now and then: the glow jumps and a few sparks burst out.
    final int sinceCrack = tick % 29;
    final int crack = tick ~/ 29;
    final bool cracking = (crack * 7) % 3 != 0 && sinceCrack < 9;
    final double heat = chapter >= 4 ? .55 : 1;
    // The glow and drifting sparks move independently of the eight flame poses.
    final double pulse = .5 + .5 * math.sin(tick * 1.1) + (cracking && sinceCrack < 2 ? .7 : 0);
    final Rect glow = Rect.fromCircle(center: _hearth, radius: 47 + 6 * pulse);
    p.shader = RadialGradient(colors: [Color.fromRGBO(255, 178, 70, .20 + pulse * .07), const Color(0x00ff993b)]).createShader(glow);
    canvas.drawOval(glow, p);
    p.shader = null;
    void pixel(double x, double y, double w, double h, Color color) => canvas.drawRect(Rect.fromLTWH(x.roundToDouble(), y.roundToDouble(), w, h), p..color = color);

    // Smoke climbs from the flame and leans with the wind.
    final double gust = _gust(tick);
    for (int i = 0; i < 5; i++) {
      final double t = ((tick + 13 * i) % 64) / 64;
      final double width = 2 + t * 7;
      pixel(
        _hearth.dx - width / 2 + math.sin(t * 5 + i) * 3 + t * (10 + 26 * gust),
        _hearth.dy - 24 - t * 70,
        width.roundToDouble(),
        2 + (t * 3).roundToDouble(),
        Color.fromRGBO(146, 158, 178, .16 * heat * math.sin(t * math.pi)),
      );
    }
    for (int i = 0; i < 6; i++) {
      final double t = ((tick + 9 * i) % 39) / 39;
      pixel(_hearth.dx + math.sin(t * 7 + i) * 6 + t * 13, _hearth.dy - 12 - t * 34, 1.5, 2, Color.fromRGBO(255, 202, 105, 1 - t));
    }
    if (cracking) {
      final double t = sinceCrack / 9;
      for (int i = 0; i < 5; i++) {
        final double angle = -math.pi / 2 + ((crack * 5 + i * 3) % 11 - 5) * .22;
        final double reach = (14 + (crack + i) % 4 * 5) * heat * t;
        pixel(_hearth.dx + math.cos(angle) * reach, _hearth.dy - 10 + math.sin(angle) * reach + 30 * t * t, 1, 1, Color.fromRGBO(255, 226, 150, 1 - t));
      }
    }

    // Open water north of the jetty. Only short fragments of the ripples catch light.
    const ripples = [Offset(464, 12), Offset(504, 31), Offset(528, 21), Offset(554, 45), Offset(579, 69)];
    for (int i = 0; i < ripples.length; i++) {
      final int phase = (tick + i * 3) % 25;
      final double crest = math.sin(phase * math.pi / 25);
      pixel(ripples[i].dx + phase ~/ 8, ripples[i].dy, 2 + (3 * crest).roundToDouble(), 1, Color.fromRGBO(96, 137, 171, .26 * crest));
    }

    // Fireflies drift around the flowers and light up in turn.
    for (int i = 0; i < 9; i++) {
      final Offset flower = _flowers[i % _flowers.length];
      final double t = tick / 8 + i * 2.3;
      final double glowing = math.sin(t * (.9 + i % 3 * .25) + i);
      if (glowing < .2) {
        continue;
      }
      final Offset fly = flower + Offset(math.sin(t * .43 + i) * 18, math.sin(t * .61 + i * 2) * 10 - 6);
      pixel(fly.dx - 1, fly.dy - 1, 3, 3, Color.fromRGBO(196, 240, 120, .18 * glowing));
      pixel(fly.dx, fly.dy, 1, 1, Color.fromRGBO(226, 255, 150, .9 * glowing));
    }

    // In a gust, needles torn from the pines cross the clearing.
    if (gust > .45) {
      for (int i = 0; i < 8; i++) {
        final double t = ((tick * (1.2 + i % 3 * .3) + i * 37) % 120) / 120;
        final double x = -20 + t * 640 + (i * 53) % 90;
        final double y = (i * 61) % 360 + t * 70 + math.sin(t * 20 + i) * 4;
        pixel(x, y, 2, 1, Color.fromRGBO(90, 120, 96, .7 * (gust - .45) / .55));
      }
    }
  }

  @override
  bool shouldRepaint(_CampElements old) => tick != old.tick || chapter != old.chapter;
}

/// The clearing is painted at dusk. With each tale the circle of firelight shrinks.
class _Nightfall extends CustomPainter {
  const _Nightfall(this.tick, this.chapter);
  final int tick;
  final int chapter;
  @override
  void paint(Canvas canvas, Size size) {
    final Rect field = Offset.zero & size;
    final int hour = chapter.clamp(0, 4);
    final double flicker = 1 + .03 * math.sin(tick * 1.3) + .02 * math.sin(tick * 2.9);
    final double reach = [180.0, 153.0, 132.0, 113.0, 95.0][hour] * flicker;
    final double depth = [.04, .13, .22, .32, .43][hour];
    final Paint shade = Paint()
      ..shader = RadialGradient(
        colors: [const Color(0x00050a14), Color.fromRGBO(5, 10, 22, depth * .55), Color.fromRGBO(5, 10, 22, depth)],
        stops: const [.35, .7, 1],
      ).createShader(Rect.fromCircle(center: _hearth, radius: reach));
    canvas.drawRect(field, shade);
  }

  @override
  bool shouldRepaint(_Nightfall old) => tick != old.tick || chapter != old.chapter;
}
