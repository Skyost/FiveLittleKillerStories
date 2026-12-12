part of '../game_app.dart';

/// The player carries a small part of each tale back to the fire. The
/// checkpoint advances on a gesture, never on a timer or on a film skip.
class _ReturnToFire extends StatefulWidget {
  const _ReturnToFire(this.s, this.home, this.cue);
  final Session s;
  final VoidCallback home;
  final ValueChanged<String> cue;

  @override
  State<_ReturnToFire> createState() => _ReturnToFireState();
}

class _ReturnToFireState extends State<_ReturnToFire> {
  int index = 0;
  String? answer;
  void select(int value) {
    setState(() {
      index = value;
      answer = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final Session s = widget.s;
    final int chapter = s.chapter;
    final int step = s.returnStep;
    final List<String> script = strings.inquiry.returns[chapter];
    final FireProof? proof = step == 1 ? FireProof.atReturn(chapter) : null;
    final int speaker = answer != null && chapter == 3
        ? 4
        : switch (step) {
            1 => chapter,
            2 => const [0, 4, 5, 5, 5][chapter],
            _ => const [5, 1, 2, 4, 4][chapter],
          };
    void advance() {
      if (step != s.returnStep) {
        return;
      }
      if (step == 1) {
        final int? hint = proof?.objection(index);
        if (hint != null) {
          setState(() {
            answer = switch (proof!) {
              FireProof.portrait => strings.vigil.wrongFace[hint],
              FireProof.staircase => strings.vigil.wrongStair[hint],
              FireProof.negative => strings.vigil.wrongGift[hint],
              FireProof.recording => throw StateError('The recording plays at the lathe'),
            };
          });
          return;
        }
        widget.cue(const ['shutter', 'step-wood-0', 'step-wood-1', 'coin', 'static'][chapter]);
      }
      s.next();
    }

    final String words = answer ?? script[step == 1 ? 0 : step];
    final String action = step == 1
        ? script[1]
        : step == 3 && chapter == 4
        ? strings.camp.callFriends
        : strings.common.proceed;
    final bool recorded = chapter == 4 && step == 2;
    return _CampConversation(
      world: _CampWorld(chapter, returning: true, fallen: chapter == 4, hatOff: chapter == 0, speaker: recorded ? 4 : speaker, reply: words, confronted: step > 1),
      top: Align(
        alignment: Alignment.centerLeft,
        child: _Frame(child: _Tool(strings.common.titleScreen, Icons.arrow_back, widget.home)),
      ),
      words: words,
      name: recorded ? strings.inquiry.tape : null,
      controls: _Frame(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 5, 8, 7),
          child: proof != null
              ? _EvidenceSelector(
                  proof: proof,
                  index: index,
                  select: select,
                  confirm: advance,
                  action: action,
                  label: switch (proof) {
                    FireProof.portrait => '${strings.vigil.seat} ${index + 1} / 5',
                    FireProof.staircase => '${strings.vigil.stair} ${index + 1} / 13',
                    FireProof.negative => s.story.itemName(FireProof.circusEvidence[index]),
                    FireProof.recording => throw StateError('The recording plays at the lathe'),
                  },
                  content: _ReturnProp(chapter: chapter, revealed: false, act: advance, selection: index),
                )
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: AspectRatio(
                        aspectRatio: 2.4,
                        child: _ReturnProp(chapter: chapter, revealed: step > 1, act: advance),
                      ),
                    ),
                    const SizedBox(height: 6),
                    _Button(action, step == 1 ? Icons.touch_app_outlined : Icons.arrow_forward, advance, primary: true, autofocus: true),
                  ],
                ),
        ),
      ),
    );
  }
}

class _ReturnProp extends StatefulWidget {
  const _ReturnProp({required this.chapter, required this.revealed, required this.act, this.selection});
  final int? selection;
  final int chapter;
  final bool revealed;
  final VoidCallback act;
  @override
  State<_ReturnProp> createState() => _ReturnPropState();
}

