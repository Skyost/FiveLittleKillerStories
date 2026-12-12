part of '../game_app.dart';

/// The walk in the glass is a delayed copy of the actual walk, including
/// changes of direction. It never writes to the controller or the save.
class _Double extends StatefulWidget {
  const _Double(this.scene, this.lens);
  final _SideScene scene;
  final _Lens lens;
  @override
  State<_Double> createState() => _DoubleState();
}

typedef _Footfall = ({double x, int facing, int pose});

class _DoubleState extends State<_Double> {
  final List<_Footfall> _history = [];
  Timer? _timer;
  _Footfall get _now => (x: widget.scene.x, facing: widget.scene.facing, pose: widget.scene.pose);
  late _Footfall _played = _now;
  int get _room => widget.scene.s.room;

  @override
  void didUpdateWidget(_Double oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_timer != null || _now == _played) {
      return;
    }
    // A short, fixed-size delay line. Stop sampling as soon as the copy
    // catches up. No background clock while the player stands still.
    _history.addAll(List.filled(const [24, 21, 18, 14, 7][_room], _played));
    _timer = Timer.periodic(const Duration(milliseconds: 60), (timer) {
      if (!(ModalRoute.of(context)?.isCurrent ?? true) || !TickerMode.valuesOf(context).enabled) {
        return;
      }
      final _Footfall sample = _now;
      _history.add(sample);
      final _Footfall next = _history.removeAt(0);
      if (next != _played) {
        setState(() => _played = next);
      }
      if (next == sample && _history.every((frame) => frame == sample)) {
        timer.cancel();
        _timer = null;
        _history.clear();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final _Lens lens = widget.lens;
    final bool moving = _played.pose >= 0;
    final int pose = moving ? _played.pose : 0;
    final double x = _played.x;
    final double dx = (x - widget.scene.x).abs();
    final bool mirror = _room == 3;
    final double visibility = _part(dx, 2, 14);
    return Stack(
      children: [
        if (mirror && (x - 100).abs() < 86)
          lens.place(
            77,
            29,
            46,
            38,
            ClipRect(
              child: Stack(
                children: [
                  Positioned(
                    left: (10 - (x - 100) * .32) * lens.scale,
                    top: 3 * lens.scale,
                    width: 26 * lens.scale,
                    height: 39 * lens.scale,
                    child: Opacity(opacity: .84, child: Transform.flip(flipX: true, child: _Actor.side(moving || dx > 1 ? 'dawn' : 'radio', _played.facing, pose))),
                  ),
                  const Positioned.fill(child: ColoredBox(color: Color(0x303f6984))),
                ],
              ),
            ),
            key: const ValueKey('walking-reflection'),
          ),
        if (visibility > 0 || _room == 4)
          lens.figure(
            x + (_room == 4 ? 12 : 0),
            Opacity(opacity: _room == 4 ? .55 : (.13 + _room * .095) * visibility, child: _Actor.side('radio', _played.facing, pose)),
            key: const ValueKey('borrowed-walk'),
          ),
      ],
    );
  }
}

/// One silent entrance per crossing of the ruined sets. The sound and the
/// lit prop precede the figure. The fourth knock always has a visual accent.
class _DawnMemory extends StatelessWidget {
  const _DawnMemory(this.scene, this.lens, this.animate);
  final _SideScene scene;
  final _Lens lens;
  final bool animate;

  @override
  Widget build(BuildContext context) {
    final int room = scene.s.room;
    final double x = const [190.0, 164.0, 192.0, 148.0, 146.0][room];
    final bool near = (scene.x - x).abs() < 88;
    final String sound = const ['shutter', 'board', 'bell', 'spin', 'knocks'][room];
    return Stack(
      children: [
        if (animate) _Double(scene, lens),
        if (near)
          _SceneClock(
            key: ValueKey('memory-$sound'),
            lastTick: 35,
            cue: (1, () => scene.cue(sound)),
            builder: (frame) {
              final int tick = animate ? frame.clamp(0, 35) : 14;
              final int start = room == 4 ? 10 : 4;
              final double show = _part(tick.toDouble(), start.toDouble(), start + 4.0) * (1 - _part(tick.toDouble(), 25, 35));
              final int walk = (tick - start).clamp(0, 11);
              final double at = x + walk * 1.6;
              return Stack(
                children: [
                  Positioned.fill(child: CustomPaint(painter: _Recollection(lens, x, room, tick))),
                  if (show > 0)
                    lens.place(
                      at - 13,
                      58,
                      26,
                      39,
                      Opacity(
                        opacity: show * .75,
                        child: _Actor.side(
                          chapterIds[room],
                          walk < 11 || room == 2 ? 1 : 0,
                          walk < 11
                              ? 6 + walk % 4
                              : tick < 21
                              ? 4
                              : 5,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
      ],
    );
  }
}

class _Recollection extends CustomPainter {
  const _Recollection(this.lens, this.x, this.room, this.tick);
  final _Lens lens;
  final double x;
  final int room;
  final int tick;
  @override
  void paint(Canvas canvas, Size size) {
    canvas.translate(-lens.camera * lens.scale, lens.top);
    canvas.scale(lens.scale);
    final Paint ink = Paint()..isAntiAlias = false;
    final double alpha = 1 - _part(tick.toDouble(), 26, 35);
    void box(num left, num top, num w, num h, Color color) =>
        canvas.drawRect(Rect.fromLTWH(left.roundToDouble(), top.roundToDouble(), w.toDouble(), h.toDouble()), ink..color = color.withValues(alpha: color.a * alpha));
    switch (room) {
      case 0:
        if (tick > 0 && tick < 4) {
          box(x - 22, 53, 43, 33, _paper.withValues(alpha: .42));
        }
        box(x + 24, 78, 23, 17, _paper);
        box(x + 26, 80, 19, 12, _night);
        for (int i = 0; i < 4; i++) {
          box(x + 27 + 4 * i, 83 + i % 2, 3, 7, _rim);
        }
        box(x + 43, 80, 3, 13, _emberDeep);
      case 1:
        for (int i = 0; i < 3; i++) {
          final double lamp = x - 5 + i * 24;
          box(lamp, 34, 8, 4, _ink);
          if (i == 1 || tick < 7) {
            box(lamp + 1, 38, 6, 2, _lampLight);
            for (int j = 0; j < 18; j++) {
              box(lamp + 1 - j * .7, 40 + j * 3, 6 + 1.4 * j, 3, _lampLight.withValues(alpha: .14));
            }
          }
        }
      case 2:
        for (int i = 0; i < 2; i++) {
          if (tick > i * 7) {
            box(209 + 26 * i, 71, 7, 3, _ember);
            box(214 + 26 * i, 69, 2, 7, _ember);
            box(216 + 26 * i, 71, 2, 3, _paper);
          }
        }
      case 3:
        final double h = math.sin(math.pi * _part(tick.toDouble(), 4, 23));
        final double w = tick % 3 == 0 ? 2 : 5;
        box(x + 14 + tick - w / 2, 104 - 56 * h, w, 5, _emberDeep);
        box(x + 14 + tick - w / 2, 103 - 56 * h, w, 3, _lampLight);
      case 4:
        for (int i = 0; i < 4; i++) {
          if (tick >= 1 + 2 * i) {
            box(x + 8 * i, 52 - (i == 3 ? 5 : 0), 4, i == 3 ? 11 : 6, i == 3 ? _lampLight : _paper);
          }
        }
    }
  }

  @override
  bool shouldRepaint(_Recollection old) => old.tick != tick || old.lens != lens;
}
