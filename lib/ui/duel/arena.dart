part of '../game_app.dart';

/// The duel seen from the side, on a strip of the room where the tale ends:
/// the player on the left, the antagonist facing them, and what is thrown,
/// flashed or broadcast between them.
class _SideArena extends StatelessWidget {
  const _SideArena({required this.controls, required this.s, required this.arriving, required this.c, required this.arena, required this.room, required this.act});
  final Session s;
  final bool arriving;
  final Confrontation c;
  final Rect arena;
  final StageRoom room;
  final ValueChanged<int> act;

  final double controls;

  /// Room pixels shown across the arena.
  static const double span = 256;

  /// Feet of the player and of the antagonist, in room pixels from the left of the strip.
  (double, double) get _places => switch (c.duel) {
    Duel.noir => (40 + 150 * math.min(c.score, c.goal) / c.goal, 214),
    Duel.stage => (78 + [-22.0, 0.0, 22.0][c.lastAction], 186),
    Duel.circus => (_ring(c.lastAction), 226),
    Duel.forest || Duel.radio => (56, 150 + c.signal * 6.0),
  };

  @override
  Widget build(BuildContext context) {
    final double feet = arena.height - controls - 8;
    final double worldScale = math.max(feet / Stage.floor, arena.width / room.width);
    final double camera = (room.width - arena.width / worldScale) / 2;
    final _Lens set = _Lens(worldScale, camera, feet - Stage.floor * worldScale);
    final double scale = math.min(worldScale, math.min(arena.width / 112, math.max(1, (feet - 64) / 84)));
    final double view = arena.width / scale;
    // Keep a full figure at each end even when the beats move it to the last ring.
    final double spacing = math.min(1, (view - 32) / (span - 32));
    final _Lens lens = _Lens(scale, (span * spacing - view) / 2, feet - Stage.floor * scale);
    final (double hero, double foe) = _places;
    final Duration time = MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 180);
    final String backdrop = room.image(s.seen);
    return Stack(
      fit: StackFit.expand,
      clipBehavior: Clip.hardEdge,
      children: [
        set.place(0, 0, room.width.toDouble(), Stage.height.toDouble(), _Art(backdrop, fit: BoxFit.fill), key: const ValueKey('duel-backdrop')),
        // Keep the walk plane above the controls. Continue the illustrated
        // foreground beneath it, including on windows taller than the set.
        Positioned(
          left: 0,
          right: 0,
          top: feet,
          bottom: 0,
          child: ClipRect(
            child: LayoutBuilder(
              builder: (_, box) {
                final double depth = box.maxHeight / (Stage.height - Stage.floor);
                return Stack(
                  clipBehavior: Clip.hardEdge,
                  children: [
                    Positioned(
                      left: -camera * worldScale,
                      top: -Stage.floor * depth,
                      width: room.width * worldScale,
                      height: Stage.height * depth,
                      child: _Art(backdrop, fit: BoxFit.fill),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
        Positioned.fill(
          child: _SceneClock(
            builder: (tick) => Stack(
              clipBehavior: Clip.hardEdge,
              children: [
                Positioned.fill(
                  child: CustomPaint(painter: _Lamps(room, set, tick, trembling: c.duel == Duel.noir && c.flash)),
                ),
                if (c.duel == Duel.circus) Positioned.fill(child: CustomPaint(painter: _SideRings(lens, spacing))),
                _figure(lens, spacing * foe, _foe(tick), time, key: const ValueKey('duel-foe')),
                _figure(
                  lens,
                  spacing * hero,
                  _Actor.side(s.story.id, _heroFacing, c.caught ? 5 : (c.duel == Duel.stage && c.lastAction == 1 ? 4 : _expression(tick, c.turn, speaking: c.duel == Duel.radio))),
                  time,
                  key: const ValueKey('duel-player'),
                ),
                if (c.duel == Duel.circus)
                  Positioned.fill(
                    child: IgnorePointer(
                      child: Semantics(
                        container: true,
                        liveRegion: true,
                        label: c.caught || c.won ? null : _describeThrows(c.score),
                        child: TweenAnimationBuilder<double>(
                          key: ObjectKey(c),
                          duration: time == Duration.zero ? time : const Duration(milliseconds: 380),
                          tween: Tween(end: c.won ? c.score - .55 : c.score + (c.caught ? .45 : 0)),
                          builder: (_, beat, _) => CustomPaint(painter: _SideJuggling(beat, lens, spacing)),
                        ),
                      ),
                    ),
                  ),
                if (c.duel == Duel.radio)
                  Positioned.fill(
                    child: IgnorePointer(child: CustomPaint(painter: _Airwaves(lens, spacing * hero + 10, spacing * foe - 10, c.signal, tick))),
                  ),
                if (c.duel == Duel.noir && c.flash)
                  const Positioned.fill(
                    child: IgnorePointer(child: ColoredBox(color: Color(0x40fff4b8))),
                  ),
                if (c.duel == Duel.circus && !c.won && !c.caught)
                  for (int lane = 0; lane < 3; lane++)
                    lens.place(
                      (_ring(lane) - 20) * spacing,
                      Stage.floor - 40,
                      40 * spacing,
                      48,
                      GestureDetector(excludeFromSemantics: true, behavior: HitTestBehavior.opaque, onTap: () => act(lane)),
                    ),
                if (c.caught)
                  const Positioned.fill(
                    child: IgnorePointer(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: RadialGradient(colors: [Color(0x47a0202a), Color(0x99600a14)], stops: [.3, 1]),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        if (c.turn == 0 && !c.caught && c.feedback.isEmpty)
          Positioned.fill(child: IgnorePointer(child: _DuelSpeech(s, arriving, lens.at(spacing * (c.duel == Duel.radio ? hero : foe), _Bubble.head)))),
      ],
    );
  }

  int get _heroFacing => switch (c.duel) {
    Duel.stage => const [3, 0, 1][c.lastAction],
    Duel.circus => 0,
    Duel.noir || Duel.forest || Duel.radio => 1,
  };

  Widget _figure(_Lens lens, double x, Widget child, Duration time, {Key? key}) => AnimatedPositioned(
    key: key,
    duration: time,
    left: (x - 16 - lens.camera) * lens.scale,
    top: lens.top + (Stage.floor - 45) * lens.scale,
    width: 32 * lens.scale,
    height: 48 * lens.scale,
    child: IgnorePointer(child: child),
  );

  /// The antagonist: the photographer's flash, the mirrored mask, the
  /// juggling clown, or the voice that is only half there.
  Widget _foe(int tick) {
    if (c.won) {
      return _LastGesture(c.duel);
    }
    switch (c.duel) {
      case Duel.noir:
        return _Actor.side('blanc-camera', 3, c.flash ? 5 : (tick % 15 < 5 ? 4 : 0));
      case Duel.stage:
        final List<int> phrase = Confrontation.phrases[math.min(c.score, 3)];
        final int gesture = phrase[tick ~/ 6 % phrase.length];
        // The mask mirrors the phrase: its left is the player's right.
        return Transform.translate(
          offset: Offset([14.0, 0.0, -14.0][gesture], 0),
          child: _Actor.side('mask', [1, 0, 3][gesture], gesture == 1 ? 4 : 6 + tick % 4),
        );
      case Duel.circus:
        return _Actor.side('clown', 3, tick % 8 < 4 ? 5 : 4);
      case Duel.forest || Duel.radio:
        return Opacity(
          opacity: .45 + .2 * math.sin(tick * .7),
          child: ColorFiltered(colorFilter: const ColorFilter.mode(Color(0xff6895a8), BlendMode.srcATop), child: _Actor.side('radio', 3, _expression(tick, 4, speaking: true))),
        );
    }
  }
}

/// Let the antagonist finish the action before the cut to the fire.
class _LastGesture extends StatelessWidget {
  const _LastGesture(this.duel);
  final Duel duel;
  @override
  Widget build(BuildContext context) => _SceneClock(
    lastTick: 12,
    builder: (tick) {
      final double t = MediaQuery.disableAnimationsOf(context) ? 1 : (tick / 12).clamp(0, 1);
      return switch (duel) {
        Duel.noir => FractionalTranslation(
          translation: Offset(.32 * t, 0),
          child: _Actor.side(
            t < .32 ? 'blanc-camera' : 'blanc',
            t < .67 ? 3 : 2,
            t < .32
                ? 4
                : t < .75
                ? 6 + tick % 4
                : 0,
          ),
        ),
        Duel.stage => Opacity(opacity: 1 - t, child: const _Actor.side('mask', 0, 4)),
        Duel.circus => _Actor.side(
          'clown',
          3,
          t < .32
              ? 5
              : t < .62
              ? 4
              : 0,
        ),
        Duel.radio => Opacity(opacity: .45 + .55 * t, child: _Actor.side('radio', t < .6 ? 3 : 0, tick.isOdd && t < 1 ? 3 : 0)),
        Duel.forest => const SizedBox.shrink(),
      };
    },
  );
}

/// Middle of the chalk ring [lane] of the circus duel, from the left of the strip.
double _ring(int lane) => 128 + (lane - 1) * 44.0;

/// Chalk rings on the boards where the juggled balls land.
class _SideRings extends CustomPainter {
  const _SideRings(this.lens, this.spacing);
  final _Lens lens;
  final double spacing;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint chalk = Paint()
      ..color = _paper.withValues(alpha: .8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = math.max(1, lens.scale * .8);
    for (int lane = 0; lane < 3; lane++) {
      final Offset centre = lens.at(_ring(lane) * spacing, Stage.floor + 1);
      canvas.drawOval(Rect.fromCenter(center: centre, width: 30 * lens.scale * spacing, height: 5 * lens.scale), chalk);
    }
  }

  @override
  bool shouldRepaint(_SideRings old) => lens.scale != old.lens.scale || spacing != old.spacing;
}

/// The three balls of the circus duel, thrown in arcs between the rings.
class _SideJuggling extends CustomPainter {
  const _SideJuggling(this.beat, this.lens, this.spacing);
  final double beat;
  final _Lens lens;
  final double spacing;
  static const List<Color> _colors = [_ember, Color(0xff67ccc6), Color(0xffe36e7c)];

  @override
  void paint(Canvas canvas, Size size) {
    final double u = lens.scale;
    double lane(int i) => _ring(i) * spacing;
    for (int ball = 0; ball < 3; ball++) {
      final CircusFlight flight = Confrontation.circusFlight(ball, beat);
      Offset point(double t) => lens.at(lane(flight.from) + (lane(flight.to) - lane(flight.from)) * t, Stage.floor - 4 - 300 * t * (1 - t));
      for (int i = 3; i > 0; i--) {
        final double t = flight.progress - .047 * i;
        if (t >= 0) {
          canvas.drawRect(Rect.fromCenter(center: point(t), width: (4 - i) * u, height: (4 - i) * u), Paint()..color = _colors[ball].withValues(alpha: .7));
        }
      }
      final Offset centre = point(flight.progress);
      canvas
        ..drawRect(Rect.fromCenter(center: centre, width: 7 * u, height: 7 * u), Paint()..color = _ink)
        ..drawRect(Rect.fromCenter(center: centre, width: 5 * u, height: 5 * u), Paint()..color = _colors[ball])
        ..drawRect(Rect.fromLTWH(centre.dx - 2 * u, centre.dy - 2 * u, u * 1.5, u * 1.5), Paint()..color = _paper);
    }
  }

  @override
  bool shouldRepaint(_SideJuggling old) => beat != old.beat || lens.scale != old.lens.scale || spacing != old.spacing;
}

/// The carrier between the operator and the voice: in tune it runs flat,
/// off tune it wavers more with each step away.
class _Airwaves extends CustomPainter {
  const _Airwaves(this.lens, this.from, this.to, this.signal, this.tick);
  final _Lens lens;
  final double from;
  final double to;
  final int signal;
  final int tick;

  @override
  void paint(Canvas canvas, Size size) {
    final Path wave = Path();
    final double amplitude = 2 + signal.abs() * 5.0;
    for (double x = from; x <= to; x += 2) {
      final Offset p = lens.at(x, Stage.floor - 30 + amplitude * math.sin((x - from) * (.12 + signal.abs() * .05) - tick * .5));
      x == from ? wave.moveTo(p.dx, p.dy) : wave.lineTo(p.dx, p.dy);
    }
    canvas.drawPath(
      wave,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = math.max(1, lens.scale)
        ..color = (signal == 0 ? _lampLight : _quiet).withValues(alpha: .8),
    );
  }

  @override
  bool shouldRepaint(_Airwaves old) => tick != old.tick || signal != old.signal || lens.scale != old.lens.scale;
}

/// Spoken positions of the same three balls that the arena animates.
String _describeThrows(int score) {
  final List<String> origins = [strings.juggling.fromLeft, strings.juggling.fromCenter, strings.juggling.fromRight];
  final List<String> destinations = [strings.juggling.toLeft, strings.juggling.toCenter, strings.juggling.toRight];
  final List<String> names = [strings.juggling.amber, strings.juggling.turquoise, strings.juggling.pink];
  return List.generate(3, (ball) {
    final CircusFlight flight = Confrontation.circusFlight(ball, score.toDouble());
    final String motion = flight.progress < .4
        ? strings.juggling.rising
        : flight.progress < .6
        ? strings.juggling.apex
        : strings.juggling.falling;
    return strings.juggling.flight(origin: origins[flight.from], ball: names[ball], motion: motion, destination: destinations[flight.to]);
  }).join(' ');
}

/// The taunt and the fighter use the same camera, even in a narrow arena.
class _DuelSpeech extends StatelessWidget {
  const _DuelSpeech(this.s, this.arriving, this.anchor);
  final Session s;
  final bool arriving;
  final Offset anchor;
  @override
  Widget build(BuildContext context) {
    final bool still = MediaQuery.disableAnimationsOf(context);
    final int start = arriving && !still ? 9 : 0;
    final String name = s.story.id == 'forest' ? s.story.who : _residentFor(s.story.rooms[s.story.finale], s.story.transition.id)?.name ?? strings.staging.hero;
    return _SceneClock(
      lastTick: start + 57,
      builder: (tick) => still || tick >= start && tick < start + 57 ? _Bubble(name: name, text: strings.staging.challenge[s.story.id]!, anchor: anchor) : const SizedBox.shrink(),
    );
  }
}
