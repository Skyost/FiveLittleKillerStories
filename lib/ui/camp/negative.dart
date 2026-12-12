part of '../game_app.dart';

/// The print comes to life before the player decides to step inside.
/// All marks are absolute so winding back restores the shot.
class _Negative extends StatefulWidget {
  const _Negative(this.time, this.walking, this.facing);
  final double time;
  final bool walking;
  final int facing;
  static const int frames = 128;
  static const int brakes = 6;
  static const int recognition = 112;
  static const double contact = 44 / frames;

  static double strides(double time) => _part(time * frames / 8, 6, 8.25);

  @override
  State<_Negative> createState() => _NegativeState();
}

class _NegativeState extends State<_Negative> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    for (final path in const ['portraits/rose', 'exploration/actors/rose', 'exploration/actors/noir', 'exploration/actors/driver']) {
      unawaited(precacheImage(AssetImage('assets/$path.png'), context));
    }
  }

  @override
  Widget build(BuildContext context) => ClipRect(
    child: LayoutBuilder(
      builder: (context, box) {
        final Size size = box.biggest;
        if (size.isEmpty) {
          return const SizedBox.shrink();
        }
        final double seconds = widget.time * _Negative.frames / 8;
        final double into = Curves.easeInOut.transform(_part(widget.time, _Negative.contact, .5));
        final double steps = _Negative.strides(widget.time);
        final double arrival = _part(seconds, 10, 12.1);
        final bool close = seconds >= 12.95 && seconds < 14;
        final bool reaction = seconds >= 14 && seconds < 15.42;
        final double focus = reaction
            ? 126
            : close
            ? 164
            : 145 - 19 * (1 - steps);
        final double high = reaction
            ? 80
            : close
            ? 77
            : 72;
        final double paper = math.min(size.width * .76, size.height * 1.46);
        final double scale = ui.lerpDouble(paper / 144, math.max(size.width / 448, size.height / 144), into)! * (reaction || close ? 2.35 : 1);
        // Keep both actors in the portrait crop and never pan beyond the set.
        final double half = math.min(224.0, ui.lerpDouble(paper, size.width, into)! / scale / 2);
        final double centre = focus.clamp(half, 448 - half);
        final _Lens lens = _Lens(scale, centre - size.width / scale / 2, size.height / 2 - high * scale);
        final double portrait = math.min(size.height * 1.38, size.width * 1.52);
        final Rect edge = Rect.lerp(
          Rect.fromCenter(center: size.center(Offset.zero), width: paper, height: paper * .53),
          (Offset.zero & size).inflate(36),
          into,
        )!;
        final int frame = (seconds * 8).floor();
        return Stack(
          fit: StackFit.expand,
          children: [
            if (seconds < 8) ...[
              const _Art('assets/exploration/rooms/noir-landing.png'),
              const ColoredBox(color: Color(0xbe090d18)),
            ],
            ClipRect(
              clipper: _Aperture(edge),
              child: ColorFiltered(
                colorFilter: _printTone(into),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    lens.place(0, 0, 448, 144, const _Art('assets/exploration/rooms/noir-depot.png', fit: BoxFit.fill)),
                    if (seconds < 10.2)
                      lens.place(
                        78 + 54 * (1 - Curves.easeOut.transform(_part(seconds, .8, 2.35))) - 430 * _part(seconds, 7.85, 10.2),
                        36,
                        250,
                        72,
                        _DepotTram(frame),
                        key: const ValueKey('passing-tram'),
                      ),
                    if (seconds >= 10 && !close)
                      lens.figure(
                        164 + 48 * (1 - arrival),
                        _Actor.side(
                          'rose',
                          seconds < 12.18
                              ? 2
                              : seconds < 12.65
                              ? 0
                              : 3,
                          arrival < 1
                              ? 6 + frame % 4
                              : frame == 102
                              ? 1
                              : 0,
                        ),
                        key: const ValueKey('rose-arrives'),
                      ),
                    if (close)
                      Positioned(
                        key: const ValueKey('rose-portrait'),
                        left: (size.width - portrait) / 2,
                        top: size.height * .50 - portrait * .407,
                        width: portrait,
                        height: portrait * 7 / 6,
                        child: _Actor.portrait('rose', frame == 107 ? 1 : 0),
                      ),
                    if (seconds >= 6 && !close)
                      lens.figure(
                        126 - (1 - steps) * 32,
                        _Actor.side(
                          'noir',
                          steps < 1 ? widget.facing : 1,
                          steps < 1 && widget.walking
                              ? 6 + frame % 4
                              : reaction && frame < 117
                              ? 3
                              : frame == 118
                              ? 1
                              : 0,
                        ),
                      ),
                    if (seconds >= 6 && seconds < 8) ColoredBox(color: _paper.withValues(alpha: .36 * (1 - into))),
                  ],
                ),
              ),
            ),
            if (seconds < 8) CustomPaint(key: const ValueKey('negative-in-hand'), painter: _FilmEdge(edge, into, paper / 144, seconds)),
            if (seconds >= 3.5 && seconds < 6.5)
              Opacity(
                opacity: 1 - _part(seconds, 5.85, 6.5),
                child: CustomPaint(key: const ValueKey('touch-print'), painter: _Reach(seconds, paper / 144)),
              ),
          ],
        );
      },
    ),
  );
}

