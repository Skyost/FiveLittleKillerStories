part of '../game_app.dart';

/// The road and the short bend of trail are part of the same clearing.
/// Until the player takes their seat, leaving for the title costs no save.
class _Prologue extends StatefulWidget {
  const _Prologue({required this.done, required this.home, required this.cue});
  final VoidCallback done;
  final VoidCallback home;
  final ValueChanged<String> cue;
  @override
  State<_Prologue> createState() => _PrologueState();
}

class _PrologueState extends State<_Prologue> with TickerProviderStateMixin {
  late final AnimationController bus = AnimationController(vsync: this, duration: const Duration(milliseconds: 1700));
  late final AnimationController path = AnimationController(vsync: this, duration: const Duration(milliseconds: 1850), animationBehavior: AnimationBehavior.preserve)
    ..addListener(_footfall)
    ..addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        widget.done();
      }
    });
  int lastStep = 0;
  final Set<LogicalKeyboardKey> held = {};
  bool following = false;

  void _footfall() {
    // Let the player read the driver's line before the bus pulls out.
    if (path.value > 0 && bus.isDismissed) {
      bus.forward();
    }
    final int step = (path.value * 12).floor();
    if (step != lastStep) {
      lastStep = step;
      widget.cue('step-earth-${step % 2}');
    }
  }

  void _follow() {
    following = true;
    if (MediaQuery.disableAnimationsOf(context)) {
      widget.done();
    } else {
      path.forward();
    }
  }

  KeyEventResult _key(FocusNode node, KeyEvent e) {
    final LogicalKeyboardKey k = e.logicalKey;
    if ({LogicalKeyboardKey.arrowRight, LogicalKeyboardKey.arrowUp, LogicalKeyboardKey.keyD, LogicalKeyboardKey.keyW, LogicalKeyboardKey.keyZ}.contains(k)) {
      if (e is KeyDownEvent) {
        held.add(k);
        path.forward();
      } else if (e is KeyUpEvent) {
        held.remove(k);
        if (held.isEmpty && !following) {
          setState(path.stop);
        }
      }
      return KeyEventResult.handled;
    }
    if (node.hasPrimaryFocus && e is KeyDownEvent && {LogicalKeyboardKey.enter, LogicalKeyboardKey.space, LogicalKeyboardKey.keyE}.contains(k)) {
      _follow();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  void dispose() {
    bus.dispose();
    path.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool still = MediaQuery.disableAnimationsOf(context);
    return Focus(
      autofocus: true,
      onKeyEvent: _key,
      onFocusChange: (focus) {
        if (!focus && !following) {
          held.clear();
          path.stop();
        }
      },
      child: Stack(
        fit: StackFit.expand,
        children: [
          Semantics(
            button: true,
            label: strings.prologue.join,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: _follow,
              child: LayoutBuilder(
                builder: (context, box) {
                  final bool portrait = box.maxHeight > box.maxWidth;
                  final double scale = math.max(box.maxWidth / 556, box.maxHeight / (portrait ? 395 : 320));
                  return ClipRect(
                    child: AnimatedBuilder(
                      animation: Listenable.merge([path, bus]),
                      child: const _CampWorld(0, vacant: true),
                      builder: (context, camp) {
                        final double t = path.value;
                        final double x = 335 + 67 * t;
                        final double y = 338 - 15 * t;
                        final double cameraX = (portrait ? 394 + 7 * t : 368 + 33 * t).clamp(box.maxWidth / scale / 2, 600 - box.maxWidth / scale / 2);
                        final double cameraY = (283 - 28 * t).clamp(box.maxHeight / scale / 2, 400 - box.maxHeight / scale / 2);
                        final int pose = still || !path.isAnimating ? 0 : 6 + (t * 16).floor() % 2;
                        return Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Positioned(
                              left: box.maxWidth / 2 - cameraX * scale,
                              top: box.maxHeight / 2 - cameraY * scale,
                              width: 600 * scale,
                              height: 400 * scale,
                              child: FittedBox(
                                child: SizedBox(
                                  width: 600,
                                  height: 400,
                                  child: Stack(
                                    fit: StackFit.expand,
                                    children: [
                                      camp!,
                                      CustomPaint(painter: _Road(still ? 0 : bus.value)),
                                      Positioned(left: x - 24, top: y - 49, width: 48, height: 56, child: _Actor.topDown('stand-dawn', t > .80 ? 2 : 1, pose)),
                                      Positioned(
                                        left: x - (t > .80 ? 5 : 12),
                                        top: y - 24 + (pose == 7 ? 1 : 0),
                                        width: 10,
                                        height: 13,
                                        child: const CustomPaint(painter: _Pack()),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            if (t < .38 && (still || bus.value < .41))
                              Positioned.fill(
                                child: IgnorePointer(
                                  child: _SceneClock(
                                    lastTick: 84,
                                    builder: (tick) {
                                      // Overhear a joke if you linger on the road. The
                                      // driver and the invitation to walk stay available.
                                      final int? seat = switch (tick) {
                                        >= 32 && < 59 => 3,
                                        >= 59 && < 84 => 1,
                                        _ => null,
                                      };
                                      final Offset source = seat == null ? Offset(342 - 506 * (still ? 0 : bus.value * bus.value), 292) : _seats[seat] - const Offset(0, 40);
                                      return _Bubble(
                                        name: seat == null ? strings.prologue.driver : _campers[seat],
                                        text: seat == null ? strings.prologue.bus : strings.vigil.warm[seat == 3 ? 0 : 1],
                                        anchor: Offset(
                                          box.maxWidth / 2 + (source.dx - cameraX) * scale,
                                          math.min(box.maxHeight - 86, box.maxHeight / 2 + (source.dy - cameraY) * scale),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                          ],
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                children: [
                  Row(
                    children: [
                      _Frame(child: _Tool(strings.common.titleScreen, Icons.arrow_back, widget.home)),
                      const Spacer(),
                      Flexible(
                        flex: 4,
                        child: Align(alignment: Alignment.centerRight, child: _Button(strings.prologue.skip, Icons.fast_forward_outlined, widget.done)),
                      ),
                    ],
                  ),
                  const Spacer(),
                  IgnorePointer(child: _Notice(_hasKeyboard(context) ? strings.prologue.walk : strings.prologue.touch)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Pack extends CustomPainter {
  const _Pack();
  @override
  void paint(Canvas canvas, Size size) {
    final Paint ink = Paint()..isAntiAlias = false;
    canvas.drawRect(Offset.zero & size, ink..color = _ink);
    canvas.drawRect(const Rect.fromLTWH(1, 1, 8, 11), ink..color = const Color(0xff874328));
    canvas.drawRect(const Rect.fromLTWH(1, 1, 8, 4), ink..color = const Color(0xffc4753e));
    canvas.drawRect(const Rect.fromLTWH(4, 4, 2, 3), ink..color = _lampLight);
  }

  @override
  bool shouldRepaint(_Pack oldDelegate) => false;
}

/// Headlights skim the verge before the bus exits past the pines.
class _Road extends CustomPainter {
  const _Road(this.time);
  final double time;
  @override
  void paint(Canvas canvas, Size size) {
    final Paint ink = Paint()..isAntiAlias = false;
    void box(num x, num y, num w, num h, int color) => canvas.drawRect(Rect.fromLTWH(x.roundToDouble(), y.roundToDouble(), w.toDouble(), h.toDouble()), ink..color = Color(color));
    box(0, 363, 600, 37, 0xff121929);
    box(0, 364, 600, 2, 0xff3d3b44);
    for (int x = 0; x < 600; x += 32) {
      box(x, 390, 16, 1, 0xff5d5960);
      box(x + 3, 362 - x % 3, 6, 2, 0xff222d39);
    }
    if (time >= 1) {
      return;
    }
    canvas.translate((328 - 506 * time * time).roundToDouble(), 5);
    for (int i = 1; i <= 28; i++) {
      box(-3 * i, 375 - i * .5, 3, 7 + i, ((90 - i * 3) << 24) | 0xffe6a4);
    }
    box(0, 344, 127, 42, 0xff090d1c);
    box(2, 341, 122, 41, 0xff7c5351);
    box(3, 342, 120, 4, 0xffa9745b);
    box(2, 348, 122, 20, 0xff353347);
    for (int x = 4; x < 118; x += 15) {
      box(x, 350, 13, 15, 0xffe59b51);
      box(x + 1, 352, 11, 13, 0xff955049);
      box(x + 1, 359, 9, 6, 0xff402f3a);
    }
    box(2, 370, 121, 3, 0xffd28653);
    box(19, 349, 14, 34, 0xff201c2b);
    box(0, 375, 5, 4, 0xffffefb9);
    box(122, 373, 4, 6, 0xffff412e);
    for (final x in [13, 104]) {
      box(x - 6, 380, 12, 12, 0xff0a0c15);
      box(x - 4, 378, 8, 16, 0xff0a0c15);
      box(x - 3, 383, 6, 6, 0xff514251);
    }
    for (int j = 0; j < 20; j++) {
      box(125 + (time * 70 + j * 7) % 52, 388 - (time * 26 + j * 4) % 12, 2 + j % 5, 2, 0x59645556);
    }
  }

  @override
  bool shouldRepaint(_Road oldDelegate) => oldDelegate.time != time;
}
