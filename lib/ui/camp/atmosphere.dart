part of '../game_app.dart';

/// One sound in the trees per visit. Its clock belongs to the clearing, so
/// choosing the next speaker cannot restart an apparition.
class _ForestVoices extends StatefulWidget {
  const _ForestVoices(this.chapter, this.cue);
  final int chapter;
  final ValueChanged<String>? cue;
  @override
  State<_ForestVoices> createState() => _ForestVoicesState();
}

class _ForestVoicesState extends State<_ForestVoices> {
  bool heard = false;
  @override
  Widget build(BuildContext context) {
    final int chapter = widget.chapter;
    if (chapter == 0) {
      return const SizedBox.shrink();
    }
    final int mark = const [0, 10, 14, 9, 2][chapter];
    return _SceneClock(
      lastTick: mark + 22,
      onTick: (tick) {
        if (!heard && tick >= mark) {
          heard = true;
          widget.cue?.call(const ['', 'drop', 'far-clap', 'bell', 'spin'][chapter]);
        }
      },
      builder: (tick) => CustomPaint(key: ValueKey('trees-$chapter'), painter: _Stir(chapter, MediaQuery.disableAnimationsOf(context) ? 3 : tick - mark)),
    );
  }
}

class _Stir extends CustomPainter {
  const _Stir(this.chapter, this.beat);
  final int chapter;
  final int beat;
  @override
  void paint(Canvas canvas, Size size) {
    if (beat < 0 || beat > 20 || chapter == 1 || chapter == 4) {
      return;
    }
    final Paint ink = Paint()..isAntiAlias = false;
    // A single, distant handclap startles the roost. Later only the bell
    // moves the pine needles on the lake side.
    if (chapter == 2) {
      for (int i = 0; i < 4; i++) {
        final double x = 317 + beat * 2.7 + i * 7;
        final double y = 202 - 2.7 * beat - i * 4 + math.sin(1.2 * beat + i) * 3;
        final double wing = math.sin(beat * 1.6 + i) * 3;
        canvas.drawLine(Offset(x - 4, y - wing), Offset(x, y), ink..color = _moonLight);
        canvas.drawLine(Offset(x + 4, y - wing), Offset(x, y), ink);
      }
    }
    final Offset source = chapter == 2 ? const Offset(310, 200) : const Offset(490, 199);
    for (final int delay in [0, 4]) {
      final double r = (beat - delay) * 1.5 + 4;
      if (r < 3 || r > 25) {
        continue;
      }
      canvas.drawArc(
        Rect.fromCircle(center: source, radius: r),
        chapter == 2 ? -.4 : math.pi - .4,
        .8,
        false,
        ink
          ..style = PaintingStyle.stroke
          ..color = _lampLight.withValues(alpha: 1 - r / 26),
      );
    }
  }

  @override
  bool shouldRepaint(_Stir oldDelegate) => chapter != oldDelegate.chapter || beat != oldDelegate.beat;
}

class _CampManners extends CustomPainter {
  const _CampManners(this.circle, this.tick, this.seats, this.chapter);
  final FireCircle? circle;
  final int tick;
  final List<Offset> seats;
  final int chapter;
  @override
  void paint(Canvas canvas, Size size) {
    final Paint p = Paint()..isAntiAlias = false;
    void box(Offset at, num x, num y, num w, num h, Color c) => canvas.drawRect(Rect.fromLTWH((at.dx + x).roundToDouble(), (at.dy + y).roundToDouble(), w.toDouble(), h.toDouble()), p..color = c);
    if (circle == null) {
      // The visitor's pack is still on the road. Billy brushes the spare seat.
      final double t = math.sin(tick * .65);
      box(seats[1], 9 + 3 * t, -6, 5, 3, _ember);
      for (int i = 0; i < 3; i++) {
        final double phase = (tick + 7 * i) % 21 / 21;
        box(seats[1], 10 + phase * 14, -5 + 8 * phase * phase, 2, 1, _emberDeep);
      }
    }
    if (circle?.wary ?? false) {
      final Offset hand = seats[0] + Offset(9, tick % 41 < 8 ? -17 : -12);
      box(hand, -1, -1, 15, 10, _ink);
      box(hand, 0, 0, 13, 8, _parchment);
      for (int i = 0; i < 5; i++) {
        box(hand, 1 + 2 * i, 2, 1, 4, i == 4 ? _night : _wine);
      }
    }
    if (chapter >= 4) {
      // Fingers rake the grass, close and open on nothing.
      final double t = (tick % 38) / 13;
      final Offset hand = seats[3] + Offset(10 + math.sin(t * math.pi) * 7, -11 + math.sin(t * math.pi) * 13);
      if (t < 1) {
        box(hand, -1, -2, 7, 5, _ink);
        box(hand, 0, -1, 5, 3, _ember);
        for (int i = 0; i < 3; i++) {
          box(hand, 2 * i, 1, 1, 2, _paper);
          box(hand, 3 * i, 4 - 4 * t, 2, 1, _evergreen);
        }
      }
    }
  }

  @override
  bool shouldRepaint(_CampManners oldDelegate) => tick != oldDelegate.tick || circle != oldDelegate.circle || chapter != oldDelegate.chapter;
}