class _Aperture extends CustomClipper<Rect> {
  const _Aperture(this.edge);
  final Rect edge;
  @override
  Rect getClip(Size size) => edge;
  @override
  bool shouldReclip(_Aperture oldClipper) => oldClipper.edge != edge;
}

/// The brown print regains its colours as Freddy steps off the landing.
ColorFilter _printTone(double into) {
  final double t = 1 - into;
  return ColorFilter.matrix([
    .42 * t + into,
    .85 * t,
    .2 * t,
    0,
    20 * t,
    .34 * t,
    .7 * t + into,
    .16 * t,
    0,
    8 * t,
    .25 * t,
    .5 * t,
    .12 * t + into,
    0,
    2 * t,
    0,
    0,
    0,
    1,
    0,
  ]);
}

/// The driver turns just his head in the first window. The same tram
/// pulls out again when the photograph fills the screen.
class _DepotTram extends StatelessWidget {
  const _DepotTram(this.frame);
  final int frame;
  @override
  Widget build(BuildContext context) {
    final bool looking = frame >= 23;
    return FittedBox(
      child: SizedBox(
        width: 250,
        height: 72,
        child: CustomPaint(
          painter: const _Tram(),
          child: Stack(
            children: [
              Positioned(
                left: 10,
                top: 13,
                width: 20,
                height: 23,
                child: ClipRect(
                  child: Stack(
                    children: [
                      const Positioned(left: -6, top: -5, width: 32, height: 48, child: _Actor.side('driver', 3, 0)),
                      Positioned(
                        key: ValueKey(looking ? 'driver-looking-out' : 'driver-in-profile'),
                        left: frame == 22 ? -8 : -6,
                        top: -5,
                        width: 32,
                        height: 48,
                        child: ClipRect(
                          clipper: const _Aperture(Rect.fromLTWH(0, 0, 32, 23)),
                          child: ColoredBox(
                            color: _blueInk,
                            child: _Actor.side('driver', looking ? 0 : 3, frame == 22 || frame == 30 ? 1 : 0),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Approach, touch and push through. The front edge of the slit masks
/// the fingertips as they sink, even if the player rewinds mid-gesture.
class _Reach extends CustomPainter {
  const _Reach(this.seconds, this.unit);
  final double seconds;
  final double unit;

  @override
  void paint(Canvas canvas, Size size) {
    final double reach = Curves.easeOut.transform(_part(seconds, 3.5, 4.65));
    final double sink = _part(seconds, 4.65, 5.4);
    final double through = _part(seconds, 5.5, 6.5);
    final Paint ink = Paint()..isAntiAlias = false;
    canvas.translate(size.width / 2 + 11 * unit, size.height / 2 - 5 * unit);
    canvas.scale(unit);
    // The local horizontal axis follows the fold in the paper.
    canvas.rotate(-.53);
    final double width = 15 * sink + 14 * through;
    final double depth = sink * 12 + through * 49;
    final Color rim = Color.lerp(_parchment, _paper, sink)!;
    if (width > 0) {
      for (int i = 1; i < 4; i++) {
        final double ring = width + 5.0 * i;
        canvas.drawOval(Rect.fromCenter(center: Offset.zero, width: ring * 2, height: ring * .55), ink..color = _lampLight.withValues(alpha: .04 * (4 - i)));
      }
      canvas.drawOval(Rect.fromCenter(center: Offset.zero, width: width * 2, height: width * .27), ink..color = _ink);
    }
    canvas.save();
    canvas.clipRect(Rect.fromLTRB(-100, 0, 110, size.longestSide / unit));
    canvas.translate(-9, (1 - reach) * (size.height / (2 * unit) + 32) - depth);
    void box(double x, double y, double w, double h, Color c) => canvas.drawRect(Rect.fromLTWH(x, y, w, h), ink..color = c);
    const Color shadow = Color(0xff9f5947);
    const Color skin = Color(0xffd99870);
    const Color light = Color(0xffefb78e);
    const Color nail = Color(0xfff9d3a6);
    // Back of the right hand, with index and middle fingers extended.
    for (final (double x, double y) in const [(0.0, 0.0), (9.0, 3.0), (18.0, 16.0), (26.0, 21.0)]) {
      box(x + 2, y, 5, 2, _ink);
      box(x, y + 2, 9, 32 - y, _ink);
      box(x + 1, y + 3, 7, 29 - y, shadow);
      box(x + 2, y + 1, 5, 29 - y, skin);
      box(x + 1, y + 4, 2, 24 - y, light);
      box(x + 2, y + 3, 4, 5, nail);
      box(x + 3, y + 11, 4, 1, shadow);
    }
    box(-1, 30, 36, 16, _ink);
    box(0, 29, 34, 16, shadow);
    box(1, 27, 30, 18, skin);
    box(1, 27, 3, 16, light);
    // Outline the thumb once, then fill it from the nail to the wrist.
    box(-11, 26, 7, 4, _ink);
    for (double i = 0; i <= 10; i += 2) {
      box(-13 + i, 28 + i * 1.5, 12, 6, _ink);
    }
    for (double i = 0; i <= 10; i += 2) {
      box(-11 + i, 28 + i * 1.5, 8, 4, shadow);
      box(-10 + i, 28 + i * 1.5, 7, 3, skin);
      box(-11 + i, 28 + i * 1.5, 2, 3, light);
    }
    box(-9, 28, 4, 5, nail);
    box(1, 34, 3, 5, skin);
    box(5, 37, 2, 5, light);
    for (double x = 4; x < 30; x += 9) {
      box(x, 28, 4, 2, light);
      box(x + 1, 30, 3, 1, shadow);
    }
    box(0, 43, 34, 8, _ink);
    box(1, 42, 31, 8, shadow);
    box(3, 42, 25, 6, skin);
    box(-1, 49, 36, 9, _ink);
    box(0, 50, 34, 7, _parchment);
    final double length = size.longestSide / unit + 80;
    box(-4, 55, 43, length, _ink);
    box(-2, 57, 39, length, const Color(0xff715d40));
    box(0, 57, 5, length, _rim);
    canvas.restore();
    if (width > 0) {
      for (int i = 0; i < 3; i++) {
        box(-width + i * 3, i.toDouble(), math.max(0, width * 2 - i * 6), 1, i == 0 ? rim : _lampLight.withValues(alpha: .42));
      }
    }
  }

  @override
  bool shouldRepaint(_Reach oldDelegate) => oldDelegate.seconds != seconds || oldDelegate.unit != unit;
}

class _FilmEdge extends CustomPainter {
  const _FilmEdge(this.edge, this.into, this.unit, this.seconds);
  final double seconds;
  final Rect edge;
  final double into;
  final double unit;
  @override
  void paint(Canvas canvas, Size size) {
    final Paint ink = Paint()..isAntiAlias = false;
    canvas.drawRect(
      edge.inflate(unit * 3),
      ink
        ..color = _parchment
        ..style = PaintingStyle.stroke
        ..strokeWidth = unit * 6,
    );
    ink.style = PaintingStyle.fill;
    for (final int sign in [-1, 1]) {
      final double release = sign == 1 ? _part(seconds, 3.1, 3.65) : 0;
      if (release == 1) {
        continue;
      }
      canvas.save();
      canvas.translate(edge.center.dx + sign * (edge.width / 2 + (38 * into + 16 * release) * unit), edge.bottom + (32 * into - 4) * unit + release * size.height / 2);
      canvas.scale(sign * unit, unit);
      void box(double x, double y, double w, double h, Color c) => canvas.drawRect(Rect.fromLTWH(x, y, w, h), ink..color = c);
      // The coat cuffs slide away before Freddy steps through the frame.
      box(6, -14, 19, 32, _ink);
      box(8, -12, 14, 24, const Color(0xff925649));
      box(-12, -7, 26, 17, _ink);
      box(-9, -10, 14, 23, _ink);
      box(-8, -8, 12, 17, const Color(0xffc1805d));
      box(-10, -5, 18, 11, const Color(0xffd99870));
      box(-8, -5, 8, 7, const Color(0xffefb78e));
      box(-6, -7, 6, 2, const Color(0xfff9d3a6));
      for (double y = 0; y < 18; y += 2) {
        box(-8 + y, 4 + y, 22, 3, _ink);
        box(-5 + y, 4 + y, 17, 3, const Color(0xffbc7657));
        box(-4 + y, 4 + y, 4, 3, const Color(0xffe6a478));
      }
      final double sleeve = size.height / unit;
      box(5, 18, 29, sleeve, _ink);
      box(6, 19, 26, 7, _parchment);
      box(4, 23, 34, sleeve, _ink);
      box(6, 25, 30, sleeve, const Color(0xff715d40));
      box(7, 25, 4, sleeve, _rim);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_FilmEdge oldDelegate) => edge != oldDelegate.edge || unit != oldDelegate.unit || seconds != oldDelegate.seconds;
}
