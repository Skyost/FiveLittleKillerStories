part of '../game_app.dart';

/// Pose columns in the hand-drawn gesture sheet. A performance ends before
/// the discovery is recorded, so a save cannot contain half an interaction.
enum _Gesture {
  gather(430, [4, 5, 6, 6, 5, 4]),
  reach(250, [7, 8, 8, 7]),
  high(300, [7, 8, 19, 19, 8]),
  unlock(380, [7, 9, 9, 10, 10, 7]),
  startle(675, [8, 15, 16, 16, 16, 15, 15]),
  lamp(275, [17, 18, 18, 17]),
  enter(430, []);

  const _Gesture(this.duration, this.poses);
  final int duration;
  final List<int> poses;

  int frame(double progress) => poses[math.min(poses.length - 1, (progress * poses.length).floor())];
}

const _idleArc = [0, 1, 2, 3, 3, 3, 2, 2, 1, 0];

// Each loose object has a second backdrop without it. At contact, swap
// the backdrop and carry its exact cutout on the returning hand.
const _looseProps = ['ticket', 'coin', 'spool'];

Widget _inHand(_Lens lens, String prop, int pose, double x, int facing) {
  final (double dx, double dy) = switch (pose) {
    6 => (12.0, prop == 'ticket' ? 45.0 : 43.0),
    5 => (10.0, 39.0),
    4 => (8.0, 34.0),
    8 => (10.0, 24.0),
    _ => (6.0, 28.0),
  };
  return lens.place(x + (facing == 3 ? -dx : dx) - 10, Stage.floor - 45 + dy - 10, 20, 20, IgnorePointer(child: _Actor.scenery('pickups', _looseProps.indexOf(prop), columns: _looseProps.length)));
}

/// Mount only at rest. Walking, hiding or talking restarts the quiet interval.
class _RestingActor extends StatelessWidget {
  const _RestingActor(this.chapter, this.facing);
  final int chapter;
  final int facing;

  @override
  Widget build(BuildContext context) => _SceneClock(
    builder: (tick) {
      final int phase = tick % (84 + chapter * 5) - 46 - chapter * 2;
      if (phase >= 0 && phase < _idleArc.length) {
        return Transform.flip(flipX: facing == 3, child: _Actor.gesture(chapter, _idleArc[phase]));
      }
      return FractionallySizedBox(
        widthFactor: 2 / 3,
        child: _Actor.side(
          chapterIds[chapter],
          facing,
          tick % 37 == 1
              ? 1
              : tick % 17 < 5
              ? 2
              : 0,
        ),
      );
    },
  );
}

