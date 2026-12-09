part of '../game_app.dart';

/// Jason's duel is the only board played on a grid. Its six columns
/// determine both hit positions in the rules and sprite positions here.
class _ForestBoard extends StatelessWidget {
  const _ForestBoard({required this.c, required this.arena, required this.backdrop});
  final Confrontation c;
  final Rect arena;
  final String backdrop;

  @override
  Widget build(BuildContext context) {
    final double unit = arena.width / 6;
    final Duration time = MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 180);
    return Stack(
      fit: StackFit.expand,
      children: [
        _Art(backdrop),
        const ColoredBox(color: Color(0x35070d12)),
        Positioned.fromRect(
          rect: arena.inflate(8),
          child: const CustomPaint(painter: _PixelFrame(fill: _ink, unit: 3)),
        ),
        Positioned.fromRect(
          rect: arena,
          child: const _Art('assets/exploration/rooms/forest-floor.png', fit: BoxFit.fill),
        ),
        Positioned.fromRect(
          rect: arena,
          child: CustomPaint(
            painter: _Thicket(bell: !c.bell, firstSteps: c.turn == 0),
          ),
        ),
        AnimatedPositioned(
          duration: time,
          left: arena.left + (c.shadow % 6 + .05) * unit,
          top: arena.top + (c.shadow ~/ 6 - .07) * unit,
          width: unit * .9,
          height: unit * 1.05,
          child: _SceneClock(
            builder: (tick) => DecoratedBox(
              // A cold halo keeps the hooded figure readable against the brambles.
              decoration: BoxDecoration(
                gradient: RadialGradient(colors: [Color.fromRGBO(150, 90, 220, .45 + .1 * math.sin(tick * .5)), const Color(0x009060dc)], stops: const [.15, .75]),
              ),
              child: _Actor.topDown(
                'shadow',
                _look(Offset((c.shadow % 6).toDouble(), (c.shadow ~/ 6).toDouble()), Offset((c.hiker % 6).toDouble(), (c.hiker ~/ 6).toDouble())),
                _expression(tick, 4),
              ),
            ),
          ),
        ),
        AnimatedPositioned(
          duration: time,
          left: arena.left + (c.hiker % 6 + .10) * unit,
          top: arena.top + (c.hiker ~/ 6 - .11) * unit,
          width: .8 * unit,
          height: .94 * unit,
          child: _SceneClock(builder: (tick) => _Actor.topDown('stand-forest', 2, _expression(tick, c.turn))),
        ),
        if (c.caught)
          Positioned.fromRect(
            rect: arena,
            child: const IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(colors: [Color(0x47a0202a), Color(0x99600a14)], stops: [.3, 1]),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// The forest board: brambles, the exit trail and the bell, on a 6 × 6 grid.
class _Thicket extends CustomPainter {
  const _Thicket({required this.bell, this.firstSteps = false});
  final bool firstSteps;
  final bool bell;
  @override
  void paint(Canvas canvas, Size size) {
    final double cell = size.width / 6;
    final double px = cell / 16;
    final Paint p = Paint()..isAntiAlias = false;
    for (int y = 0; y < 6; y++) {
      for (int x = 0; x < 6; x++) {
        final Rect r = Rect.fromLTWH(x * cell, y * cell, cell, cell);
        final String mark = Confrontation.wood[y][x];
        p.color = (x + y).isEven ? const Color(0x2a06120c) : const Color(0x14000000);
        canvas.drawRect(r, p);
        p.color = const Color(0x2ee8f0d0);
        canvas
          ..drawRect(Rect.fromLTWH(r.left, r.top, cell, px * .6), p)
          ..drawRect(Rect.fromLTWH(r.left, r.top, px * .6, cell), p);
        if (firstSteps && y == 5 && x <= 1) {
          // The same ochre bootprints are visible from the lookout.
          p.color = _ember;
          for (final (dx, dy) in const [(3, 5), (9, 9)]) {
            canvas.drawRect(Rect.fromLTWH(r.left + dx * px, r.top + dy * px, 4 * px, 2 * px), p);
            canvas.drawRect(Rect.fromLTWH(r.left + (dx - 2) * px, r.top + dy * px, px, 2 * px), p);
          }
        }
        if (mark == '#') {
          // A bramble: three overlapping thorny bushes with a pixel outline and berries.
          void blob(double cx, double cy, double radius, Color color) {
            p.color = color;
            for (double dy = -radius; dy <= radius; dy++) {
              final double half = (math.sqrt(math.max(0, radius * radius - dy * dy))).roundToDouble();
              canvas.drawRect(Rect.fromLTWH(r.left + (cx - half) * px, r.top + (cy + dy) * px, half * 2 * px, px), p);
            }
          }

          p.color = const Color(0x55000000);
          canvas.drawRect(Rect.fromLTWH(r.left + px * 2, r.top + px * 12, px * 12, px * 2), p);
          for (final (cx, cy, rad) in const [(5.0, 9.0, 4.0), (11.0, 9.0, 4.0), (8.0, 5.5, 4.5)]) {
            blob(cx, cy, rad + 1, _ink);
          }
          for (final (cx, cy, rad) in const [(5.0, 9.0, 4.0), (11.0, 9.0, 4.0), (8.0, 5.5, 4.5)]) {
            blob(cx, cy, rad, const Color(0xff1d3b28));
            blob(cx - 1, cy - 1, rad - 2, const Color(0xff2f5a35));
          }
          p.color = const Color(0xff6d9a4f);
          for (final (bx, by) in const [(6.0, 3.0), (3.0, 7.0), (12.0, 7.0)]) {
            canvas.drawRect(Rect.fromLTWH(r.left + bx * px, r.top + by * px, px, px), p);
          }
          p.color = const Color(0xffd0405a);
          for (final (bx, by) in const [(5.0, 10.0), (10.0, 6.0), (11.0, 10.0)]) {
            canvas.drawRect(Rect.fromLTWH(r.left + bx * px, r.top + by * px, px * 1.5, px * 1.5), p);
          }
        } else if (mark == 'E') {
          p.color = const Color(0x55ffb16e);
          canvas.drawRect(r.deflate(px), p);
          // Trail flag on a pole.
          p.color = _ink;
          canvas.drawRect(Rect.fromLTWH(r.left + px * 5, r.top + px * 2, px * 1.5, px * 12), p);
          p.color = _ember;
          canvas.drawRect(Rect.fromLTWH(r.left + px * 6.5, r.top + px * 2.5, px * 6, px * 4), p);
          p.color = _emberDeep;
          canvas.drawRect(Rect.fromLTWH(r.left + px * 6.5, r.top + px * 5, px * 6, px * 1.5), p);
        } else if (mark == 'B' && bell) {
          // Brass bell.
          p.color = _ink;
          canvas.drawRect(Rect.fromLTWH(r.left + px * 4, r.top + px * 4, px * 8, px * 9), p);
          p.color = const Color(0xffe6c45f);
          canvas
            ..drawRect(Rect.fromLTWH(r.left + px * 6, r.top + px * 5, px * 4, px * 2), p)
            ..drawRect(Rect.fromLTWH(r.left + px * 5, r.top + px * 7, px * 6, px * 4), p);
          p.color = const Color(0xfffff0b0);
          canvas.drawRect(Rect.fromLTWH(r.left + px * 6, r.top + px * 7, px, px * 3), p);
          p.color = const Color(0xff7a5a20);
          canvas.drawRect(Rect.fromLTWH(r.left + px * 7, r.top + px * 11, px * 2, px * 1.5), p);
        }
      }
    }
  }

  @override
  bool shouldRepaint(_Thicket old) => bell != old.bell || firstSteps != old.firstSteps;
}

/// The lookout shows the actual clearing before the player has to cross it.
class _LookoutView extends StatelessWidget {
  const _LookoutView();
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Center(
        child: SizedBox.square(
          dimension: 144,
          child: Stack(
            fit: StackFit.expand,
            children: [
              _Art('assets/exploration/rooms/forest-floor.png', fit: BoxFit.fill),
              CustomPaint(painter: _Thicket(bell: true, firstSteps: true)),
            ],
          ),
        ),
      ),
      const SizedBox(height: 8),
      Text(strings.encounter.forestSurvey, style: _prose(16)),
    ],
  );
}
