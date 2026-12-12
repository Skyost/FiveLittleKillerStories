part of '../game_app.dart';

class _Pursuit extends StatelessWidget {
  const _Pursuit({super.key, required this.arriving, required this.cue, required this.s, required this.home, required this.stage});
  final ValueChanged<String> cue;
  final bool arriving;
  final Session s;
  final VoidCallback home;

  /// The tale seen from the side, whose last room becomes the stage of the duel.
  final Stage stage;

  /// The room where the tale ends, seen from the side.
  StageRoom get _finale => stage.rooms[s.story.finale];

  Confrontation get c => s.encounter;
  void _act(int i) {
    s.playEncounter(i);
    cue(
      c.won
          ? 'finding'
          : c.duel == Duel.forest
          ? 'step-earth-${c.turn % 2}'
          : 'passage',
    );
  }

  /// One icon per control of [Confrontation.controls].
  List<IconData> get _icons => switch (c.duel) {
    Duel.noir => const [Icons.directions_walk, Icons.pan_tool_outlined],
    Duel.stage => const [Icons.west, Icons.accessibility_new, Icons.east],
    Duel.forest => const [Icons.north, Icons.east, Icons.south, Icons.west, Icons.notifications_active_outlined],
    Duel.circus => const [Icons.west, Icons.south, Icons.east],
    Duel.radio => const [Icons.trending_down, Icons.trending_flat, Icons.trending_up],
  };

  /// Arrow keys and the space bar, in addition to the number keys.
  int? _shortcut(LogicalKeyboardKey key) {
    final int digit = _digitKeys.indexOf(key);
    if (digit >= 0) {
      return digit;
    }
    final Map<LogicalKeyboardKey, int> arrows = switch (c.duel) {
      Duel.noir => {LogicalKeyboardKey.arrowUp: 0, LogicalKeyboardKey.space: 1, LogicalKeyboardKey.arrowDown: 1},
      Duel.forest => {LogicalKeyboardKey.arrowUp: 0, LogicalKeyboardKey.arrowRight: 1, LogicalKeyboardKey.arrowDown: 2, LogicalKeyboardKey.arrowLeft: 3, LogicalKeyboardKey.space: 4},
      Duel.stage || Duel.circus || Duel.radio => {LogicalKeyboardKey.arrowLeft: 0, LogicalKeyboardKey.arrowDown: 1, LogicalKeyboardKey.space: 1, LogicalKeyboardKey.arrowRight: 2},
    };
    return arrows[key];
  }

