part of '../game_app.dart';

/// The sound follows the *distance* the player walked. A short queue preserves
/// their rhythm when they stop. It never advances or imitates an active hunt.
class _FootstepEcho extends StatefulWidget {
  const _FootstepEcho(this.scene, this.lens);
  final _SideScene scene;
  final _Lens lens;
  @override
  State<_FootstepEcho> createState() => _FootstepEchoState();
}

class _FootstepEchoState extends State<_FootstepEcho> {
  double distance = 0;
  final Set<Timer> pending = {};
  Timer? silence;
  Timer? fade;
  int beats = 0;
  int echoes = 0;
  bool extra = false;
  bool spent = false;
  double lastX = 0;
  bool get radio => widget.scene.s.story.id == 'radio';

  void _echo(double x, int index, {bool last = false}) {
    if (!(ModalRoute.of(context)?.isCurrent ?? true)) {
      return;
    }
    if (last) {
      spent = true;
    }
    setState(() {
      echoes = index;
      extra = last;
      lastX = x;
    });
    widget.scene.cue(radio ? 'replay-step' : 'step-earth-${index % 2}');
    fade?.cancel();
    fade = Timer(Duration(milliseconds: last ? 700 : 240), () => setState(() => echoes = 0));
  }

  @override
  void didUpdateWidget(_FootstepEcho oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (spent) {
      return;
    }
    final double x = widget.scene.x;
    distance += (x - oldWidget.scene.x).abs();
    if (distance < 13) {
      return;
    }
    distance -= 13;
    final int index = ++beats;
    // Enough delayed beats to keep walking through the player's first
    // moment of stillness, with a different rhythm on the tape.
    final int delay = radio ? 1720 : 1270;
    late final Timer timer;
    timer = Timer(Duration(milliseconds: delay), () {
      pending.remove(timer);
      _echo(x, index);
    });
    pending.add(timer);
    silence?.cancel();
    if (index >= 4) {
      final int direction = widget.scene.facing == 3 ? -1 : 1;
      silence = Timer(Duration(milliseconds: delay + 470), () {
        if (widget.scene.pose < 0 && widget.scene.hidden == null) {
          _echo(x + direction * 22, index + 1, last: true);
        }
      });
    }
  }

  @override
  void dispose() {
    for (final Timer timer in pending) {
      timer.cancel();
    }
    silence?.cancel();
    fade?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final _Lens lens = widget.lens;
    return Stack(
      children: [
        if (radio)
          lens.place(
            157,
            widget.scene.room.backdrop == 'radio-booth' ? 53 : 50,
            40,
            widget.scene.room.backdrop == 'radio-booth' ? 12 : 17,
            CustomPaint(key: const ValueKey('radio-needle'), painter: _RadioGauge(echoes, extra)),
          ),
        if (echoes > 0) ...[
          if (!radio && extra)
            Positioned.fill(
              child: _SceneClock(
                lastTick: 5,
                builder: (tick) {
                  // Pass behind the branches and keep the signpost unobstructed.
                  final double at = widget.scene.room.backdrop == 'forest-trailhead' && (lastX - 200).abs() < 32 ? 166 : lastX;
                  return Stack(
                    children: [
                      lens.place(at - 24 + tick * 5, 49, 18, 27, Opacity(opacity: const [.18, .47, .68, .59, .35, .12][tick.clamp(0, 5)], child: _Actor.side('shadow', 1, 6 + tick % 4))),
                    ],
                  );
                },
              ),
            ),
          lens.place(lastX - 7, radio ? 109 : 92, 15, 7, CustomPaint(key: ValueKey(extra ? 'extra-step' : 'echo-step'), painter: _Rustle(extra))),
        ],
      ],
    );
  }
}

class _RadioGauge extends CustomPainter {
  const _RadioGauge(this.beat, this.extra);
  final int beat;
  final bool extra;
  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 40, size.height / 17);
    final Paint ink = Paint()..isAntiAlias = false;
    canvas.drawRect(const Rect.fromLTWH(0, 0, 40, 17), ink..color = _night);
    for (int i = 0; i < 11; i++) {
      canvas.drawRect(Rect.fromLTWH(4 + i * 3.0, 2, 1, i % 5 == 0 ? 4 : 2), ink..color = i > 8 ? _blood : _quiet);
    }
    canvas.drawLine(
      const Offset(20, 15),
      Offset(
        beat == 0
            ? 5
            : extra
            ? 35
            : 22.0 + beat % 3 * 3,
        4,
      ),
      ink
        ..color = beat == 0
            ? _quiet
            : extra
            ? _blood
            : _lampLight
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(_RadioGauge oldDelegate) => beat != oldDelegate.beat || extra != oldDelegate.extra;
}

