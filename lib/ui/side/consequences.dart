part of '../game_app.dart';

/// Plays directly on the painted set. A fresh visit only shows the lasting
/// result. Nothing here can unlock a door, acquire an item or move the player.
class _Aftermath extends StatelessWidget {
  const _Aftermath(this.scene, this.lens);
  final _SideScene scene;
  final _Lens lens;

  @override
  Widget build(BuildContext context) {
    final StageRoom room = scene.room;
    final Set<String> seen = scene.s.seen;
    final bool still = MediaQuery.disableAnimationsOf(context);
    Widget beat(String id, int end, Widget Function(int) draw, {Key? key, Map<int, String> sounds = const {}}) {
      if (still || !scene.reactions.contains(id)) {
        return draw(end);
      }
      return Positioned.fill(
        key: key ?? ValueKey('effect-$id'),
        child: _SceneClock(
          lastTick: end,
          onTick: (tick) {
            if (sounds[tick] case final String cue) {
              scene.cue(cue);
            }
          },
          builder: (tick) => Stack(children: [draw(math.min(tick, end))]),
        ),
      );
    }

    Widget paint(String id, int tick) => Positioned.fill(child: CustomPaint(painter: _SetMarks(lens, id, tick)));
    return Stack(
      children: [
        // One discovery can animate the set and unlock several doors at once.
        // Each door needs its own clock, keyed by its destination.
        for (final entry in room.doors.entries)
          if (scene.s.story.rooms[entry.key].gate case final String gate
              when entry.value.kind == DoorKind.back && entry.key > scene.s.room && gate.isNotEmpty && seen.contains(gate) && scene.opening != entry.value)
            beat(
              gate,
              6,
              (tick) => _swingDoor(lens, room, seen, entry.value, .49 * tick / 6, key: ValueKey('open-${entry.key}')),
              key: ValueKey('door-effect-${entry.key}'),
            ),
        if (room.spots['threshold'] case final StageSpot photo when room.backdrop == 'noir-landing')
          lens.place(
            photo.x - 9,
            photo.y - 5,
            18,
            11,
            Transform.rotate(
              angle: .13,
              child: ColoredBox(
                color: _parchment,
                child: Padding(
                  padding: EdgeInsets.all(lens.scale),
                  child: const _Art('assets/exploration/rooms/noir-depot.png'),
                ),
              ),
            ),
          ),
        if (room.backdrop == 'noir-office' && seen.contains('clip') && !seen.contains('class'))
          beat(
            'clip',
            8,
            (tick) => lens.place(
              155,
              46,
              36,
              37,
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned.fill(
                    child: ClipRect(
                      child: Stack(
                        children: [
                          Positioned(
                            left: -155 * lens.scale,
                            top: -46 * lens.scale,
                            width: room.width * lens.scale,
                            height: Stage.height * lens.scale,
                            child: const _Art('assets/exploration/rooms/noir-office-empty-frame.png', fit: BoxFit.fill),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    left: (4 + tick * .24) * lens.scale,
                    top: (3 + tick * tick * .21) * lens.scale,
                    width: 25 * lens.scale,
                    height: 17 * lens.scale,
                    child: Transform.rotate(
                      angle: tick * .022,
                      child: const CustomPaint(painter: _SchoolPortrait(false, false, 0)),
                    ),
                  ),
                ],
              ),
            ),
            sounds: {7: 'passage'},
          ),
        if (room.backdrop == 'noir-bedroom' && seen.contains('shutters')) ...[
          beat(
            'shutters',
            8,
            (tick) => lens.place(
              0,
              0,
              room.width.toDouble(),
              Stage.height.toDouble(),
              Opacity(
                opacity: 1 - tick / 8,
                child: const _Art('assets/exploration/rooms/noir-bedroom.png', fit: BoxFit.fill),
              ),
            ),
          ),
          if (seen.contains('foot')) beat('foot', 20, (tick) => paint('foot', tick)),
          if (seen.contains('keepsake')) paint('keepsake', 0),
        ],
        if (room.backdrop == 'stage-pit' && seen.contains('piano'))
          beat('piano', 32, (tick) => paint('piano', tick), sounds: {1: 'applause', 6: 'step-wood-0', 10: 'step-wood-1', 14: 'step-wood-0', 18: 'step-wood-1', 22: 'step-wood-0'}),
        if (room.backdrop == 'forest-grove' && seen.contains('call')) beat('call', 17, (tick) => paint('call', tick), sounds: {1: 'wind'}),
        if (room.backdrop == 'stage-stage' && seen.contains('marks')) beat('marks', 12, (tick) => paint('marks', tick)),
        if (room.backdrop == 'forest-ford' && seen.contains('cross'))
          beat('cross', 24, (tick) => lens.place(290, 49, 21, 32, Opacity(opacity: math.sin(math.pi * tick / 24) * .88, child: _Actor.side('shadow', 0, tick < 6 ? 0 : 4 + tick ~/ 4 % 2)))),
        if (room.backdrop == 'circus-boxOffice' && seen.contains('till')) beat('till', 13, (tick) => paint('till', tick), sounds: {2: 'coin'}),
        if (room.backdrop == 'radio-hydrophone' && seen.contains('pulse'))
          beat('pulse', 24, (tick) => paint('pulse', tick), sounds: {2: 'replay-step', 8: 'replay-step', 12: 'replay-step', 20: 'replay-step'}),
        if (room.backdrop == 'dawn-costumes' && seen.contains('play'))
          beat(
            'play',
            10,
            (tick) => lens.place(
              188 + tick.toDouble(),
              64,
              29,
              44,
              ColorFiltered(colorFilter: const ColorFilter.mode(_silhouette, BlendMode.srcIn), child: _Actor.side('stage', 1, tick < 7 ? 6 + tick % 4 : 4)),
            ),
          ),
        if (room.backdrop == 'dawn-ashes' && seen.contains('embers')) beat('embers', 24, (tick) => paint('embers', tick), sounds: {2: 'static'}),
        if (room.backdrop == 'radio-studio' && seen.contains('mic')) paint('mic', 0),
        if (room.backdrop == 'dawn-mirrors' && seen.contains('wheel')) beat('wheel', 14, (tick) => paint('wheel', tick), sounds: {3: 'coin'}),
        if (room.backdrop == 'circus-ring' && seen.contains('pendulum')) beat('pendulum', 26, (tick) => paint('pendulum', tick), sounds: {2: 'coin'}),
      ],
    );
  }
}

/// A view through the office window. The actual alley keeps the door open
/// and the lieutenant's absence is governed by the same discovery.
class _Dispatch extends StatelessWidget {
  const _Dispatch(this.cue);
  final ValueChanged<String> cue;
  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) {
      return const SizedBox.shrink();
    }
    return _SceneClock(
      lastTick: 38,
      onTick: (tick) {
        if (tick == 1) {
          cue('receiver');
        } else if (tick == 6) {
          cue('passage');
        }
      },
      builder: (tick) {
        if (tick >= 38) {
          return const SizedBox.shrink();
        }
        final double t = _part(tick.toDouble(), 6, 32);
        final bool portrait = MediaQuery.orientationOf(context) == Orientation.portrait;
        return Align(
          alignment: portrait ? const Alignment(.8, -.4) : const Alignment(.84, .24),
          child: FractionallySizedBox(
            widthFactor: portrait ? .56 : .35,
            heightFactor: portrait ? .24 : .36,
            child: Opacity(
              opacity: math.min(_part(tick.toDouble(), 0, 3), 1 - _part(tick.toDouble(), 32, 38)),
              child: FittedBox(
                child: Container(
                  width: 144,
                  height: 85,
                  decoration: BoxDecoration(border: Border.all(width: 3, color: _rim)),
                  child: ClipRect(
                    child: Stack(
                      children: [
                        const Positioned(left: -291, top: -46, width: 448, height: 144, child: _Art('assets/exploration/rooms/noir-alley-without-ticket.png', fit: BoxFit.fill)),
                        Positioned(
                          left: 90,
                          top: 20,
                          width: 22 * _part(tick.toDouble(), 2, 6),
                          height: 46,
                          child: const ColoredBox(color: _night),
                        ),
                        Positioned(left: 47 - 82 * t, top: 21, width: 32, height: 48, child: _Actor.side('lieutenant', t == 0 ? 1 : 3, t == 0 ? 4 : 6 + tick % 4)),
                        const Positioned(left: 66, top: 0, bottom: 0, width: 4, child: ColoredBox(color: _panel)),
                        const Positioned(left: 0, right: 0, top: 17, height: 3, child: ColoredBox(color: _panel)),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _SetMarks extends CustomPainter {
  const _SetMarks(this.lens, this.id, this.tick);
  final _Lens lens;
  final String id;
  final int tick;
  @override
  void paint(Canvas canvas, Size size) {
    canvas.translate(-lens.camera * lens.scale, lens.top);
    canvas.scale(lens.scale);
    final Paint ink = Paint()..isAntiAlias = false;
    void box(num x, num y, num w, num h, Color c) => canvas.drawRect(Rect.fromLTWH(x.roundToDouble(), y.roundToDouble(), w.toDouble(), h.toDouble()), ink..color = c);
    switch (id) {
      case 'foot':
      case 'piano':
        final bool piano = id == 'piano';
        for (int i = 0; i < (piano ? 5 : 9); i++) {
          final int age = tick - (piano ? 6 + 4 * i : 2 * i);
          if (age < 0) {
            continue;
          }
          final int x = piano ? 143 + i * 16 : 248 + i * 12;
          final int y = 111 + i % 2 * 4;
          final Color print = (piano ? _paper : const Color(0xffc7a6ff)).withValues(
            alpha: age < 3
                ? .94
                : piano
                ? .24
                : .65,
          );
          box(x, y, 5, 2, print);
          box(x - 3, y, 2, 2, print);
          if (age < 5) {
            for (int j = 0; j < 7; j++) {
              box(x + (j - 3) * (age + 1), y - (j % 3 + 1) * age, 1, 1, print);
            }
          }
        }
        if (piano) {
          if (tick < 5) {
            for (int i = 0; i < 7; i++) {
              final double extent = (tick + i) % 3 + 1;
              box(135 + i * 5, 65 - extent, 2, extent * 2, _paper);
            }
          }
          final double x = 143 + math.min(64, math.max(0, tick - 6) * 4);
          canvas.drawPath(
            Path()
              ..moveTo(203, 0)
              ..lineTo(211, 0)
              ..lineTo(x + 23, 112)
              ..lineTo(x - 23, 112)
              ..close(),
            ink..color = _ember.withValues(alpha: .14),
          );
          canvas.drawOval(Rect.fromCenter(center: Offset(x, 113), width: 46, height: 6), ink..color = _lampLight.withValues(alpha: .4));
        }
      case 'keepsake':
        box(310, 44, 4, 4, _moonLight);
        box(309, 49, 6, 3, _moonLight);
      case 'call':
        for (int i = 0; i < 8; i++) {
          final int x = 238 + i * 5 + tick * (i.isEven ? -4 : 3);
          final int y = 51 - (tick - i % 4) * 5 - i;
          box(x, y, 4, 2, _ink);
          for (final int edge in [-1, 1]) {
            box(x + edge * 3, y + ((i + tick) % 4 < 2 ? -2 : 2), 4, 2, _blueInk);
          }
        }
      case 'marks':
        for (int i = 0; i < 3; i++) {
          if (tick >= i * 4) {
            for (int j = -4; j <= 4; j++) {
              box(199 + 26 * i + j, 113 + j ~/ 2, 2, 1, _paper);
              box(199 + 26 * i + j, 113 - j ~/ 2, 2, 1, _paper);
            }
          }
        }
      case 'till':
        final int y = 66 + (12 * math.sin(math.pi * tick / 13)).round();
        box(184, y, 17, 5, _ink);
        box(185, y + 1, 15, 3, _wine);
        box(191, y + 2, 3, 1, _lampLight);
      case 'pulse':
        box(121, 66, 42, 28, _parchment);
        box(122, 83, 39, 1, _rim);
        for (final int second in [1, 4, 6, 10]) {
          if (tick >= 2 * second) {
            final int x = 122 + second * 3;
            box(x - 1, 79, 3, 5, _wine);
            box(x, 73, 1, 6, _wine);
          }
        }
        box(122 + tick * 1.5, 65, 2, 20, _night);
      case 'embers':
        for (int i = 0; i < 14; i++) {
          final double u = _part(tick.toDouble(), i * .7, 15 + i * .6);
          box(225 + i % 5 * 2 - 4 + math.sin(i + u * 5) * 4, 109 - u * (19 + i % 3 * 6), 1, 2, _ember.withValues(alpha: 1 - u));
        }
      case 'mic':
        box(203, 19, 37, 5, _safeLight);
        box(220, 19, 3, 5, _paper);
      case 'wheel':
        final int x = 225 + tick * 4;
        box(x, 112 - (14 - tick) * math.sin(tick * .65).abs(), tick == 14 ? 6 : 3, 2, _lampLight);
      case 'pendulum':
        if (tick == 26) {
          return;
        }
        box(110, 79, 84, 21, const Color(0xff503029));
        for (int i = 0; i < 3; i++) {
          final double a = i * math.pi * 2 / 3 + tick * math.pi / 12;
          final int x = 150 + (29 * math.cos(a)).round();
          final int y = 96 + (5 * math.sin(a)).round();
          box(x - 6, y, 14, 4, _wine);
          box(x - 5, y, 12, 1, _ember);
          for (final dx in [-4, 4]) {
            box(x + dx, y + 4, 2, 108 - y, _ink);
          }
        }
    }
  }

  @override
  bool shouldRepaint(_SetMarks oldDelegate) => true;
}
