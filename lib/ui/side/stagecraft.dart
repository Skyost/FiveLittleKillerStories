part of '../game_app.dart';

/// Local performances use room coordinates. They never consume a gesture
/// meant for the floor, a person, a puzzle or a refuge.
class _TaleStage extends StatelessWidget {
  const _TaleStage(this.scene, this.lens, this.animate, {super.key});
  final _SideScene scene;
  final _Lens lens;
  final bool animate;

  @override
  Widget build(BuildContext context) {
    final double x = scene.x;
    final String room = scene.room.backdrop;
    switch (room) {
      case 'stage-stage':
        // Billy crosses a pressure board. The flat descends on two lines;
        // walking back reveals the painted skyline behind it again.
        final double drop = scene.s.seen.contains('marks') ? 1 : _part(x, 172, 267);
        return Stack(
          children: [
            if (drop > 0)
              TweenAnimationBuilder<double>(
                tween: Tween(end: drop),
                duration: Duration(milliseconds: animate ? 340 : 0),
                builder: (context, value, child) => Stack(
                  children: [
                    for (final double left in [180.0, 279.0]) lens.place(left, 0, 1, 29 + value * 63, const ColoredBox(color: _rim)),
                    lens.place(166, -61 + value * 90, 128, 64, child!, key: const ValueKey('flying-flat')),
                  ],
                ),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    border: Border.all(color: _ink, width: lens.scale * 2),
                  ),
                  child: const _Art('assets/exploration/rooms/stage-curtainCall.png', fit: BoxFit.fill),
                ),
              ),
            if (drop > .45)
              _SceneClock(
                lastTick: 5,
                cue: (1, () => scene.cue('board')),
                builder: (_) => const SizedBox.shrink(),
              ),
          ],
        );
      case 'forest-ford':
        if ((x - 183).abs() > 88 || scene.s.seen.contains('cross')) {
          return const SizedBox.shrink();
        }
        return _SceneClock(
          key: const ValueKey('across-the-ford'),
          lastTick: 42,
          cue: (2, () => scene.cue('bell')),
          builder: (time) {
            final int t = animate ? time.clamp(0, 42) : 18;
            final double fade = _part(t.toDouble(), 3, 10) * (1 - _part(t.toDouble(), 26, 42));
            return Stack(
              children: [
                lens.place(175 + t * .65, 57, 25, 25, Opacity(opacity: fade * .9, child: _Actor.vignette(2, (t ~/ 4) % 4))),
                lens.place(
                  191 + t * .65,
                  82,
                  16,
                  6,
                  Opacity(
                    opacity: fade * .5,
                    child: const CustomPaint(painter: _Wake()),
                  ),
                ),
                if (t > 7 && t < 39) lens.place(138 + t * 2, 53, 14, 21, Opacity(opacity: fade * .7, child: _Actor.side('shadow', 1, 6 + t % 4))),
              ],
            );
          },
        );
      case 'circus-ring':
        return _Salute(scene, lens, animate);
      case 'radio-studio':
      case 'radio-booth':
        final bool studio = room == 'radio-studio';
        final bool live = scene.pose < 0;
        final double signal = studio ? .46 + .54 * _part(x, 77, 166) : .6 * _part(x, 119, 215);
        return Stack(
          children: [
            if (studio)
              lens.place(
                151,
                32,
                142,
                51,
                Opacity(
                  opacity: signal,
                  child: const _Art(_camp, alignment: Alignment(.32, .08)),
                ),
                key: const ValueKey('clearing-on-air'),
              ),
            if (studio)
              for (final double left in [198.0, 238.0]) lens.place(left, 32, 1, 51, const ColoredBox(color: _ink)),
            lens.place(
              studio ? 124 : 52,
              89,
              52,
              22,
              Opacity(opacity: signal, child: const _Log()),
              key: const ValueKey('borrowed-seat'),
            ),
            if (studio && live) lens.place(131, 60, 30, 44, Opacity(opacity: signal * .8, child: _Actor.side('dawn', scene.facing, 0))),
            if (studio) lens.place(200, 17, 45, 9, ColoredBox(color: live ? _safeLight.withValues(alpha: .6) : _night.withValues(alpha: .75))),
            if (signal > 0)
              lens.place(
                studio ? 155 : 83,
                83,
                27,
                28,
                Opacity(
                  opacity: signal,
                  child: _SceneClock(builder: (t) => _Actor.campStrip('flame', t % 8, columns: 16)),
                ),
              ),
          ],
        );
      default:
        if (scene.s.isDawn && scene.s.room < 5) {
          return _DawnMemory(scene, lens, animate);
        }
        return const SizedBox.shrink();
    }
  }
}

class _Log extends StatelessWidget {
  const _Log();
  @override
  Widget build(BuildContext context) => const ClipRect(
    child: FittedBox(
      fit: BoxFit.fill,
      child: SizedBox(
        width: 52,
        height: 22,
        child: Stack(
          children: [
            Positioned(left: -143, top: -87, width: 448, height: 144, child: _Art('assets/exploration/rooms/dawn-ashes.png', fit: BoxFit.fill)),
          ],
        ),
      ),
    ),
  );
}