class _Rustle extends CustomPainter {
  const _Rustle(this.last);
  final bool last;
  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 15, size.height / 7);
    for (int i = 0; i < 5; i++) {
      canvas.drawRect(Rect.fromLTWH(3.0 * i, ((i * 3) % 5).toDouble(), 2, 1), Paint()..color = last ? _ember : _quiet);
    }
  }

  @override
  bool shouldRepaint(_Rustle oldDelegate) => last != oldDelegate.last;
}

/// A row of painted spectators. They track Michael, even after their smiles go.
class _Audience extends CustomPainter {
  const _Audience(this.lens, this.x, this.look, this.cue, this.beat, this.encore);
  final double? cue;
  final int beat;
  final bool encore;
  final _Lens lens;
  final double x;
  final double look;
  @override
  void paint(Canvas canvas, Size size) {
    canvas.translate(-lens.camera * lens.scale, lens.top);
    canvas.scale(lens.scale);
    final Paint ink = Paint()..isAntiAlias = false;
    void box(num x, num y, num w, num h, Color c) => canvas.drawRect(Rect.fromLTWH(x.roundToDouble(), y.roundToDouble(), w.toDouble(), h.toDouble()), ink..color = c);
    canvas.drawPath(
      Path()
        ..moveTo(220, 0)
        ..lineTo(228, 0)
        ..lineTo(x + 28, 112)
        ..lineTo(x - 28, 112)
        ..close(),
      ink..color = _lampLight.withValues(alpha: .17),
    );
    canvas.drawOval(Rect.fromCenter(center: Offset(x, 113), width: 54, height: 6), ink..color = _lampLight.withValues(alpha: .28));
    for (int i = 0; i < 15; i++) {
      final int at = 42 + 26 * i;
      final int y = 125 + (i * 5) % 4;
      // The seats nearest Michael lose their smiles first when he turns.
      final double back = ((x - at) / 10).clamp(-1.0, 1.0) * look;
      final double delay = math.min(.5, (x - at).abs() / 360);
      final double loss = _part(back, delay, delay + .5);
      final Color mouth = Color.lerp(_parchment, _blood, loss)!;
      final int glance = ((x - at) / 14).round().clamp(-1, 1);
      final Color coat = const [Color(0xff402327), Color(0xff2f2127), Color(0xff301e19)][i % 3];
      box(at - 10, y + 12, 21, 10, coat);
      box(at - 8, y, 17, 9, _ink);
      box(at - 6, y - 2, 13, 13, _night);
      box(at - 4, y - 3, 9, 16, _night);
      box(at - 6, y - 2, 12, 2, coat);
      if (i % 3 == 0) {
        box(at - 8, y - 3, 17, 2, _ink);
        box(at - 5, y - 7, 11, 5, _ink);
        box(at - 5, y - 5, 11, 1, _wine);
      } else if (i % 3 == 1) {
        box(at - 6, y - 3, 13, 1, _emberDeep);
        box(at - 1, y - 5, 3, 3, _wine);
      }
      box(at, y + 5, 2, 1, _wine);
      for (final dx in [-4, 3]) {
        box(at + dx - 1, y + 2, 5, 2, _rim);
        box(at + dx + glance, y + 2, 2, 2, _night);
        if (loss < .9) {
          box(at + dx, y + 7 + loss, 2, 2 - loss, mouth);
        }
      }
      box(at - 2, y + 9 - loss, 6, 1, mouth);
      if (cue != null && (encore || (at - cue!).abs() < 58)) {
        final int age = beat - ((at - cue!).abs() / 24).floor();
        if (age >= 0 && age < 10) {
          final double gap = age.isEven ? 1 : 4;
          for (final double side in [-1.0, 1.0]) {
            box(at + side * gap - 2, y + 7, 4, 7, _ink);
            box(at + side * gap - 1, y + 5, 3, 5, _parchment);
            box(at + side * gap, y + 4, 2, 2, _ember);
          }
        }
      }
    }
  }

  @override
  bool shouldRepaint(_Audience oldDelegate) =>
      oldDelegate.x != x || oldDelegate.look != look || oldDelegate.lens != lens || oldDelegate.beat != beat || oldDelegate.encore != encore || oldDelegate.cue != cue;
}
