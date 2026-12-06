part of '../game_app.dart';

class _PassageMarker extends CustomPainter {
  const _PassageMarker(this.direction);
  final int direction;
  @override
  void paint(Canvas canvas, Size size) {
    canvas.translate(size.width * .5, size.height * .5);
    canvas.rotate(-direction * math.pi * .5);
    canvas.scale(size.width / 14, size.height / 14);
    final Paint ink = Paint()..isAntiAlias = false;
    for (int x = -5; x <= 5; x++) {
      final double y = 1.5 - x.abs().toDouble();
      canvas.drawRect(Rect.fromLTWH(x - .5, y - 1, 1, 4), ink..color = _night);
      canvas.drawRect(Rect.fromLTWH(x - .5, y, 1, 2), ink..color = _ember);
    }
  }

  @override
  bool shouldRepaint(_PassageMarker old) => direction != old.direction;
}

/// Pixel diamond floating above an object that can be examined.
class _Hotspot extends StatelessWidget {
  const _Hotspot({required this.seen, this.number});
  final bool seen;
  final int? number;
  @override
  Widget build(BuildContext context) => _SceneClock(
    builder: (tick) => Stack(
      clipBehavior: Clip.none,
      fit: StackFit.expand,
      children: [
        CustomPaint(
          painter: _HotspotPainter(seen: seen, tick: tick),
        ),
        if (number != null && !seen)
          Positioned(
            right: -10,
            bottom: -8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 3),
              color: _ink,
              child: Text('$number', style: _display(11, color: _paper)),
            ),
          ),
      ],
    ),
  );
}

class _HotspotPainter extends CustomPainter {
  const _HotspotPainter({required this.seen, required this.tick});
  final bool seen;
  final int tick;
  @override
  void paint(Canvas canvas, Size size) {
    final double u = size.width / 11;
    final Paint p = Paint()..isAntiAlias = false;
    // Unread hotspots bob by one pixel and breathe, read ones rest as a small grey mark.
    final double lift = seen ? 0 : (tick % 8 < 4 ? 0 : -u);
    void diamond(double radius, Color color) {
      p.color = color;
      for (int row = -radius.floor(); row <= radius.floor(); row++) {
        final double half = radius - row.abs();
        canvas.drawRect(Rect.fromLTWH((5.5 - half) * u, (5.5 + row - .5) * u + lift, half * 2 * u, u), p);
      }
    }

    if (seen) {
      canvas.translate(size.width * .25, size.height * .25);
      canvas.scale(.5);
      diamond(4.5, _ink);
      diamond(3.5, _quiet);
      return;
    }
    final double glow = .18 + .14 * math.sin(tick * .55);
    p.color = _ember.withValues(alpha: glow);
    canvas.drawRect(Rect.fromLTWH(-u, 4.5 * u + lift, 13 * u, 2 * u), p);
    canvas.drawRect(Rect.fromLTWH(4.5 * u, -u + lift, 2 * u, 13 * u), p);
    diamond(5.5, _ink);
    diamond(4.5, _emberDeep);
    diamond(3.5, _ember);
    p.color = const Color(0xffffe2b8);
    canvas.drawRect(Rect.fromLTWH(4 * u, 3 * u + lift, u, u), p);
    canvas.drawRect(Rect.fromLTWH(3 * u, 4 * u + lift, u, u), p);
  }

  @override
  bool shouldRepaint(_HotspotPainter old) => seen != old.seen || tick != old.tick;
}
