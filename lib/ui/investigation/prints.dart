part of '../game_app.dart';

/// Both halves may turn up first. Trying the portrait against the torn edge
/// works in the notebook too, even after the two pieces have been assembled.
class _ClassPrint extends StatefulWidget {
  const _ClassPrint({required this.complete, required this.canFit, required this.faceOnly, required this.cue, required this.assemble});
  final VoidCallback? assemble;
  final bool complete;
  final bool canFit;
  final bool faceOnly;
  final ValueChanged<String> cue;
  @override
  State<_ClassPrint> createState() => _ClassPrintState();
}

class _ClassPrintState extends State<_ClassPrint> {
  bool back = false;
  late bool together = widget.complete;
  void _turn() {
    widget.cue('passage');
    setState(() => back = !back);
  }

  @override
  Widget build(BuildContext context) {
    final Duration time = MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 420);
    return Column(
      children: [
        GestureDetector(
          onTap: widget.faceOnly ? null : _turn,
          excludeFromSemantics: true,
          child: SizedBox(
            height: 155,
            child: Center(
              child: FittedBox(
                child: TweenAnimationBuilder<double>(
                  tween: Tween(end: back ? 1 : 0),
                  duration: time,
                  builder: (context, t, _) => Transform.scale(
                    scaleX: math.cos(t * math.pi).abs(),
                    child: SizedBox(
                      width: 360,
                      height: 150,
                      child: t > .5
                          ? _Paper(
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  for (int i = 0; i < 4; i++)
                                    Transform.rotate(
                                      angle: -.08 + i * .018,
                                      child: Text(
                                        _campers[i],
                                        style: _prose(19, color: _blueInk).copyWith(fontStyle: FontStyle.italic, height: 1.26),
                                      ),
                                    ),
                                  const SizedBox(height: 18, width: 88, child: CustomPaint(painter: _Eraser())),
                                ],
                              ),
                            )
                          : TweenAnimationBuilder<double>(
                              tween: Tween(end: together ? 1 : 0),
                              duration: time,
                              builder: (context, u, _) => CustomPaint(key: const ValueKey('class-front'), painter: _SchoolPortrait(widget.faceOnly, widget.canFit, u)),
                            ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        if (!widget.faceOnly)
          Wrap(
            alignment: WrapAlignment.center,
            children: [
              TextButton.icon(onPressed: _turn, icon: const Icon(Icons.flip_camera_android_outlined), label: Text(strings.staging.turn)),
              if (widget.canFit && !back && (widget.assemble == null || !together))
                TextButton.icon(
                  onPressed: () {
                    setState(() => together = !together);
                    if (together) {
                      widget.assemble?.call();
                    }
                    widget.cue(together ? 'finding' : 'passage');
                  },
                  icon: Icon(together ? Icons.open_in_full : Icons.filter_center_focus),
                  label: Text(together ? strings.staging.lift : strings.staging.fit),
                ),
            ],
          ),
      ],
    );
  }
}

class _Eraser extends CustomPainter {
  const _Eraser();
  @override
  void paint(Canvas canvas, Size size) {
    for (int i = 0; i < 20; i++) {
      canvas.drawLine(
        Offset(10 + i * 3, 13 + i % 4),
        Offset(20 + i * 3, 2 + i % 5),
        Paint()
          ..color = _blueInk.withValues(alpha: .24)
          ..strokeWidth = 2,
      );
    }
    canvas.drawOval(const Rect.fromLTWH(32, 6, 21, 6), Paint()..color = _night);
  }

  @override
  bool shouldRepaint(_Eraser oldDelegate) => false;
}

/// A sepia contact print. The little sailor's collar is split across the tear.
class _SchoolPortrait extends CustomPainter {
  const _SchoolPortrait(this.faceOnly, this.found, this.fit);
  final bool faceOnly;
  final bool found;
  final double fit;
  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 120, size.height / 50);
    const Color shadow = Color(0xff402f30);
    const Color grey = Color(0xff806254);
    const Color skin = Color(0xffd5a77d);
    final Paint ink = Paint()..isAntiAlias = false;
    void box(int x, int y, int w, int h, Color c) => canvas.drawRect(Rect.fromLTWH(x.toDouble(), y.toDouble(), w.toDouble(), h.toDouble()), ink..color = c);
    void head(int i) {
      final Color hair = [grey, shadow, _parchment, shadow, grey][i];
      box(-6, -8, 12, 11, shadow);
      box(-5, -10, 10, 3, hair);
      box(-7, -6, 14, 4, skin);
      box(-5, -8, 10, 10, skin);
      box(-4, 1, 8, 2, skin);
      box(-6, -9, 12, 2, hair);
      box(-5 + i, -7, 4, 2, hair);
      if (i == 2 || i == 3) {
        box(0, -11, 4, 3, hair);
      }
      for (final x in [-3, 2]) {
        box(x, -4, 1, 2, shadow);
      }
      box(-1, 0, 3, 1, grey);
      if (i != 4) {
        box(-2, -1, 1, 1, grey);
        box(2, -1, 1, 1, grey);
      }
      if (i == 1 || i == 3) {
        box(-6, -8, 2, 6, hair);
        box(4, -8, 2, i == 1 ? 3 : 6, hair);
      }
      if (i == 4) {
        box(-5, 3, 10, 2, _parchment);
        box(-2, 4, 5, 2, shadow);
      }
    }

    if (!faceOnly) {
      canvas.save();
      canvas.clipRect(const Rect.fromLTWH(0, 0, 120, 50));
      box(0, 0, 120, 50, _parchment);
      box(3, 3, 114, 42, grey);
      for (int i = 0; i < 112; i += 5) {
        box(i + 3, 4, 2, 40, shadow.withValues(alpha: .18));
      }
      for (int i = 0; i < 5; i++) {
        canvas.save();
        canvas.translate(17.0 + i * 21, const [21, 18, 19, 21, 24][i].toDouble());
        box(-9, 6, 19, 22, i.isEven ? shadow : _blueInk);
        box(-5, 3, 11, 4, _parchment);
        box(-2, 5, 5, 3, grey);
        for (int j = 9; j < 20; j += 5) {
          box(0, j, 1, 1, skin);
        }
        if (i < 4) {
          head(i);
        } else {
          box(-8, -11, 17, 15, _night);
          box(-6, -12, 13, 18, _night);
          box(-4, 6, 9, 1, _night);
        }
        canvas.restore();
      }
      box(0, 45, 120, 5, _parchment);
      canvas.restore();
    }
    if (faceOnly || found) {
      canvas.save();
      if (faceOnly) {
        canvas.translate(60, 30);
        canvas.scale(2.4);
      } else {
        canvas.translate(101 + 11 * (1 - fit), 24 + 13 * (1 - fit));
        canvas.rotate(.35 * (1 - fit));
      }
      box(-8, -11, 17, 15, grey);
      box(-6, -12, 13, 18, grey);
      head(4);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_SchoolPortrait oldDelegate) => oldDelegate.fit != fit || oldDelegate.found != found || oldDelegate.faceOnly != faceOnly;
}

class _ContactSheet extends StatefulWidget {
  const _ContactSheet(this.cue);
  final ValueChanged<String> cue;
  @override
  State<_ContactSheet> createState() => _ContactSheetState();
}

class _ContactSheetState extends State<_ContactSheet> {
  int frame = 0;
  @override
  Widget build(BuildContext context) => Column(
    children: [
      SizedBox(
        width: 320,
        height: 136,
        child: _NegativeFrame(frame),
      ),
      Wrap(
        alignment: WrapAlignment.center,
        children: [
          for (int i = 0; i < 3; i++)
            TextButton(
              onPressed: () {
                setState(() => frame = i);
                widget.cue(i == 2 ? 'finding' : 'passage');
              },
              child: Text(strings.staging.times[i], style: _display(20, color: frame == i ? _ember : _quiet)),
            ),
        ],
      ),
      TextButton.icon(
        onPressed: () => _reconstruct(context, widget.cue),
        icon: const Icon(Icons.movie_filter_outlined),
        label: Text(strings.vigil.closeUp),
      ),
    ],
  );
}

class _WaxDisc extends StatefulWidget {
  const _WaxDisc(this.cue);
  final ValueChanged<String> cue;
  @override
  State<_WaxDisc> createState() => _WaxDiscState();
}

class _WaxDiscState extends State<_WaxDisc> {
  int turns = 0;
  @override
  Widget build(BuildContext context) => Column(
    children: [
      SizedBox(
        height: 124,
        width: 124,
        child: Stack(
          fit: StackFit.expand,
          children: [
            AnimatedRotation(turns: turns * .5, duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 750), child: _Art(itemIcon('waxDisc'))),
            if (turns.isOdd) const Center(child: Icon(Icons.open_in_full, color: _ember, size: 45)),
          ],
        ),
      ),
      TextButton.icon(
        onPressed: () {
          setState(() => turns++);
          widget.cue('static');
        },
        icon: const Icon(Icons.album),
        label: Text(strings.staging.wind),
      ),
      if (turns.isOdd) Text(strings.staging.grooves, style: _prose(18), textAlign: TextAlign.center),
    ],
  );
}

/// One negative can be viewed in the book or held up to Blanc.
class _NegativeFrame extends StatelessWidget {
  const _NegativeFrame(this.frame);
  final int frame;
  @override
  Widget build(BuildContext context) => ClipRect(
    child: FittedBox(
      fit: BoxFit.cover,
      child: SizedBox(
        width: 160,
        height: 68,
        child: Stack(
          fit: StackFit.expand,
          children: [
            const _Art('assets/exploration/rooms/noir-alley-without-ticket.png'),
            if (frame != 1) Positioned(left: 34, top: 15, width: 32, height: 48, child: _Actor.side('rose', 1, frame == 0 ? 0 : 4)),
            if (frame == 2) ...[
              const Positioned(left: 93, top: 15, width: 32, height: 48, child: _Actor.side('blanc', 3, 4)),
              const ColoredBox(color: Color(0x55ffe9cb)),
              Positioned(left: 104, top: 37, width: 6, height: 6, child: _Art(itemIcon('blancBadge'))),
            ],
            if (frame == 1)
              Positioned(
                left: 64,
                top: 39,
                width: 12,
                height: 30,
                child: Transform.rotate(
                  angle: math.pi / 2,
                  child: const CustomPaint(painter: _FoldedUmbrella()),
                ),
              ),
            const ColoredBox(color: Color(0x33b63b31)),
          ],
        ),
      ),
    ),
  );
}

/// The same silhouette on the negative and in the alley reconstruction.
class _FoldedUmbrella extends CustomPainter {
  const _FoldedUmbrella();
  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 12, size.height / 30);
    final Paint ink = Paint()..isAntiAlias = false;
    void box(double x, double y, double w, double h, Color color) => canvas.drawRect(Rect.fromLTWH(x, y, w, h), ink..color = color);
    box(1, 1, 2, 5, _emberDeep);
    box(2, 0, 4, 2, _lampLight);
    box(5, 1, 2, 29, _emberDeep);
    box(5, 1, 1, 6, _lampLight);
    for (int i = 0; i < 5; i++) {
      box(1.0 + i, 7.0 + i * 4, 10.0 - i * 2, 4, _emberDeep);
      box(2.0 + i, 7.0 + i * 4, 8.0 - i * 1.5, 1, _ember);
      box(5, 7.0 + i * 4, 2, 4, _lampLight);
    }
    box(2, 10, 8, 2, _wine);
    box(1, 10, 4, 1, _blood);
  }

  @override
  bool shouldRepaint(_FoldedUmbrella old) => false;
}
