part of '../game_app.dart';

/// Both outcomes are already durable. The projector can be stopped or
/// replayed without trying the last choice a second time.
class _Finale extends StatefulWidget {
  const _Finale({super.key, required this.s, required this.cue, required this.summary});
  final Session s;
  final ValueChanged<String> cue;
  final Widget Function(Widget art, bool still, VoidCallback replay) summary;
  @override
  State<_Finale> createState() => _FinaleState();
}

class _FinaleState extends State<_Finale> {
  bool finished = false;
  bool get trapped => widget.s.phase == Phase.trapped;
  int get end => trapped ? 124 : 138;
  int last = 0;
  void _skip() => setState(() => finished = true);
  void _replay() => setState(() {
    last = 0;
    finished = false;
  });
  void _tick(int tick) {
    final List<(int, String)> sounds = trapped
        ? const [(1, 'static'), (17, 'passage'), (47, 'knocks'), (91, 'brakes')]
        : const [(5, 'step-wood-0'), (12, 'step-wood-1'), (23, 'brakes'), (95, 'finding'), (123, 'knocks')];
    for (final (at, sound) in sounds.reversed) {
      if (last < at && at <= tick) {
        widget.cue(sound);
        break;
      }
    }
    last = tick;
    if (tick >= end) {
      _skip();
    }
  }

  Widget _frame(int tick) => LayoutBuilder(
    builder: (context, box) {
      // On a phone the camera travels along the window, following the
      // reflections back to the driver's lamp. Keep a little headroom for
      // subtitles and maintain the original framing on a wide display.
      final double t = tick.toDouble();
      final double pan = trapped
          ? .27 * _part(t, 73, 107)
          : tick < 24
          ? 0
          : -.31 + .71 * _part(t, 26, 74) - 1.4 * _part(t, 78, 94) + 1.08 * _part(t, 105, 124);
      return ColoredBox(
        color: _ink,
        child: Center(
          child: AspectRatio(
            aspectRatio: box.maxWidth >= box.maxHeight ? 2 : .98,
            child: ClipRect(
              child: FittedBox(
                fit: BoxFit.cover,
                alignment: Alignment(pan, 0),
                child: SizedBox(width: 288, height: 144, child: ClipRect(child: trapped ? _EmptyCoach(tick) : _MorningCoach(widget.s, tick))),
              ),
            ),
          ),
        ),
      );
    },
  );
  @override
  Widget build(BuildContext context) {
    final bool still = MediaQuery.disableAnimationsOf(context);
    if (finished || still) {
      return widget.summary(_frame(end), still, _replay);
    }
    return Focus(
      onKeyEvent: (node, event) {
        if (event is KeyDownEvent && {LogicalKeyboardKey.keyE, LogicalKeyboardKey.escape}.contains(event.logicalKey)) {
          _skip();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: _SceneClock(
        lastTick: end,
        onTick: _tick,
        builder: (tick) {
          final bool speaking = trapped ? tick >= 47 && tick < 79 : tick >= 92 && tick < 118;
          return Stack(
            fit: StackFit.expand,
            children: [
              _frame(tick),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Stack(
                    children: [
                      Align(
                        alignment: Alignment.topRight,
                        child: _Frame(child: _Button(strings.vigil.skip, Icons.skip_next, _skip, autofocus: true)),
                      ),
                      if (speaking)
                        Align(
                          alignment: Alignment.bottomCenter,
                          child: _Frame(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              child: _Subtitles([if (trapped) (_campers[4], strings.endings.last) else (strings.staging.hero, strings.endings.leaveOn)]),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Follow the voice from the receiver to the player's mouth. The last
/// camera move brings the road from the prologue back into the frame.
class _EmptyCoach extends StatelessWidget {
  const _EmptyCoach(this.tick);
  final int tick;
  @override
  Widget build(BuildContext context) {
    final double t = tick.toDouble();
    if (tick < 15) {
      return Stack(
        fit: StackFit.expand,
        children: [
          const _Art('assets/exploration/rooms/dawn-rescue.png'),
          Positioned(left: 146, top: 61, width: 40, height: 60, child: _Actor.side('dawn', 1, tick < 5 ? 4 : 5)),
          CustomPaint(painter: _Effects(4, _Shot.closing, .36 + .42 * tick / 15)),
        ],
      );
    }
    if (tick >= 44 && tick < 73) {
      final bool talking = tick >= 47 && tick < 68;
      final int pose = talking ? _expression(tick, 5, speaking: true) : 0;
      return Stack(
        key: const ValueKey('borrowed-voice'),
        fit: StackFit.expand,
        children: [
          const _Art(_camp, alignment: Alignment(.4, .4)),
          const ColoredBox(color: Color(0x9e130e1c)),
          Positioned(left: 73, top: -9, width: 142, height: 213, child: _Actor.side('dawn', 0, pose)),
          if (talking)
            Positioned(
              left: 73,
              top: -9,
              width: 142,
              height: 213,
              child: Opacity(opacity: .17 + .12 * math.sin(tick * 2), child: _Actor.side('radio', 0, pose)),
            ),
          for (int i = 0; i < 4; i++)
            if (tick >= 47 + 2 * i)
              Positioned(
                left: 178 + i * 8,
                top: i == 3 ? 50 : 56,
                width: 6,
                height: i == 3 ? 18 : 6,
                child: ColoredBox(color: i == 3 ? _lampLight : _paper),
              ),
        ],
      );
    }
    final double retreat = Curves.easeInOut.transform(_part(t, 73, 112));
    final double scale = tick < 44 ? 2.4 - 1.63 * _part(t, 15, 37) : 1.23 - .68 * retreat;
    final double cx = 402 - 64 * retreat;
    final double cy = tick < 44 ? 231 : math.min(400 - 72 / scale, 256 + 39 * retreat);
    final double relit = _part(t, 16, 24);
    return Stack(
      children: [
        Positioned(
          left: 144 - cx * scale,
          top: 72 - cy * scale,
          width: 600 * scale,
          height: 400 * scale,
          child: FittedBox(
            child: SizedBox(
              width: 600,
              height: 400,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  const _Art(_camp, fit: BoxFit.fill),
                  if (relit < 1) const CustomPaint(painter: _LastEmbers()),
                  Opacity(opacity: relit, child: const _CampWorld(0)),
                  CustomPaint(key: const ValueKey('empty-coach'), painter: _Road(_part(t, 92, 122))),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
