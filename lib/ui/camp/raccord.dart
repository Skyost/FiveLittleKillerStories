part of '../game_app.dart';

/// The first twenty frames of a tale belong to the teller. The shot below
/// keeps running, including the hand-off, subtitles and the skip control.
class _MatchCut extends StatelessWidget {
  const _MatchCut(this.chapter, this.tick);
  final int chapter;
  final int tick;
  @override
  Widget build(BuildContext context) {
    final double t = tick / 20;
    final double open = _part(t, .45, 1);
    final bool water = chapter == 2;
    final double opacity = 1 - _part(t, water ? .38 : .5, 1);
    return Stack(
      fit: StackFit.expand,
      children: [
        Opacity(
          opacity: opacity,
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (water)
                _LakeSurface(t, false)
              else ...[
                const Positioned(left: -258, top: -151, width: 600, height: 400, child: _Art(_camp)),
                const ColoredBox(color: Color(0x63060b10)),
                if (chapter == 1) Positioned(left: 56, top: 0, width: 176, height: 176, child: _Actor.vignette(3, [0, 1, 2, 3, 2, 1][tick % 6])),
                if (chapter == 3) Positioned(left: 92, top: 38, width: 104, height: 118, child: _Actor.topDown('circus', 0, tick < 4 ? 4 : 5)),
                if (chapter == 0 || chapter == 4) Positioned(left: 127, top: 54 - 24 * open, width: 34, height: 36, child: _Actor.campStrip('flame', tick % 8, columns: 16)),
              ],
            ],
          ),
        ),
        CustomPaint(painter: _ChangeOfLight(chapter, t)),
      ],
    );
  }
}

class _ChangeOfLight extends CustomPainter {
  const _ChangeOfLight(this.chapter, this.t);
  final int chapter;
  final double t;
  @override
  void paint(Canvas canvas, Size size) {
    final Paint ink = Paint()..isAntiAlias = false;
    void box(num x, num y, num w, num h, Color c) => canvas.drawRect(Rect.fromLTWH(x.roundToDouble(), y.roundToDouble(), w.toDouble(), h.toDouble()), ink..color = c);
    final double u = Curves.easeInOut.transform(_part(t, .19, .95));
    final double finish = 1 - _part(t, .78, 1);
    switch (chapter) {
      case 0:
        final double y = 70 - 37 * u;
        final double r = 12 + 36 * math.sin(math.pi * u);
        for (int i = 1; i <= 5; i++) {
          canvas.drawCircle(Offset(144, y), r * i / 2, ink..color = _lampLight.withValues(alpha: .15 * finish));
        }
        final Color iron = _ink.withValues(alpha: u * finish);
        box(115, y - 14, 31, 3, iron);
        box(114, y - 14, 3, 144, iron);
        box(134, y - 9, 20, 19, iron);
        box(137, y - 6, 14, 12, _lampLight.withValues(alpha: u * finish));
        box(143, y - 6, 2, 12, iron);
      case 1:
        // Billy's hands close. In the next row the audience answers.
        for (int i = -3; i <= 3; i++) {
          final double q = _part(t, .27 + i.abs() * .05, .65);
          final double rise = q * (1 - _part(t, .76, 1));
          final double y = 153 - rise * (43 - (i.isEven ? 8 : 0));
          final double spread = (3 + math.cos((t * 6 + i * .1) * math.pi) * 3) * rise;
          for (final int d in [-1, 1]) {
            final double x = 141 + i * 35 + d * (4 + spread);
            box(x - 1, y + 8, 8, 50, _ink);
            box(x, y + 5, 6, 6, _parchment);
            box(x, y, 6, 8, _emberDeep);
            for (int j = 0; j < 3; j++) {
              box(x + 2 * j, y - 4 - j, 1, 6, _ember);
            }
          }
        }
      case 2:
        for (int i = 0; i < 32; i++) {
          final double rise = _part(t, .05 + i * .009, .92);
          final double y = 108 - i * 3.1 + math.sin(1.7 * i + 17 * t) * 3;
          box(144 - 150 * rise, y, 300 * rise, 1 + i % 3, _blueInk.withValues(alpha: .65 * finish));
        }
      case 3:
        // The hole stays fixed while the milled rim grows into a sawdust ring.
        final double r = 9 + u * u * 124;
        final double y = 80 - 44 * math.sin(math.pi * u);
        canvas.save();
        canvas.translate(144, y);
        canvas.scale(u < .55 ? math.max(.10, math.cos(u * math.pi * 4).abs()) : 1, 1 - .6 * u);
        for (int j = 0; j < 7; j++) {
          canvas.drawCircle(Offset.zero, r * (1 - j * .11), ink..color = [_wine, _emberDeep, _lampLight, _ember, _emberDeep, _lampLight, _ink][j].withValues(alpha: finish * (j < 3 ? 1 : 1 - u)));
        }
        if (u > .46) {
          for (int i = 0; i < 38; i++) {
            final double angle = i * 2 * math.pi / 38;
            box(r * .84 * math.cos(angle), r * .84 * math.sin(angle), 4, 5, (i.isEven ? _paper : _wine).withValues(alpha: finish));
          }
        }
        canvas.restore();
      case 4:
        for (int i = 0; i < 94; i++) {
          final double age = (i * 17.0 + t * 150) % 88;
          final double x = 144 + math.sin(i * 9.1 + t * 10) * age * .56;
          final double length = 1 + u * ((41 * i) % 86);
          box(x - length * .5, 90 - age, length, 1, (i % 3 == 0 ? _moonLight : _ember).withValues(alpha: finish * (1 - age / 120)));
        }
    }
  }