  KeyEventResult _key(FocusNode _, KeyEvent event) {
    if (event is! KeyDownEvent) {
      return KeyEventResult.ignored;
    }
    final int? action = _shortcut(event.logicalKey);
    if (action == null || c.won || c.caught || action >= c.controls.length) {
      if ((c.won || c.caught) && (event.logicalKey == LogicalKeyboardKey.enter || event.logicalKey == LogicalKeyboardKey.space)) {
        c.won ? s.endEncounter() : s.retryEncounter();
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }
    _act(action);
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final bool keyboard = _hasKeyboard(context);
    final String cue = switch (c.duel) {
      Duel.noir => [strings.encounter.cocking, strings.encounter.watching, strings.encounter.aiming, strings.encounter.rearming, strings.encounter.doubleFlash][c.turn % 5],
      Duel.stage => strings.encounter.reflection(
        phrase: Confrontation.phrases[math.min(c.score, 3)].map((i) => [strings.encounter.stageLeft, strings.encounter.bow, strings.encounter.stageRight][i]).join('   ›   '),
        step: c.phraseStep + 1,
      ),
      Duel.forest =>
        c.echo > 0
            ? strings.encounter.echo(steps: c.echo)
            : c.turn.isEven
            ? strings.encounter.listening
            : strings.encounter.approaching,
      Duel.circus => '',
      Duel.radio => strings.encounter.channel(
        channel: c.signal,
        ribbon: [
          for (int i = 0; i < 4; i++) ['↙ −1', '→ 0', '↗ +1'][Confrontation.drift[(c.turn + i) % Confrontation.drift.length] + 1],
        ].join('    '),
      ),
    };
    final bool danger = c.duel == Duel.noir && c.flash && !c.won && !c.caught;

    final String instruction = switch (c.duel) {
      Duel.noir => strings.encounter.noirHint,
      Duel.stage => strings.encounter.stageHint,
      Duel.forest => strings.encounter.forestHint,
      Duel.circus => strings.encounter.circusHint,
      Duel.radio => strings.encounter.radioHint,
    };
    final List<Widget> buttons = c.won
        ? [_Button(strings.encounter.finish, Icons.arrow_forward, s.endEncounter, primary: true, autofocus: true)]
        : c.caught
        ? [_Button(strings.encounter.retry, Icons.replay, s.retryEncounter, primary: true, autofocus: true)]
        : [
            for (int i = 0; i < c.controls.length; i++)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (keyboard) ...[_Keycap('${i + 1}'), const SizedBox(width: 4)],
                  _Button(c.controls[i], _icons[i], () => _act(i)),
                ],
              ),
          ];
    return Focus(
      autofocus: true,
      onKeyEvent: _key,
      child: LayoutBuilder(
        builder: (context, box) {
          // Leave room for the second row of directions on a narrow board.
          final double reserve = c.duel == Duel.forest && box.maxWidth < 620 ? (box.maxHeight * .39).clamp(150, 316) : (box.maxHeight * .27).clamp(150, 215);
          final StageRoom finale = _finale;
          final bool forest = c.duel == Duel.forest;
          final double side = math.max(150, math.min(box.maxWidth - 28, box.maxHeight - reserve - 74));
          final Rect arena = !forest ? Offset.zero & box.biggest : Rect.fromLTWH((box.maxWidth - side) / 2, 66 + math.max(0, (box.maxHeight - reserve - 74 - side) / 2), side, side);
          // Beside a wide board Jason has room to speak. On a portrait
          // board reserve the whole playfield for the two moving figures.
          final bool jason = forest && c.turn == 0 && c.feedback.isEmpty;
          final bool beside = arena.left >= 240;
          return Stack(
            fit: StackFit.expand,
            children: [
              if (forest) _ForestBoard(c: c, arena: arena, backdrop: finale.image(s.seen)) else _SideArena(s: s, c: c, arriving: arriving, arena: arena, controls: reserve, room: finale, act: _act),
              if (c.turn == 0 && !c.caught && c.feedback.isEmpty) Positioned.fill(child: IgnorePointer(child: _Challenge(s, c.duel, this.cue, reserve, arriving ? finale : null))),
              if (jason && beside)
                Positioned(
                  left: 0,
                  top: 0,
                  bottom: 0,
                  width: arena.left - 4,
                  child: IgnorePointer(child: _DuelSpeech(s, arriving, Offset(arena.left, arena.bottom - 8))),
                ),
              if (c.won && !MediaQuery.disableAnimationsOf(context))
                Positioned.fill(
                  child: IgnorePointer(
                    child: _SceneClock(
                      lastTick: 20,
                      onTick: (tick) {
                        if (tick >= 20 && (ModalRoute.of(context)?.isCurrent ?? true)) {
                          s.endEncounter();
                        }
                      },
                      builder: (tick) => CustomPaint(painter: _StrikeSet(c.duel, tick)),
                    ),
                  ),
                ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          _Frame(child: _Tool(strings.common.titleScreen, Icons.arrow_back, home)),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: _Frame(
                                child: Padding(
                                  padding: const EdgeInsets.fromLTRB(10, 5, 12, 7),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        strings.encounter.chapter(chapter: _romans[c.chapter]),
                                        style: _label(color: _blood, size: 12),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(c.title, style: _display(22), maxLines: 1, overflow: TextOverflow.ellipsis),
                                      const SizedBox(height: 5),
                                      _Beats(done: math.min(c.score, c.goal), total: c.goal, width: math.min(120, 14.0 * c.goal)),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          _Frame(
                            child: _Tool(
                              strings.encounter.rulesButton,
                              Icons.help_outline,
                              () => _note(
                                context,
                                c.title,
                                [
                                  s.story.transition.text,
                                  if (s.story.challenger case final Resident speaker) strings.explore.quotation(speech: speaker.greeting),
                                  c.rules,
                                ].join('\n\n'),
                                tag: strings.encounter.rulesTitle,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: ConstrainedBox(
                          constraints: BoxConstraints(maxWidth: 720, maxHeight: reserve),
                          child: _Frame(
                            fill: c.caught ? const Color(0xf2361a1f) : _panelFill,
                            child: SingleChildScrollView(
                              padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (jason && !beside) ...[
                                    Text.rich(
                                      TextSpan(
                                        children: [
                                          TextSpan(text: '${s.story.who.toUpperCase()}   ', style: _label(size: 13)),
                                          TextSpan(text: strings.staging.challenge[s.story.id], style: _prose(16)),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                  ],
                                  if (cue.isNotEmpty || c.caught || c.won) ...[
                                    Text(
                                      (c.won
                                              ? strings.encounter.clear
                                              : c.caught
                                              ? strings.encounter.caught
                                              : cue)
                                          .toUpperCase(),
                                      style: _label(color: c.caught || danger ? _blood : _ember),
                                    ),
                                    const SizedBox(height: 6),
                                  ],
                                  Semantics(
                                    liveRegion: true,
                                    child: Text(
                                      c.feedback.isEmpty
                                          ? instruction
                                          : c.turn == 0 && !c.caught
                                          ? '${c.feedback} $instruction'
                                          : c.feedback,
                                      style: _prose(16),
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Wrap(spacing: 8, runSpacing: 8, children: buttons),
                                ],
                              ),
                            ),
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

/// The first beat belongs to the player. The antagonist speaks in the room
/// while the controls are already live. Help keeps the full scene and rules.
class _Challenge extends StatelessWidget {
  const _Challenge(this.s, this.duel, this.cue, this.reserve, this.entrance);
  final Session s;
  final StageRoom? entrance;
  final Duel duel;
  final ValueChanged<String> cue;
  final double reserve;
  @override
  Widget build(BuildContext context) {
    final bool still = MediaQuery.disableAnimationsOf(context);
    final bool cut = !still && entrance != null;
    return _SceneClock(
      lastTick: 17,
      onTick: (tick) {
        if (tick == (cut ? 7 : 3)) {
          cue(const ['shutter', 'clap', 'wind', 'coin', 'static'][duel.index]);
        }
      },
      builder: (tick) => Stack(
        fit: StackFit.expand,
        children: [
          if (cut && tick < 11) _DuelEntrance(s, entrance!, tick, reserve),
          if (cut && tick >= 7 && tick < 17) CustomPaint(painter: _Interrupt(duel, tick - 7)),
        ],
      ),
    );
  }
}

class _Interrupt extends CustomPainter {
  const _Interrupt(this.duel, this.tick);
  final Duel duel;
  final int tick;
  @override
  void paint(Canvas canvas, Size size) {
    final double t = tick / 10;
    final Paint ink = Paint();
    if (duel == Duel.noir) {
      canvas.drawRect(Offset.zero & size, ink..color = _paper.withValues(alpha: .5 * math.sin(math.pi * t)));
      for (int i = 0; i < 80; i++) {
        final Offset drop = Offset((i * 97) % size.width, (i * 71 + math.min(2, tick) * 7) % size.height);
        canvas.drawLine(
          drop,
          drop + const Offset(-3, 12),
          ink
            ..color = _moonLight
            ..strokeWidth = 1.5,
        );
      }
    } else if (duel == Duel.radio) {
      for (int i = 0; i < 38; i++) {
        canvas.drawRect(Rect.fromLTWH(0, (i * 127 + tick * 65) % size.height, size.width, 4), ink..color = _moonLight.withValues(alpha: .4 * (1 - t)));
      }
    } else {
      final double edge = size.width * (1 - t) * .5;
      ink.color = duel == Duel.forest ? _evergreen : _wine;
      for (int i = 0; i < 2; i++) {
        canvas.drawRect(Rect.fromLTWH(i == 0 ? 0 : size.width - edge, 0, edge, size.height), ink);
      }
    }
  }

  @override
  bool shouldRepaint(_Interrupt oldDelegate) => oldDelegate.tick != tick;
}
