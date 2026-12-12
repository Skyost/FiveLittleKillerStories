part of '../game_app.dart';

/// The writing on the mirror is always legible. The player can try each
/// movement at their own speed and see how it looks from the other side.
class _Rehearsal extends StatefulWidget {
  const _Rehearsal(this.cue);
  final ValueChanged<String> cue;
  @override
  State<_Rehearsal> createState() => _RehearsalState();
}

class _RehearsalState extends State<_Rehearsal> {
  int beat = -1;
  @override
  Widget build(BuildContext context) {
    final List<String> marks = [strings.encounter.stageRight, strings.encounter.bow, strings.encounter.stageLeft, strings.encounter.stageLeft];
    final double step = const [0.0, 1.0, 0.0, -1.0, -2.0][beat + 1];
    final Duration time = MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 390);
    return Column(
      children: [
        SizedBox(
          height: 126,
          child: Center(
            child: FittedBox(
              child: SizedBox(
                width: 224,
                height: 77,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    const _Art('assets/exploration/rooms/stage-rehearsal.png', alignment: Alignment(.57, .2)),
                    for (int i = 0; i < 2; i++) ...[
                      Positioned(
                        left: 2 + 111.0 * i,
                        top: 1,
                        width: 109,
                        height: 74,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: i == 0 ? _ink.withValues(alpha: .56) : _blueInk.withValues(alpha: .55),
                            border: Border.all(width: 2, color: i == 0 ? _line : _rim),
                          ),
                        ),
                      ),
                      AnimatedPositioned(
                        duration: time,
                        curve: Curves.easeOut,
                        top: beat == 1 ? 19 : 12,
                        left: 36 + i * 111 + (i == 0 ? -step : step) * 13,
                        width: 40,
                        height: 60,
                        child: Opacity(
                          opacity: i == 0 ? 1 : .72,
                          child: _Actor.side(
                            'stage',
                            beat == 1
                                ? 0
                                : i == 0
                                ? 2
                                : 0,
                            beat == 1
                                ? 4
                                : beat < 0
                                ? 0
                                : 6 + beat % 4,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
        Wrap(
          alignment: WrapAlignment.center,
          children: [
            for (final (i, word) in marks.indexed)
              TextButton(
                onPressed: () => _step(i),
                child: Text(
                  word,
                  style: _display(18, color: i == beat ? _ember : _paper),
                ),
              ),
          ],
        ),
        Text(strings.staging.mirrorNote, style: _prose(16), textAlign: TextAlign.center),
        TextButton.icon(
          onPressed: () => _step((beat + 1) % 4),
          icon: Icon(beat == 3 ? Icons.replay : Icons.directions_walk),
          label: Text(beat == 3 ? strings.staging.again : strings.staging.nextStep),
        ),
      ],
    );
  }

  void _step(int i) {
    setState(() => beat = i);
    widget.cue('step-wood-${i % 2}');
  }
}

/// Sliding the marks together makes the height difference visible.
class _Notches extends StatefulWidget {
  const _Notches(this.cue);
  final ValueChanged<String> cue;
  @override
  State<_Notches> createState() => _NotchesState();
}

class _NotchesState extends State<_Notches> {
  bool close = false;
  @override
  Widget build(BuildContext context) => Column(
    children: [
      SizedBox(
        height: 162,
        child: Center(
          child: FittedBox(
            child: SizedBox(
              width: 300,
              height: 162,
              child: Stack(
                children: [
                  for (int i = 0; i < 2; i++)
                    AnimatedPositioned(
                      duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 520),
                      curve: Curves.easeInOut,
                      left: (i == 0 ? 0.0 : 170.0) + (close ? (i == 0 ? 20 : -20) : 0),
                      top: 0,
                      width: 130,
                      height: 162,
                      child: CustomPaint(
                        painter: _Doorpost(i == 1),
                        child: Align(
                          alignment: Alignment(0, i == 0 ? -.75 : -.37),
                          child: Transform.rotate(
                            angle: i == 1 ? -.09 : -.02,
                            child: Text(_campers[i == 0 ? 2 : 4], style: _prose(20).copyWith(fontStyle: FontStyle.italic)),
                          ),
                        ),
                      ),
                    ),
                  if (close) const Positioned(left: 138, top: 41, width: 24, height: 28, child: Icon(Icons.pan_tool, size: 24, color: _lampLight)),
                ],
              ),
            ),
          ),
        ),
      ),
      TextButton.icon(
        onPressed: () {
          setState(() => close = !close);
          widget.cue('step-wood-0');
        },
        icon: Icon(close ? Icons.unfold_more : Icons.compare_arrows),
        label: Text(close ? strings.staging.separate : strings.staging.compare),
      ),
    ],
  );
}

class _Doorpost extends CustomPainter {
  const _Doorpost(this.shorter);
  final bool shorter;
  @override
  void paint(Canvas canvas, Size size) {
    final Paint ink = Paint()..isAntiAlias = false;
    canvas.drawRect(Offset.zero & size, ink..color = const Color(0xff563b2b));
    for (int i = 0; i < 30; i++) {
      canvas.drawRect(Rect.fromLTWH((i * 73 % 130).toDouble(), (i * 53 % 117).toDouble(), i.isEven ? 2 : 4, 45), ink..color = i.isEven ? const Color(0xff634832) : const Color(0xff483124));
    }
    for (int i = 0; i < 5; i++) {
      final double y = 38 + i * 22 + (shorter ? 30.0 : 0);
      final double width = i == 0 ? 101 : 32 + i * 5.0;
      canvas.drawRect(Rect.fromLTWH(shorter ? 0 : 130 - width, y, width, 4), ink..color = _ink);
      canvas.drawRect(Rect.fromLTWH(shorter ? 0 : 130 - width, y, width, 2), ink..color = i == 0 ? _lampLight : _rim);
    }
  }

  @override
  bool shouldRepaint(_Doorpost oldDelegate) => oldDelegate.shorter != shorter;
}

/// A sepia print of Émile before make-up.
class _Souvenir extends StatefulWidget {
  const _Souvenir(this.cue);
  final ValueChanged<String> cue;
  @override
  State<_Souvenir> createState() => _SouvenirState();
}

class _SouvenirState extends State<_Souvenir> {
  bool back = false;
  void _turn() {
    setState(() => back = !back);
    widget.cue('passage');
  }

  @override
  Widget build(BuildContext context) => Column(
    children: [
      GestureDetector(
        onTap: _turn,
        excludeFromSemantics: true,
        child: TweenAnimationBuilder<double>(
          tween: Tween(end: back ? 1 : 0),
          duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 350),
          builder: (context, t, _) => Transform.scale(
            scaleX: math.cos(t * math.pi).abs(),
            child: Container(
              width: 169,
              height: 178,
              color: _parchment,
              padding: const EdgeInsets.fromLTRB(7, 7, 7, 16),
              child: t < .5
                  ? const CustomPaint(painter: _Emile())
                  : Center(
                      child: Transform.rotate(
                        angle: -.1,
                        child: Text(
                          strings.staging.inscription,
                          style: _prose(20, color: _blueInk).copyWith(fontStyle: FontStyle.italic),
                        ),
                      ),
                    ),
            ),
          ),
        ),
      ),
      TextButton.icon(onPressed: _turn, icon: const Icon(Icons.flip_camera_android), label: Text(strings.staging.turn)),
    ],
  );
}

class _Emile extends CustomPainter {
  const _Emile();
  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 40, size.height / 40);
    final Paint ink = Paint()..isAntiAlias = false;
    void box(double x, double y, double w, double h, Color c) => canvas.drawRect(Rect.fromLTWH(x, y, w, h), ink..color = c);
    const Color shadow = Color(0xff443233);
    const Color hair = Color(0xff6d503e);
    const Color skin = Color(0xffddaa77);
    const Color shade = Color(0xffb37d55);
    box(0, 0, 40, 40, hair);
    for (int i = 0; i < 10; i++) {
      box(i * 4.0, 0, 2, 40, const Color(0xff795946));
    }
    box(7, 34, 26, 6, shadow);
    box(3, 37, 34, 3, shadow);
    box(12, 33, 16, 5, _parchment);
    box(17, 35, 6, 5, hair);
    box(13, 9, 14, 25, shade);
    box(10, 12, 20, 19, shade);
    box(9, 17, 22, 6, skin);
    box(12, 9, 16, 19, skin);
    box(14, 26, 12, 6, skin);
    box(16, 6, 8, 2, shadow);
    for (final double x in [9.0, 25.0]) {
      box(x, 7, 6, 10, shadow);
      box(x - 1, 9, 8, 5, shadow);
      box(x + 1, 6, 4, 7, hair);
      box(x + 2, 4, 3, 3, shadow);
      box(x, 21, 5, 8, shade);
    }
    box(13, 14, 3, 2, shadow);
    box(16, 15, 2, 2, shadow);
    box(24, 14, 3, 2, shadow);
    box(22, 15, 2, 2, shadow);
    for (final x in [13.0, 22.0]) {
      box(x, 18, 5, 2, _parchment);
      box(x + 2, 18, 2, 2, shadow);
    }
    box(18, 21, 4, 3, shade);
    box(17, 26, 6, 1, shadow);
    box(16, 27, 2, 1, shadow);
    box(22, 27, 2, 1, shadow);
    box(7, 0, 1, 16, _parchment.withValues(alpha: .25));
  }

  @override
  bool shouldRepaint(_Emile oldDelegate) => false;
}

/// Four voices, one empty interval, then a different voice breaks in.
class _Reel extends StatefulWidget {
  const _Reel(this.cue);
  final ValueChanged<String> cue;
  @override
  State<_Reel> createState() => _ReelState();
}

class _ReelState extends State<_Reel> {
  int play = 0;
  @override
  Widget build(BuildContext context) => Column(
    children: [
      _SceneClock(
        key: ValueKey(play),
        lastTick: 48,
        onTick: (tick) {
          if (play > 0 && tick == 1) {
            widget.cue('receiver');
          }
        },
        builder: (tick) {
          final int at = play == 0
              ? 0
              : MediaQuery.disableAnimationsOf(context)
              ? 48
              : tick.clamp(0, 48);
          return Column(
            children: [
              SizedBox(
                height: 105,
                child: FittedBox(
                  child: Container(
                    color: _line,
                    padding: const EdgeInsets.all(5),
                    child: Row(
                      children: [
                        for (int i = 0; i < 2; i++) ...[
                          if (i == 1) Text('B', style: _display(24)),
                          Transform.rotate(
                            angle: at * .42,
                            child: const SizedBox.square(dimension: 92, child: CustomPaint(painter: _Spool())),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                [
                  for (int i = 0; i < 4; i++)
                    if (at > i * 7) _campers[i],
                ].join('  ·  '),
                style: _display(18),
                textAlign: TextAlign.center,
              ),
              Semantics(
                liveRegion: true,
                child: Text(
                  at >= 45
                      ? strings.staging.invite
                      : at > 28
                      ? '…'
                      : '',
                  style: _prose(18),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          );
        },
      ),
      TextButton.icon(onPressed: () => setState(() => play++), icon: Icon(play > 0 ? Icons.replay : Icons.play_arrow), label: Text(strings.staging.playTape)),
    ],
  );
}

class _Spool extends CustomPainter {
  const _Spool();
  @override
  void paint(Canvas canvas, Size size) {
    final Paint ink = Paint()..isAntiAlias = false;
    const Offset centre = Offset(46, 46);
    for (final (r, c) in const [(45.0, _ink), (42.0, _rim), (38.0, _night), (31.0, _quiet), (10.0, _rim), (5.0, _ink)]) {
      canvas.drawCircle(centre, r, ink..color = c);
    }
    for (int i = 0; i < 3; i++) {
      canvas.drawCircle(centre + Offset.fromDirection(i * 2 * math.pi / 3, 20), 9, ink..color = _ink);
    }
  }

  @override
  bool shouldRepaint(_Spool oldDelegate) => false;
}

class _Letter extends StatefulWidget {
  const _Letter(this.cue);
  final ValueChanged<String> cue;
  @override
  State<_Letter> createState() => _LetterState();
}

class _LetterState extends State<_Letter> {
  bool open = false;
  Widget get _message => open
      ? Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
          child: Text(
            strings.staging.unfinished,
            style: _prose(18, color: _blueInk).copyWith(fontStyle: FontStyle.italic),
          ),
        )
      : const SizedBox.shrink();

  @override
  Widget build(BuildContext context) => Column(
    children: [
      _Paper(
        Column(
          children: [
            Text(
              strings.staging.address,
              style: _display(19, color: _blueInk),
              textAlign: TextAlign.center,
            ),
            if (MediaQuery.disableAnimationsOf(context)) _message else AnimatedSize(duration: const Duration(milliseconds: 380), alignment: Alignment.topCenter, child: _message),
            const Divider(color: _rim),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (final double w in [9.0, 33.0, 9.0]) Container(margin: const EdgeInsets.symmetric(horizontal: 6), width: w, height: 7, color: _wine),
              ],
            ),
          ],
        ),
      ),
      TextButton.icon(
        onPressed: () {
          setState(() => open = !open);
          widget.cue('passage');
        },
        icon: Icon(open ? Icons.expand_less : Icons.expand_more),
        label: Text(open ? strings.staging.fold : strings.staging.unfold),
      ),
    ],
  );
}