  @override
  bool shouldRepaint(_ChangeOfLight oldDelegate) => oldDelegate.t != t || oldDelegate.chapter != chapter;
}

/// An empty pier above, a figure crossing only the inverted reflection.
/// The water is split into strips on the pixel grid, with their own drift.
class _LakeSurface extends StatelessWidget {
  const _LakeSurface(this.t, this.stranger);
  final double t;
  final bool stranger;
  @override
  Widget build(BuildContext context) => ClipRect(
    child: FittedBox(
      fit: BoxFit.cover,
      child: SizedBox(
        width: 256,
        height: 144,
        child: Stack(
          fit: StackFit.expand,
          children: [
            const ColoredBox(color: _night),
            const Positioned(right: -4, top: -98, width: 1200, height: 800, child: _Art(_camp)),
            Positioned.fill(
              top: 62,
              child: ClipRect(
                child: Stack(
                  children: [
                    Positioned(right: -4, top: -642, width: 1200, height: 800, child: Transform.flip(flipY: true, child: const _Art(_camp))),
                    if (stranger)
                      Positioned(
                        left: 43 + 141 * t,
                        top: -7,
                        width: 50,
                        height: 76,
                        child: Transform.flip(flipY: true, child: _Actor.side('shadow', 1, 6 + (t * 15).floor() % 4)),
                      ),
                    const Positioned.fill(child: ColoredBox(color: Color(0x85082440))),
                  ],
                ),
              ),
            ),
            CustomPaint(painter: _Ripples(t)),
          ],
        ),
      ),
    ),
  );
}

class _Ripples extends CustomPainter {
  const _Ripples(this.time);
  final double time;
  @override
  void paint(Canvas canvas, Size size) {
    final Paint ink = Paint()..isAntiAlias = false;
    for (int i = 0; i < 62; i++) {
      final double y = 62 + ((i * 37) % 80).toDouble();
      final double x = (i * 97 % 251) + math.sin(time * 8 + i) * 8;
      canvas.drawRect(Rect.fromLTWH(x, y, 9 + i % 22, 1), ink..color = i % 4 == 0 ? _line : _blueInk);
    }
    final double r = 65 * time;
    for (int i = 0; i < 3; i++) {
      canvas.drawOval(
        Rect.fromCenter(center: const Offset(131, 105), width: 2 * r + i * 13, height: r * .28 + i * 3),
        ink
          ..style = PaintingStyle.stroke
          ..color = _moonLight.withValues(alpha: .54 * (1 - time)),
      );
    }
  }

  @override
  bool shouldRepaint(_Ripples oldDelegate) => oldDelegate.time != time;
}