class _ReturnPropState extends State<_ReturnProp> {
  double drag = 0;
  @override
  Widget build(BuildContext context) {
    final int chapter = widget.chapter;
    void activate() {
      if (!widget.revealed) {
        widget.act();
      }
    }

    return FittedBox(
      child: SizedBox(
        width: 360,
        height: 150,
        child: GestureDetector(
          excludeFromSemantics: true,
          behavior: HitTestBehavior.opaque,
          onTap: chapter == 0 ? null : activate,
          onHorizontalDragUpdate: chapter == 2 && !widget.revealed
              ? (event) {
                  setState(() => drag = (drag + event.delta.dx.abs() / 60).clamp(0, 1));
                  if (drag == 1) {
                    activate();
                  }
                }
              : null,
          child: TweenAnimationBuilder<double>(
            duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : Duration(milliseconds: chapter == 1 ? 1450 : 920),
            curve: Curves.easeInOut,
            tween: Tween(begin: 0, end: widget.revealed ? 1 : 0),
            builder: (context, t, _) {
              final double u = math.max(t, drag);
              if (chapter == 0) {
                return Stack(
                  fit: StackFit.expand,
                  children: [
                    CustomPaint(painter: _SchoolPortrait(false, widget.revealed, _part(u, .65, 1))),
                    if (widget.revealed)
                      Positioned(
                        left: 36 + 63.0 * math.min(4, (u * 6).floor()),
                        top: 110,
                        child: const Icon(Icons.arrow_drop_up, size: 32, color: _ember),
                      ),
                    if (widget.selection case final int selected)
                      Positioned(
                        left: 35 + selected * 63.0,
                        top: 111,
                        child: const Icon(Icons.arrow_drop_up, size: 32, color: _lampLight),
                      ),
                  ],
                );
              }
              if (chapter == 2) {
                return Stack(
                  children: [
                    for (int i = 0; i < 2; i++)
                      Positioned(
                        left: 5 + 215.0 * i + (i == 0 ? 45 : -45) * u,
                        top: 0,
                        width: 130,
                        height: 162,
                        child: CustomPaint(
                          painter: _Doorpost(i == 1),
                          child: Align(
                            alignment: Alignment(0, i == 0 ? -.89 : -.45),
                            child: Text(_campers[i == 0 ? 2 : 4], style: _prose(20)),
                          ),
                        ),
                      ),
                    if (u > .75) const Positioned(left: 167, top: 39, child: Icon(Icons.pan_tool, size: 28, color: _lampLight)),
                  ],
                );
              }
              if (chapter == 3 && !widget.revealed) {
                return Row(
                  children: [
                    for (final (i, id) in FireProof.circusEvidence.indexed)
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(width: 90, height: 90, child: _Art(itemIcon(id), fit: BoxFit.contain)),
                            Icon(Icons.arrow_drop_up, size: 34, color: i == widget.selection ? _lampLight : _ink),
                          ],
                        ),
                      ),
                  ],
                );
              }
              return Stack(
                children: [
                  Positioned.fill(child: CustomPaint(painter: _EchoProp(chapter, t))),
                  if (widget.selection case final int selected)
                    Positioned(
                      left: 20 + selected * 24.0,
                      top: 103 - selected * 7.0,
                      child: const Icon(Icons.arrow_drop_down, size: 32, color: _lampLight),
                    ),
                  if (chapter == 1)
                    Positioned(
                      left: 12 + 24 * math.min(8, (u * 10).floor()).toDouble(),
                      bottom: 3 + 7 * math.min(8, (u * 10).floor()) - 34 * _part(u, .8, 1),
                      width: 48,
                      height: 72,
                      child: Transform.rotate(angle: 1.32 * _part(u, .8, 1), child: _Actor.side('stage', 1, u == 0 ? 0 : 6 + (u * 12).floor() % 4)),
                    ),
                  if (chapter == 3) ...[
                    for (int i = 0; i < 2; i++) Positioned(left: 5 + i * 260.0, top: 16, width: 88, height: 132, child: _Actor.side(i == 0 ? 'circus' : 'radio', i == 0 ? 1 : 3, i == 0 ? 4 : 5)),
                    Positioned(
                      left: 58 + 207 * u,
                      top: 66 - 56 * math.sin(math.pi * u),
                      width: 38,
                      height: 38,
                      child: Transform.scale(scaleX: math.cos(u * math.pi * 4).abs(), child: _Art(itemIcon('holedSou'))),
                    ),
                  ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

/// The ninth step and the transmitter’s spring-loaded button.
class _EchoProp extends CustomPainter {
  const _EchoProp(this.chapter, this.t);
  final int chapter;
  final double t;
  @override
  void paint(Canvas canvas, Size size) {
    final Paint ink = Paint()..isAntiAlias = false;
    void box(num x, num y, num w, num h, Color c) => canvas.drawRect(Rect.fromLTWH(x.toDouble(), y.toDouble(), w.toDouble(), h.toDouble()), ink..color = c);
    if (chapter == 1) {
      for (int i = 0; i < 13; i++) {
        box(24 + i * 24, 140 - i * 7, 24, 7 + i * 7, _panel);
        if (i == 8) {
          box(32 + i * 24, 141 - i * 7, 4, 8, _ink);
          box(36 + i * 24, 148 - i * 7, 4, 6, _ink);
        }
        box(23 + i * 24, 138 - i * 7, 26, 3, i == 8 && t > .7 ? _ember : _rim);
      }
    } else if (chapter == 4) {
      box(61, 14, 238, 124, _rim);
      box(65, 18, 230, 116, _panel);
      box(82, 34, 136, 82, _ink);
      for (int x = 0; x < 40; x++) {
        final double a = 1 + t * (12 + math.cos(x * 1.7) * 10 + 6 * math.sin(4 * x + t * 30));
        box(90 + 3 * x, 75 - a, 2, 2 * a, _moonLight);
      }
      box(239, 33, 38, 10, t < .4 ? _safeLight : _line);
      box(233, 70, 50, 45, _ink);
      box(236, 76 - 14 * t, 44, 31, _emberDeep);
      box(236, 76 - 14 * t, 44, 19, _ember);
    }
  }

  @override
  bool shouldRepaint(_EchoProp oldDelegate) => t != oldDelegate.t || chapter != oldDelegate.chapter;
}
