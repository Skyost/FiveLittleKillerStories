part of '../game_app.dart';

class _Pursuit extends StatelessWidget {
  const _Pursuit({super.key, required this.cue, required this.s, required this.home, required this.stage});
  final ValueChanged<String> cue;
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
      child: _Briefing(
        // A duel resumed from a checkpoint or retried after a fall goes straight on.
        active: c.turn == 0 && c.feedback.isEmpty && !c.caught,
        title: c.title,
        story: s.story,
        rules: c.rules,
        child: LayoutBuilder(
          builder: (context, box) {
            final double reserve = (box.maxHeight * .27).clamp(150, 215);
            final StageRoom finale = _finale;
            final bool forest = c.duel == Duel.forest;
            final double side = math.max(150, math.min(box.maxWidth - 28, box.maxHeight - reserve - 74));
            final Rect arena = !forest ? Offset.zero & box.biggest : Rect.fromLTWH((box.maxWidth - side) / 2, 66 + math.max(0, (box.maxHeight - reserve - 74 - side) / 2), side, side);
            return Stack(
              fit: StackFit.expand,
              children: [
                if (forest) _ForestBoard(c: c, arena: arena, backdrop: finale.image(s.seen)) else _SideArena(s: s, c: c, arena: arena, controls: reserve, room: finale, act: _act),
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
                            _Frame(child: _Tool(strings.encounter.rulesButton, Icons.help_outline, () => _note(context, c.title, c.rules, tag: strings.encounter.rulesTitle))),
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
                                    Semantics(liveRegion: true, child: Text(c.feedback.isEmpty ? instruction : c.feedback, style: _prose(16))),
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
      ),
    );
  }
}

/// Lays the rules of a duel over its arena until the player starts. The
/// short reminder in the panel takes over once they have read them.
class _Briefing extends StatefulWidget {
  const _Briefing({required this.active, required this.title, required this.story, required this.rules, required this.child});

  /// Whether the duel is at its very start, before any gesture.
  final bool active;
  final String title;
  final Story story;
  final String rules;
  final Widget child;
  @override
  State<_Briefing> createState() => _BriefingState();
}

class _BriefingState extends State<_Briefing> {
  late bool open = widget.active;

  /// Taken from the duel, which already holds the focus when the card appears.
  final FocusNode _card = FocusNode(debugLabel: 'duel rules');
  final ScrollController _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    if (open) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _card.requestFocus());
    }
  }

  @override
  void dispose() {
    _card.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _start() {
    // Hands the keys back to the duel, which held them before the card.
    Focus.maybeOf(context)?.requestFocus();
    setState(() => open = false);
  }

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      widget.child,
      if (open)
        // Swallows the duel shortcuts while the rules are up: Enter or Space starts.
        Focus(
          focusNode: _card,
          onKeyEvent: (_, event) {
            final LogicalKeyboardKey key = event.logicalKey;
            if (event is KeyDownEvent && (key == LogicalKeyboardKey.enter || key == LogicalKeyboardKey.space)) {
              _start();
            } else {
              _scrollProse(_scroll, event);
            }
            return KeyEventResult.handled;
          },
          child: ColoredBox(
            color: const Color(0xb3070d12),
            child: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  controller: _scroll,
                  padding: const EdgeInsets.all(16),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).height < 500 ? 700 : 520),
                    child: _Frame(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(18, 14, 18, 16),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(widget.title, style: _display(30)),
                            const SizedBox(height: 8),
                            Text(widget.story.transition.text, style: _prose(17)),
                            if (widget.story.challenger case final Resident speaker) ...[
                              const SizedBox(height: 6),
                              Text(
                                strings.explore.quotation(speech: speaker.greeting),
                                style: _prose(17, color: _ember),
                              ),
                            ],
                            const _Ornament(),
                            Text(strings.encounter.rulesTitle.toUpperCase(), style: _label(color: _blood)),
                            const SizedBox(height: 4),
                            Text(widget.rules, style: _prose(17)),
                            const SizedBox(height: 16),
                            _Button(strings.encounter.start, Icons.play_arrow_rounded, _start, primary: true),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
    ],
  );
}
