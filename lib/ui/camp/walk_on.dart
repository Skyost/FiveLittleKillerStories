part of '../game_app.dart';

typedef _DawnLines = ({List<_Beat> microphone, List<_Beat> middle, List<_Beat> road});

/// A short, reversible walk in the shot itself. Crossing the stage never
/// commits a choice. Only the action at the far end can change the session.
class _WalkOn extends StatefulWidget {
  const _WalkOn({super.key, required this.cue, required this.chapter, required this.caption, required this.confirm, this.choice, this.skip});
  final ValueChanged<String> cue;
  final int chapter;
  final String caption;
  final ValueChanged<bool> confirm;
  final _DawnLines? choice;
  final VoidCallback? skip;
  @override
  State<_WalkOn> createState() => _WalkOnState();
}

class _WalkOnState extends State<_WalkOn> with SingleTickerProviderStateMixin {
  bool get dawn => widget.choice != null;
  bool get negative => !dawn && widget.chapter == 0;
  late final AnimationController travel = AnimationController(
    vsync: this,
    value: dawn ? .5 : 0,
    duration: Duration(
      milliseconds: dawn
          ? 3200
          : negative
          ? _Negative.frames * 125
          : 6200,
    ),
  )..addListener(_step);
  final ScrollController words = ScrollController();
  int direction = 1;
  int? held;
  bool heard = false;
  int lastFoot = 0;
  bool get still => MediaQuery.disableAnimationsOf(context);
  bool get atEnd => travel.value == 1 || dawn && travel.value == 0;
  bool get atPhoto => negative && travel.value == _Negative.contact;
  bool get moving => travel.isAnimating;
  bool previewStarted = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Let the player see the impossible gesture before offering to enter.
    // The automatic part stops here, including when replaying this take.
    if (negative && !previewStarted) {
      previewStarted = true;
      if (still) {
        travel.value = _Negative.contact;
      } else {
        travel.animateTo(_Negative.contact);
      }
    }
  }

  void _step() {
    final double t = travel.value;
    final int foot = negative ? (_Negative.strides(t) * 6).floor() : (t * (dawn ? 11 : 8)).floor();
    if (!dawn && t >= (negative ? _Negative.brakes / _Negative.frames : .22) && !heard) {
      heard = true;
      if (!negative || !still) {
        widget.cue(const ['brakes', 'clap', 'wind', 'coin', 'static'][widget.chapter]);
      }
    } else if (lastFoot != foot && !still && (dawn || t < .69)) {
      widget.cue('step-${dawn ? 'wood' : const ['stone', 'wood', 'earth', 'earth', 'metal'][widget.chapter]}-${foot % 2}');
    }
    lastFoot = foot;
    setState(() {});
  }

  void _go(double destination, {int? key}) {
    held = key;
    final double to = negative && travel.value < _Negative.contact && destination == 1 ? _Negative.contact : destination;
    if (to == travel.value) {
      _stop();
      return;
    }
    direction = to > travel.value ? 1 : 3;
    if (still) {
      travel.value = to;
    } else {
      travel.animateTo(to);
    }
  }

  void _stop() {
    held = null;
    travel.stop();
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    words.dispose();
    travel.dispose();
    super.dispose();
  }

  KeyEventResult _key(FocusNode node, KeyEvent event) {
    final LogicalKeyboardKey key = event.logicalKey;
    final int? sign = _SideExplorationState._horizontal[key];
    if (sign != null) {
      if (event is KeyDownEvent) {
        _go(sign > 0 ? 1 : 0, key: sign);
      }
      if (event is KeyUpEvent && held == sign) {
        _stop();
      }
      return KeyEventResult.handled;
    }
    if ((atEnd || atPhoto) && (key == LogicalKeyboardKey.keyE || node.hasPrimaryFocus && (key == LogicalKeyboardKey.enter || key == LogicalKeyboardKey.space))) {
      if (event is KeyDownEvent) {
        if (atPhoto) {
          _go(1);
        } else {
          widget.confirm(travel.value == 1);
        }
      }
      return KeyEventResult.handled;
    }
    return _scrollProse(words, event);
  }

  @override
  Widget build(BuildContext context) {
    final double t = travel.value;
    final bool right = t == 1;
    final String leftLabel = dawn ? strings.endings.answer : strings.staging.retreat;
    final String rightLabel = dawn ? strings.endings.followHeadlights : strings.staging.advance;
    final String action = dawn
        ? (right ? rightLabel : leftLabel)
        : negative
        ? strings.staging.joinRose
        : strings.staging.cross;
    final Size screen = MediaQuery.sizeOf(context);
    final bool short = screen.height < 490;
    final List<_Beat> lines;
    if (widget.choice case final _DawnLines choice) {
      lines = t < .4
          ? choice.microphone
          : t > .6
          ? choice.road
          : choice.middle;
    } else if (t < (negative ? _Negative.recognition / _Negative.frames : .82)) {
      lines = const [];
    } else {
      lines = negative ? [(_campers[0], strings.staging.rose)] : [('', widget.caption)];
    }
    return Focus(
      autofocus: true,
      onKeyEvent: _key,
      onFocusChange: (focused) {
        if (!focused && held != null) {
          _stop();
        }
      },
      child: Column(
        children: [
          Expanded(
            child: LayoutBuilder(
              builder: (context, bounds) => GestureDetector(
                behavior: HitTestBehavior.opaque,
                excludeFromSemantics: true,
                onTapUp: (event) {
                  if (moving) {
                    _stop();
                    return;
                  }
                  _go(atPhoto || event.localPosition.dx >= bounds.maxWidth / 2 ? 1 : 0);
                },
                onHorizontalDragStart: (_) => _stop(),
                onHorizontalDragUpdate: (event) {
                  direction = event.delta.dx > 0 ? 1 : 3;
                  travel.value = (travel.value + event.delta.dx / bounds.maxWidth).clamp(0, 1);
                },
                child: dawn ? _LastStop(t, direction, moving) : _Tableau(chapter: widget.chapter, shot: _Shot.crossing, time: t, walking: moving, facing: direction),
              ),
            ),
          ),
          if (lines.isNotEmpty || !dawn)
            SizedBox(
              height: dawn
                  ? math.min(220, screen.height * .30)
                  : short
                  ? 46
                  : 64,
              child: Center(
                child: Scrollbar(
                  controller: words,
                  thumbVisibility: true,
                  child: SingleChildScrollView(
                    key: ValueKey(lines.firstOrNull),
                    controller: words,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 810),
                      child: _Subtitles(lines),
                    ),
                  ),
                ),
              ),
            ),
          if (dawn)
            Text(
              strings.staging.walk,
              style: _label(color: _quiet),
              textAlign: TextAlign.center,
            ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _Tool(leftLabel, Icons.arrow_back, () => _go(0)),
                Flexible(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 360),
                    child: atEnd
                        ? _Button(action, dawn ? (right ? Icons.wb_twilight : Icons.mic_none) : Icons.directions_walk, () => widget.confirm(right), primary: true)
                        : moving
                        ? _Tool(strings.staging.stop, Icons.pause, _stop)
                        : dawn
                        ? const SizedBox(
                            width: 88,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Icon(Icons.mic_none, color: _ember),
                                Icon(Icons.wb_twilight, color: _ember),
                              ],
                            ),
                          )
                        : _Button(atPhoto ? strings.staging.enterPhoto : strings.staging.advance, Icons.directions_walk, () => _go(1), primary: true),
                  ),
                ),
                _Tool(rightLabel, Icons.arrow_forward, () => _go(1)),
                if (widget.skip != null) _Tool(strings.common.proceed, Icons.skip_next, widget.skip!),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DawnChoice extends StatelessWidget {
  const _DawnChoice(this.s, this.home, this.cue);
  final Session s;
  final VoidCallback home;
  final ValueChanged<String> cue;
  @override
  Widget build(BuildContext context) {
    final _DawnLines choice = (
      microphone: [(_campers[4], strings.endings.radioCall), ('', strings.endings.warning)],
      middle: [(strings.endings.echoVoice, s.story.transition.text)],
      road: s.understood ? [('', strings.endings.understood), (strings.staging.hero, strings.endings.answerAdrian), ('', strings.endings.silence)] : [('', strings.endings.headlights)],
    );
    final String words = _transcript([...choice.middle, ...choice.microphone, ...choice.road]);
    return ColoredBox(
      color: _ink,
      child: SafeArea(
        child: Column(
          children: [
            Row(
              children: [
                _Tool(strings.common.titleScreen, Icons.arrow_back, home),
                Expanded(
                  child: Text(strings.camp.voiceOnLine, style: _display(22), textAlign: TextAlign.center),
                ),
                _Tool(strings.staging.recall, Icons.menu_book_outlined, () => _note(context, strings.camp.voiceOnLine, words)),
              ],
            ),
            Expanded(
              child: _WalkOn(
                chapter: s.chapter,
                choice: choice,
                cue: cue,
                caption: s.story.transition.text,
                confirm: (road) => s.answer(followRoad: road),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LastStop extends StatelessWidget {
  const _LastStop(this.t, this.facing, this.moving);
  final double t;
  final int facing;
  final bool moving;
  @override
  Widget build(BuildContext context) => ClipRect(
    child: LayoutBuilder(
      builder: (context, box) {
        final double height = math.min(box.maxHeight, box.maxWidth * (1.02 - .31 * (1 - (t - .5).abs() * 2)));
        final double width = math.min(box.maxWidth, height * 3.1);
        return Center(
          child: SizedBox(
            width: width,
            height: height,
            child: FittedBox(
              fit: BoxFit.cover,
              clipBehavior: Clip.hardEdge,
              alignment: Alignment((t - .5) * 1.8, .41),
              child: SizedBox(
                width: 216,
                height: 144,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    const Positioned(left: -168, top: 0, width: 384, height: 144, child: _Art('assets/exploration/rooms/dawn-rescue.png', fit: BoxFit.fill)),
                    _SceneClock(builder: (tick) => CustomPaint(painter: _Headlights(tick, t))),
                    Positioned(
                      key: const ValueKey('dawn-walker'),
                      left: 42 + 118 * t,
                      top: 67,
                      width: 32,
                      height: 48,
                      child: _Actor.side(
                        'dawn',
                        facing,
                        moving
                            ? 6 + (t * 20).floor() % 4
                            : t == 0 || t == 1
                            ? 4
                            : 0,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    ),
  );
}

class _Headlights extends CustomPainter {
  const _Headlights(this.tick, this.position);
  final int tick;
  final double position;
  @override
  void paint(Canvas canvas, Size size) {
    final Paint ink = Paint()..isAntiAlias = false;
    void box(double x, double y, double w, double h, Color c) => canvas.drawRect(Rect.fromLTWH(x, y, w, h), ink..color = c);
    box(188, 65, 24, 47, _night);
    box(190, 92, 20, 20, _blueInk);
    for (final x in [191.0, 203.0]) {
      final double sweep = 7 * math.sin(tick / 11);
      canvas.drawPath(
        Path()
          ..moveTo(x, 87)
          ..lineTo(0, 45 + sweep)
          ..lineTo(0, 136)
          ..lineTo(x + 4, 91)
          ..close(),
        ink..color = _lampLight.withValues(alpha: .11 + .08 * position),
      );
      box(x, 87, 6, 4, _paper);
    }
    box(39, 81, 2, 31, _night);
    box(33, 110, 14, 2, _night);
    box(36, 70, 8, 13, _night);
    box(37, 71, 6, 8, _rim);
    for (int i = 0; i < 4; i++) {
      box(37, 72 + i * 2, 5, 1, _ink);
    }
    box(39, 80, 2, 2, _blood);
    for (int i = 0; i < 3; i++) {
      final double h = 2 + math.sin(tick * .85 + i) * 2;
      box(28.0 + i * 2, 76 - h, 1, 1 + h * 2, _ember.withValues(alpha: 1 - position * .8));
    }
  }

  @override
  bool shouldRepaint(_Headlights oldDelegate) => true;
}