class _Wake extends CustomPainter {
  const _Wake();
  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 16, size.height / 6);
    final Paint ink = Paint()
      ..color = _moonLight
      ..isAntiAlias = false;
    canvas.drawRect(const Rect.fromLTWH(3, 0, 11, 1), ink);
    canvas.drawRect(const Rect.fromLTWH(0, 2, 16, 1), ink);
    canvas.drawRect(const Rect.fromLTWH(5, 5, 7, 1), ink);
  }

  @override
  bool shouldRepaint(_Wake old) => false;
}

/// Each mark on the ring floor cues its own artist. The house applauds
/// when Michael leads them in the drum's order. It is a rehearsal, never
/// an extra gate on the actual stool puzzle.
class _Salute extends StatefulWidget {
  const _Salute(this.scene, this.lens, this.animate);
  final _SideScene scene;
  final _Lens lens;
  final bool animate;
  @override
  State<_Salute> createState() => _SaluteState();
}

class _SaluteState extends State<_Salute> {
  static const List<double> marks = [120, 150, 180];
  int next = 0;
  int? last;
  int take = 0;
  @override
  void didUpdateWidget(_Salute oldWidget) {
    super.didUpdateWidget(oldWidget);
    final double x = widget.scene.x;
    final double before = oldWidget.scene.x;
    if (x == before) {
      return;
    }
    for (int i = 0; i < marks.length; i++) {
      final double dx = x - marks[i];
      if (dx.abs() > 11 && dx * (before - marks[i]) > 0) {
        continue;
      }
      if (last == i) {
        continue;
      }
      last = i;
      take++;
      next = i == next
          ? i + 1
          : i == 0
          ? 1
          : 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final _Lens lens = widget.lens;
    final bool encore = next == 3;
    return _SceneClock(
      key: ValueKey(take),
      lastTick: 18,
      cue: last == null ? null : (2, () => widget.scene.cue(encore ? 'applause' : 'clap')),
      builder: (frame) {
        final int tick = widget.animate ? frame.clamp(0, 18) : 6;
        return Stack(
          children: [
            if (widget.animate)
              Positioned.fill(
                child: TweenAnimationBuilder<double>(
                  tween: Tween(
                    end: switch (widget.scene.facing) {
                      3 => -1,
                      1 => 1,
                      _ => 0,
                    },
                  ),
                  duration: const Duration(milliseconds: 920),
                  builder: (context, look, _) => CustomPaint(painter: _Audience(lens, widget.scene.x, look, last == null ? null : marks[last!], tick, encore)),
                ),
              ),
            for (int i = 0; i < marks.length; i++) ...[
              lens.place(
                marks[i] - 14,
                60 - i * 2.8,
                28,
                41,
                ClipRect(
                  child: Transform.translate(
                    offset: Offset(0, (i == last || encore) && tick < 11 ? lens.scale * 7 * math.sin(math.pi * tick / 11) : 0),
                    child: ColorFiltered(
                      colorFilter: ColorFilter.mode(const [_lampLight, _moonLight, _paper][i], BlendMode.modulate),
                      child: _Actor.side('clown', 0, (i == last || encore) && tick < 11 ? 5 : 0),
                    ),
                  ),
                ),
              ),
              lens.place(marks[i] - 7, 35, 14, 14, CustomPaint(painter: _Makeup(i, i == last || encore)), key: ValueKey('bow-$i')),
              lens.place(marks[i] - 7, 114, 14, 2, ColoredBox(color: i == last || encore ? _lampLight : _rim)),
            ],
          ],
        );
      },
    );
  }
}

/// These match the order on the drum and in the make-up boxes.
class _Makeup extends CustomPainter {
  const _Makeup(this.index, this.lit);
  final int index;
  final bool lit;
  static const _shapes = [
    ['#..#..#', '##.#.##', '#######', '.#####.', '.#####.'],
    ['.#####.', '#.....#', '#.###.#', '#.#.#.#', '#.###.#', '#.....#', '.#####.'],
    ['...#...', '..###..', '..###..', '.#####.', '#######', '.#####.', '..###..'],
  ];
  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 11, size.height / 11);
    final Paint ink = Paint()
      ..isAntiAlias = false
      ..color = _ink;
    canvas.drawRect(const Rect.fromLTWH(0, 0, 11, 11), ink);
    final List<String> rows = _shapes[index];
    ink.color = lit ? _lampLight : _paper;
    for (int y = 0; y < rows.length; y++) {
      for (int x = 0; x < 7; x++) {
        if (rows[y][x] == '#') {
          canvas.drawRect(Rect.fromLTWH(x + 2, y + (11 - rows.length) / 2, 1, 1), ink);
        }
      }
    }
  }

  @override
  bool shouldRepaint(_Makeup old) => index != old.index || lit != old.lit;
}