/// The leaf uses the exact texture of this room. Cloth parts from the centre,
/// wood swings about the left jamb, and a bare arch stays open.
Widget _swingDoor(_Lens lens, StageRoom room, Set<String> seen, StageDoor door, double progress, {Key key = const ValueKey('opening-door')}) {
  final bool cloth = door.style == 'velvet' || door.style == 'flap';
  final double t = (progress / .58).clamp(0, 1);
  final double width = cloth ? 32 : 22;
  const double height = 46;
  final double left = door.x - width / 2;
  const double top = Stage.floor - height;
  final double scale = lens.scale;
  Widget leaf(double start, double portion, Alignment alignment) => Align(
    alignment: alignment,
    child: SizedBox(
      width: portion * scale * math.cos(t * 1.48),
      height: height * scale,
      child: ClipRect(
        child: FittedBox(
          fit: BoxFit.fill,
          child: SizedBox(
            width: portion,
            height: height,
            child: Stack(
              children: [
                Positioned(
                  left: -start,
                  top: -top,
                  width: room.width.toDouble(),
                  height: Stage.height.toDouble(),
                  child: _Art(room.image(seen), fit: BoxFit.fill),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
  return lens.place(
    left,
    top,
    width,
    height,
    IgnorePointer(
      child: door.style == 'arch'
          ? const SizedBox.shrink()
          : ColoredBox(
              color: _ink,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  leaf(left, cloth ? width / 2 : width, Alignment.centerLeft),
                  if (cloth) leaf(door.x, width / 2, Alignment.centerRight),
                ],
              ),
            ),
    ),
    key: key,
  );
}

class _BreathAndLamp extends CustomPainter {
  const _BreathAndLamp(this.tick, this.facing, this.pose, {required this.lamp, required this.breath});
  final int tick;
  final int facing;
  final int pose;
  final bool lamp;
  final bool breath;

  @override
  void paint(Canvas canvas, Size size) {
    final double u = size.width / 32;
    canvas.scale(u);
    if (facing == 3) {
      canvas.translate(32, 0);
      canvas.scale(-1, 1);
    }
    final Paint ink = Paint()..isAntiAlias = false;
    final double bob = pose >= 6 && pose.isOdd ? -1 : 0;
    if (breath && facing != 2) {
      final int beat = tick % 11;
      if (beat < 6) {
        ink.color = _mist.withValues(alpha: .64 - .1 * beat);
        final double mouth = facing == 0 ? 17 : 23;
        canvas.drawRect(Rect.fromLTWH(mouth + beat, 18 + bob - beat ~/ 3, 2 + beat / 2, 1), ink);
        if (beat > 1) {
          canvas.drawRect(Rect.fromLTWH(mouth + beat + 2, 16 + bob - beat ~/ 3, 2, 1), ink);
        }
      }
    }
    if (!lamp) {
      return;
    }
    final bool profile = facing.isOdd;
    const double hand = 23;
    if (profile) {
      canvas.drawLine(
        Offset(17, 28 + bob),
        Offset(hand, 26 + bob),
        ink
          ..color = _ink
          ..strokeWidth = 3,
      );
      canvas.drawLine(
        Offset(17, 28 + bob),
        Offset(hand, 26 + bob),
        ink
          ..color = _rim
          ..strokeWidth = 1,
      );
    }
    canvas.translate(hand, (profile ? 27 : 31) + bob);
    canvas.drawRect(const Rect.fromLTWH(-2, 0, 5, 7), ink..color = _ink);
    canvas.drawRect(const Rect.fromLTWH(-1, 2, 3, 4), ink..color = _lampLight);
    canvas.drawRect(const Rect.fromLTWH(0, 3, 1, 2), ink..color = _paper);
    if (profile) {
      final Path beam = Path()
        ..moveTo(1, 2)
        ..lineTo(39, -11)
        ..lineTo(39, 20)
        ..lineTo(1, 6)
        ..close();
      canvas.drawPath(beam, Paint()..shader = ui.Gradient.linear(Offset.zero, const Offset(39, 0), [_lampLight.withValues(alpha: .29), _lampLight.withValues(alpha: 0)]));
    }
  }

  @override
  bool shouldRepaint(_BreathAndLamp old) => tick != old.tick || facing != old.facing || pose != old.pose || lamp != old.lamp || breath != old.breath;
}

// The three chalk marks on Lise's dressing-room mirror must stay readable.
// Only the rehearsal wall, the bathroom and the glass gallery catch a figure.
const _mirrorPanes = {
  'noir-bathroom': [Rect.fromLTRB(150, 51, 168, 70)],
  'stage-rehearsal': [Rect.fromLTRB(186, 38, 328, 98)],
  'circus-mirrors': [
    Rect.fromLTRB(62, 40, 84, 96),
    Rect.fromLTRB(102, 40, 124, 96),
    Rect.fromLTRB(142, 40, 164, 96),
    Rect.fromLTRB(222, 40, 244, 96),
    Rect.fromLTRB(262, 40, 284, 96),
    Rect.fromLTRB(302, 40, 324, 96),
  ],
};

typedef _Reflection = ({double x, int facing, int pose, bool hidden});

/// Sample the performer in room coordinates. The glass lags by two frames
/// while the camera and the edges of the mirror remain perfectly synchronous.
class _MirrorEcho extends StatefulWidget {
  const _MirrorEcho(this.lens, this.panes, this.name, this.x, this.facing, this.pose, this.hidden);
  final _Lens lens;
  final List<Rect> panes;
  final String name;
  final double x;
  final int facing;
  final int pose;
  final bool hidden;

  _Reflection get sample => (x: x, facing: facing, pose: pose, hidden: hidden);

  @override
  State<_MirrorEcho> createState() => _MirrorEchoState();
}

class _MirrorEchoState extends State<_MirrorEcho> with SingleTickerProviderStateMixin {
  late _Reflection image = widget.sample;
  late _Reflection next = widget.sample;
  late final Ticker _clock = createTicker(_sample);
  int previous = 0;
  int stops = 0;
  int? stoppedAt;
  bool get onStage => widget.name == 'stage';

  @override
  void didUpdateWidget(_MirrorEcho oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.pose >= 0 || widget.hidden) {
      stoppedAt = null;
    }
    if (!_clock.isActive && widget.sample != image) {
      previous = 0;
      _clock.start();
    }
  }

  void _sample(Duration elapsed) {
    final int tick = elapsed.inMilliseconds ~/ 125;
    if (tick <= previous) {
      return;
    }
    previous = tick;
    setState(() {
      final _Reflection live = widget.sample;
      if (onStage && next.pose >= 0 && live.pose < 0 && !live.hidden && live.x >= 190 && live.x <= 322) {
        stops++;
        stoppedAt = tick;
      }
      image = next;
      next = live;
      if (onStage && !live.hidden) {
        final int sign = live.facing == 3 ? -1 : 1;
        if (stoppedAt case final int start) {
          // Continue alone, turn towards the player, then freeze.
          final int age = tick - start;
          final double offset = (age * 5.0).clamp(0, 16);
          image = (
            x: (live.x + sign * offset).clamp(191, 322),
            facing: age < 5 ? live.facing : 2,
            pose: age < 4
                ? 6 + age
                : age < 7
                ? 4
                : 0,
            hidden: false,
          );
        } else if (live.pose >= 0 && stops > 0) {
          image = (x: live.x + sign * 12, facing: live.facing, pose: 6 + (live.pose - 5) % 4, hidden: false);
        } else if (live.pose >= 0 && (live.x < 220 || live.x > 302)) {
          image = live;
        }
      }
    });
    if (stoppedAt == null && image == next || stoppedAt != null && tick - stoppedAt! >= 8) {
      _clock.stop();
    }
  }

  @override
  void dispose() {
    _clock.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final _Lens lens = widget.lens;
    final double u = lens.scale;
    final bool small = widget.name == 'noir';
    final int facing = switch (image.facing) {
      0 => 2,
      2 => 0,
      _ => image.facing,
    };
    return Stack(
      children: [
        if (!image.hidden)
          for (final Rect pane in widget.panes)
            if (image.x > pane.left - 13 && image.x < pane.right + 13)
              lens.place(
                pane.left,
                pane.top,
                pane.width,
                pane.height,
                ClipRect(
                  child: Stack(
                    children: [
                      Positioned(
                        left: (image.x - pane.left - 16) * u,
                        top: (small ? -5 : pane.height - 44) * u,
                        width: 32 * u,
                        height: 48 * u,
                        child: Opacity(opacity: .53, child: _Actor.side(widget.name, facing, image.pose < 0 ? 0 : image.pose)),
                      ),
                    ],
                  ),
                ),
              ),
      ],
    );
  }
}
