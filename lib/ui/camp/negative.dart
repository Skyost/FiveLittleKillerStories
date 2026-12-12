part of '../game_app.dart';

/// The same fourteen seconds of film run under the player's hand or from
/// the notebook. All marks are absolute so winding back restores the shot.
class _Negative extends StatefulWidget {
  const _Negative(this.time, this.walking, this.facing);
  final double time;
  final bool walking;
  final int facing;
  static const int frames = 112;
  static const int brakes = 9;
  static const int recognition = 96;

  @override
  State<_Negative> createState() => _NegativeState();
}

class _NegativeState extends State<_Negative> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    for (final path in const ['portraits/rose', 'exploration/actors/rose', 'exploration/actors/noir']) {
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
        final double light = _part(seconds, 1.9, 3.8);
        final double into = Curves.easeInOut.transform(_part(seconds, 3.5, 6));
        final double steps = _part(seconds, 4, 6.25);
        final double arrival = _part(seconds, 8, 10.1);
        final bool close = seconds >= 10.95 && seconds < 12;
        final bool reaction = seconds >= 12 && seconds < 13.42;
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
        final double scale = math.max(size.width / 448, size.height / 144) * (reaction || close ? 2.35 : 1);
        // Keep both actors in the portrait crop and never pan beyond the set.
        final double centre = focus.clamp(size.width / scale / 2, 448 - size.width / scale / 2 + .0001);
        final _Lens lens = _Lens(scale, centre - size.width / scale / 2, size.height / 2 - high * scale);
        final double portrait = math.min(size.height * 1.38, size.width * 1.52);
        final double paper = math.min(size.width * .76, size.height * 1.46);
        final Rect edge = Rect.lerp(
          Rect.fromCenter(center: size.center(Offset.zero), width: paper, height: paper * .53),
          (Offset.zero & size).inflate(36),
          into,
        )!;
        final int frame = (seconds * 8).floor();
        return Stack(
          fit: StackFit.expand,
          children: [
            if (seconds < 6) ...[
              const _Art('assets/exploration/rooms/noir-landing.png'),
              const ColoredBox(color: Color(0xbe090d18)),
            ],
            ClipRect(
              clipper: _Aperture(edge),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  lens.place(0, 0, 448, 144, const _Art('assets/exploration/rooms/noir-depot.png', fit: BoxFit.fill)),
                  if (seconds < 4)
                    Opacity(
                      opacity: 1 - light,
                      child: ColorFiltered(
                        colorFilter: const ColorFilter.matrix([
                          -.78,
                          0,
                          0,
                          0,
                          202,
                          0,
                          -.60,
                          0,
                          0,
                          117,
                          0,
                          0,
                          -.52,
                          0,
                          89,
                          0,
                          0,
                          0,
                          1,
                          0,
                        ]),
                        child: Stack(children: [lens.place(0, 0, 448, 144, const _Art('assets/exploration/rooms/noir-depot.png', fit: BoxFit.fill))]),
                      ),
                    ),
                  if (seconds >= 5.85 && seconds < 8.2) lens.place(388 - 655 * _part(seconds, 5.85, 8.2), 36, 250, 72, const CustomPaint(key: ValueKey('passing-tram'), painter: _Tram())),
                  if (seconds >= 8 && !close)
                    lens.figure(
                      164 + 48 * (1 - arrival),
                      _Actor.side(
                        'rose',
                        seconds < 10.18
                            ? 2
                            : seconds < 10.65
                            ? 0
                            : 3,
                        arrival < 1
                            ? 6 + frame % 4
                            : frame == 86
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
                      child: _Actor.portrait('rose', frame == 91 ? 1 : 0),
                    ),
                  if (seconds >= 4 && !close)
                    lens.figure(
                      126 - (1 - steps) * 32,
                      _Actor.side(
                        'noir',
                        steps < 1 ? widget.facing : 1,
                        steps < 1 && widget.walking
                            ? 6 + frame % 4
                            : reaction && frame < 101
                            ? 3
                            : frame == 102
                            ? 1
                            : 0,
                      ),
                    ),
                  if (seconds >= 4 && seconds < 6) ColoredBox(color: _paper.withValues(alpha: .36 * (1 - into))),
                  if (seconds < 3.8) CustomPaint(painter: _PaperLight(seconds, edge)),
                ],
              ),
            ),
            if (seconds < 6) CustomPaint(key: const ValueKey('negative-in-hand'), painter: _FilmEdge(edge, into, paper / 144)),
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

/// A reflection in the emulsion precedes the tram. The light burns through
/// from the middle while the viewer can still see the punched film edges.
class _PaperLight extends CustomPainter {
  const _PaperLight(this.seconds, this.edge);
  final double seconds;
  final Rect edge;
  @override
  void paint(Canvas canvas, Size size) {
    final double t = _part(seconds, .82, 2.15);
    final double glow = math.sin(math.pi * _part(seconds, .82, 3.8));
    final Offset origin = Offset(edge.right - edge.width * t * .6, edge.center.dy);
    canvas.drawRect(
      edge,
      Paint()
        ..shader = ui.Gradient.radial(
          origin,
          edge.width * (.12 + t * .78),
          [_paper.withValues(alpha: glow), _lampLight.withValues(alpha: glow * .44), _lampLight.withValues(alpha: 0)],
          const [0, .45, 1],
        ),
    );
    for (int i = 1; i < 10; i++) {
      final double x = edge.left + edge.width * (i * 13 % 19) / 19;
      canvas.drawRect(Rect.fromLTWH(x, edge.top + edge.height * (i * 23 % 31) / 31, 1, edge.height * .23), Paint()..color = _paper.withValues(alpha: .22));
    }
  }

  @override
  bool shouldRepaint(_PaperLight oldDelegate) => seconds != oldDelegate.seconds || edge != oldDelegate.edge;
}

class _FilmEdge extends CustomPainter {
  const _FilmEdge(this.edge, this.into, this.unit);
  final Rect edge;
  final double into;
  final double unit;
  @override
  void paint(Canvas canvas, Size size) {
    final Paint ink = Paint()..isAntiAlias = false;
    canvas.drawRect(
      edge.inflate(unit * 4),
      ink
        ..color = _ink
        ..style = PaintingStyle.stroke
        ..strokeWidth = unit * 8,
    );
    ink.style = PaintingStyle.fill;
    for (final double y in [edge.top - 6 * unit, edge.bottom + 2 * unit]) {
      for (double x = edge.left; x < edge.right - 4 * unit; x += 8 * unit) {
        canvas.drawRect(Rect.fromLTWH(x, y, 4 * unit, 4 * unit), ink..color = _rim);
      }
    }
    for (final int sign in [-1, 1]) {
      canvas.save();
      canvas.translate(edge.center.dx + sign * (edge.width / 2 + 38 * into * unit), edge.bottom + (32 * into - 4) * unit);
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
  bool shouldRepaint(_FilmEdge oldDelegate) => edge != oldDelegate.edge || unit != oldDelegate.unit;
}
