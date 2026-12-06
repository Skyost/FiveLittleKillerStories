part of '../game_app.dart';

// Coordinates on the 600 × 400 background, at the center of each seat.
const _seats = [Offset(402, 192), Offset(349, 214), Offset(457, 214), Offset(349, 274), Offset(456, 274), Offset(402, 307)];
const _hearth = Offset(402, 239);

/// The sixth seat, the player's, facing the storytellers across the fire.
const _playerSeat = 5;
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
int _meeting(int person) => _campCell(_seats[person] + const Offset(0, 16));

class _CampWorld extends StatelessWidget {
  const _CampWorld(
    this.chapter, {
    this.speaker,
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
    this.pending = const {},
  });
  final int chapter;

  /// Friends with a question the player has not asked yet.
  final Set<int> pending;

  /// After the fifth tale: the four storytellers lie on the moss and Adrian
  /// stands among them, his finger on the transmit button.
  final bool fallen;
  final bool hatOff;
  final int? speaker;
  final ValueChanged<int>? onPerson;
  final ValueChanged<int>? onGround;
  final AnimationController? walk;
  final int from;
  final int to;
  final int direction;
  final int stride;
  final bool onFoot;

  /// A storyteller slumped off their log, or Adrian on his feet.
  Widget _fall(int i, int tick) {
    final Offset seat = _seats[i];
    if (i >= 4) {
      final Offset feet = seat + (i == 4 ? const Offset(-13, -17) : const Offset(31, 6));
      return Positioned(
        key: ValueKey('seat-$i'),
        left: feet.dx - 24,
        top: feet.dy - 50,
        width: 48,
        height: 56,
        child: IgnorePointer(child: _Actor.topDown('stand-${chapterIds[i]}', i == _playerSeat ? 2 : 0, tick % 43 == i ? 1 : 0)),
      );
    }
    // Each body fits on a clear patch of moss beyond the silhouette of
    // its log. Rotating a standing sprite about its seat leaves it on the wood.
    final Offset rest = seat + const [Offset(0, -25), Offset(-14, -25), Offset(12, -25), Offset(-13, 26)][i];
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
    final double light = [1.0, 1.0, .90, .78, .66][chapter.clamp(0, 4)];
    return ClipRect(
      child: FittedBox(
        fit: BoxFit.cover,
        alignment: const Alignment(.47, .16),
        child: SizedBox(
          width: 600,
          height: 400,
          child: Stack(
            fit: StackFit.expand,
            children: [
              // A plain tint, rather than a color filter layer, so every renderer
              // lights the oversized background identically up to its edges.
              const _Art(_camp, fit: BoxFit.fill),
              ColoredBox(color: Color.fromRGBO(4, 10, 26, 1 - light.clamp(0, 1))),
              if (onGround != null) GestureDetector(excludeFromSemantics: true, behavior: HitTestBehavior.opaque, onTapUp: (event) => onGround!(_campCell(event.localPosition))),
              IgnorePointer(
                child: fallen ? const CustomPaint(key: ValueKey('camp-embers'), painter: _LastEmbers()) : _SceneClock(builder: (tick) => CustomPaint(painter: _CampElements(tick, chapter))),
              ),
              _SceneClock(
                builder: (tick) {
                  Widget cast() {
                    final pictures = <(double, Widget)>[];
                    for (int i = 0; i < 6; i++) {
                      if (i == _playerSeat && onFoot) {
                        continue;
                      }
                      final Offset seat = _seats[i];
                      if (fallen) {
                        pictures.add((seat.dy, _fall(i, tick)));
                        continue;
                      }
                      final int focus = speaker ?? (tick ~/ 50) % 5;
                      // The hips stay planted across the log, looking into the circle.
                      final int facing = _look(seat, _hearth);
                      final int pose = _expression(tick, i, speaking: focus == i);
                      pictures.add((
                        seat.dy,
                        Positioned(
                          key: ValueKey('seat-$i'),
                          left: seat.dx - 24,
                          top: seat.dy - 44,
                          width: 48,
                          height: 56,
                          child: IgnorePointer(child: hatOff && i == 0 ? _Actor.campStrip('freddy-bareheaded', pose, columns: 6) : _Actor.topDown(chapterIds[i], facing, pose)),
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
                    return Stack(children: [for (final picture in pictures) picture.$2]);
                  }

                  return onFoot ? AnimatedBuilder(animation: walk!, builder: (_, _) => cast()) : cast();
                },
              ),
              IgnorePointer(
                child: fallen ? const ColoredBox(color: Color(0x40112236)) : _SceneClock(builder: (tick) => CustomPaint(painter: _Nightfall(tick, chapter))),
              ),
              for (final int friend in pending)
                if (friend != speaker) Positioned(left: _seats[friend].dx + 10, top: _seats[friend].dy - 47, width: 13, height: 10, child: const _SpeechMark(pending: true)),
              if (speaker != null && (speaker != 5 || !onFoot))
                Positioned(left: _seats[speaker!].dx + 10, top: _seats[speaker!].dy - (fallen && speaker == 4 ? 53 : 47), width: 13, height: 10, child: const _SpeechMark()),
              if (onPerson != null)
                for (int i = 0; i < 6; i++)
                  if (i != 5 || !onFoot)
                    Positioned(
                      left: _seats[i].dx - 19,
                      top: _seats[i].dy - 42,
                      width: 38,
                      height: 45,
                      child: Semantics(
                        button: true,
                        label: _campers[i],
                        child: GestureDetector(behavior: HitTestBehavior.opaque, onTap: () => onPerson!(i)),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LastEmbers extends CustomPainter {
  const _LastEmbers();
  @override
  void paint(Canvas canvas, Size size) {
    final Paint coal = Paint()..isAntiAlias = false;
    for (final (x, y, w) in const [(-6, 1, 4), (0, 3, 3), (4, -1, 2)]) {
      canvas.drawRect(Rect.fromLTWH(_hearth.dx + x, _hearth.dy + y, w.toDouble(), 1), coal..color = const Color(0xffa45539));
    }
  }

  @override
  bool shouldRepaint(_LastEmbers old) => false;
}

class _CampElements extends CustomPainter {
  const _CampElements(this.tick, this.chapter);
  final int tick;
  final int chapter;
  @override
  void paint(Canvas canvas, Size size) {
    final Paint p = Paint()..isAntiAlias = false;
    // The light pools inside the clearing. Each row makes a two-pixel step in the flame.
    final double pulse = .5 + .5 * math.sin(tick * 1.1);
    final Rect glow = Rect.fromCircle(center: _hearth, radius: 47 + 6 * pulse);
    p.shader = RadialGradient(colors: [Color.fromRGBO(255, 178, 70, .20 + pulse * .07), const Color(0x00ff993b)]).createShader(glow);
    canvas.drawOval(glow, p);
    p.shader = null;
    void pixel(double x, double y, double w, double h, Color color) => canvas.drawRect(Rect.fromLTWH(x, y, w, h), p..color = color);
    final int frame = tick % 8;
    for (final offset in [-6, 6]) {
      final int tongue = 6 + (frame + (offset < 0 ? 1 : 4)) % 6;
      for (int y = 0; y < tongue; y++) {
        final double w = 1 + (tongue - y) / 3;
        pixel(_hearth.dx + offset + (y / 4).round() * (offset < 0 ? -1 : 1), _hearth.dy - 2 - y * 1.6, w.floorToDouble() + 1, 2, const Color(0xffdf6c26));
      }
    }
    for (int layer = 0; layer < 3; layer++) {
      final Color color = [const Color(0xffc95728), const Color(0xffff9e37), const Color(0xffffe28a)][layer];
      final int height = [15, 11, 7][layer] + const [0, 1, 3, 2, 0, -1, 1, 2][(frame + layer) % 8] - (chapter >= 4 ? 3 : 0);
      for (int y = 0; y < height; y++) {
        final double u = y / height;
        final double width = (10 - layer * 2) * (1 - u) + 1;
        final int drift = (math.sin(y * .30 + frame * .8) * u * 3).round();
        pixel(_hearth.dx - width.floor() + drift, _hearth.dy - y * 1.7, width.floor() * 2, 2, color);
      }
    }
    for (int i = 0; i < 6; i++) {
      final double t = ((tick + 9 * i) % 39) / 39;
      pixel((_hearth.dx + math.sin(t * 7 + i) * 6 + t * 13).roundToDouble(), (_hearth.dy - 12 - t * 34).roundToDouble(), 1.5, 2, Color.fromRGBO(255, 202, 105, 1 - t));
    }
    for (int i = 0; i < 12; i++) {
      final int phase = (tick + i * 3) % 25;
      final double x = 445.0 + (i * 29) % 139;
      final double y = 5.0 + (i * 7) % 29;
      pixel(x + phase ~/ 5, y, 3.0 + phase % 6, 1, Color.fromRGBO(178, 241, 219, .1 + .45 * math.sin(phase * math.pi / 25)));
    }
  }

  @override
  bool shouldRepaint(_CampElements old) => tick != old.tick || chapter != old.chapter;
}

/// The hour of the evening: a warm haze at first, then darkness closing in
/// around the fire as each tale is told.
class _Nightfall extends CustomPainter {
  const _Nightfall(this.tick, this.chapter);
  final int tick;
  final int chapter;
  @override
  void paint(Canvas canvas, Size size) {
    final Rect field = Offset.zero & size;
    final int hour = chapter.clamp(0, 4);
    if (hour == 0) {
      canvas.drawRect(field, Paint()..color = const Color(0x1cffa94d));
      return;
    }
    final double flicker = 1 + .03 * math.sin(tick * 1.3) + .02 * math.sin(tick * 2.9);
    final double reach = [0.0, 190.0, 150.0, 120.0, 95.0][hour] * flicker;
    final double depth = [0.0, .26, .42, .56, .68][hour];
    final Paint shade = Paint()
      ..shader = RadialGradient(
        colors: [const Color(0x00050a14), Color.fromRGBO(5, 10, 22, depth * .55), Color.fromRGBO(5, 10, 22, depth)],
        stops: const [.35, .7, 1],
      ).createShader(Rect.fromCircle(center: _hearth, radius: reach));
    canvas.drawRect(field, shade);
    if (hour == 1) {
      canvas.drawRect(field, Paint()..color = const Color(0x14c0507a));
    }
  }

  @override
  bool shouldRepaint(_Nightfall old) => tick != old.tick || chapter != old.chapter;
}
