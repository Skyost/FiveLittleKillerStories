part of '../game_app.dart';

/// Objects cross the cut back to the fire. Use the number of completed tales
/// in this vigil, never the number unlocked in the player's library.
class _Traces extends CustomPainter {
  const _Traces(this.chapter, this.tick, this.hat, this.owner, this.bag, {this.hold = false, this.hide = false});
  final bool hold;
  final bool hide;
  final int chapter;
  final int tick;
  final Offset hat;
  final Offset owner;
  final Offset bag;
  @override
  void paint(Canvas canvas, Size size) {
    final Paint ink = Paint()..isAntiAlias = false;
    void box(num x, num y, num w, num h, Color c) => canvas.drawRect(Rect.fromLTWH(x.roundToDouble(), y.roundToDouble(), w.toDouble(), h.toDouble()), ink..color = c);
    if (chapter >= 1) {
      final double x = hat.dx - 13;
      final double y = hat.dy + 4;
      final int beat = tick % 25;
      canvas.drawOval(Rect.fromCenter(center: Offset(x, y), width: 23, height: 6), ink..color = _night);
      box(x - 8, y, 14, 1, _blueInk);
      if (beat < 10) {
        box(x, hat.dy - 30 + beat * beat * .37, 1, 3, _moonLight);
      } else if (beat < 18) {
        final int radius = beat - 9;
        box(x - radius, y, 2, 1, _moonLight);
        box(x + radius, y, 2, 1, _moonLight);
      }
    }
    if (chapter >= 3) {
      final double x = bag.dx + 21;
      final double y = bag.dy - 3;
      box(x - 4, y - 17, 9, 3, _ink);
      box(x - 2, y - 16, 5, 3, _wine);
      box(x - 8, y - 11, 17, 12, _night);
      box(x - 7, y - 14, 15, 16, _ink);
      box(x - 5, y - 12, 11, 13, _wine);
      box(x - 6, y - 12, 13, 5, _emberDeep);
      box(x - 5, y - 12, 11, 1, _lampLight);
      box(x - 1, y - 9, 3, 3, _ink);
      box(x, y - 8, 1, 2, _ember);
      for (int i = 0; i < 3; i++) {
        box(x - 4 + 3 * i, y - 6, 2, 4, [_paper, _ember, _moonLight][i]);
      }
    }
    if (hide) {
      return;
    }
    if (chapter >= 4) {
      // The coin turns on the timber. Adrian keeps both hands in sight.
      final double x = bag.dx - 12;
      final double y = bag.dy + 2;
      final double time = math.min(1, (tick % 65) / 15);
      final double edge = math.cos(time * time * math.pi * 11).abs();
      final double width = time == 1 ? 4 : 1 + edge * 3;
      final double height = 4 - 2 * time;
      canvas.drawOval(Rect.fromCenter(center: Offset(x, y), width: 11, height: 4), ink..color = _night);
      canvas.drawOval(Rect.fromCenter(center: Offset(x, y - height + 1), width: width * 2, height: height * 2), ink..color = _ember);
      box(x - 1, y - height, 2, 2, _ink);
      if (time < 1) {
        box(x + 5, y - 6, 1, 3, _paper);
        box(x + 4, y - 5, 3, 1, _paper);
      }
      return;
    }
    final double t = hold ? 0 : (tick % 46).clamp(0, 12) / 12;
    final double y = owner.dy - 15 - 90 * t * (1 - t);
    final double x = owner.dx + 12;
    final int width = 1 + (2 * math.cos(3 * math.pi * t)).abs().round();
    box(x - width, y - 2, 2 * width, 6, _ink);
    box(x - width + 1, y - 2, 2 * width - 1, 5, _emberDeep);
    box(x - width + 1, y - 2, width, 4, _lampLight);
    box(x, y - 1, 1, 2, _night);
  }

  @override
  bool shouldRepaint(_Traces oldDelegate) => oldDelegate.tick != tick || oldDelegate.chapter != chapter || oldDelegate.hold != hold || oldDelegate.hide != hide;
}
