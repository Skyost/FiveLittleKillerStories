part of '../game_app.dart';

List<String> get _campers => strings.camp.names;
List<List<String>> get _asides => strings.camp.asides;

class _CampVisit extends StatefulWidget {
  const _CampVisit({super.key, required this.cue, required this.s, required this.home, required this.library});
  final ValueChanged<String> cue;
  final Session s;
  final VoidCallback home;
  final VoidCallback library;
  @override
  State<_CampVisit> createState() => _CampVisitState();
}

class _CampVisitState extends State<_CampVisit> with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  bool telling = false;
  late int selected = widget.s.chapter;

  /// The question just asked, whose answer replaces the friend's aside.
  CampTalk? answered;
  late final AnimationController gait = AnimationController(vsync: this, duration: const Duration(milliseconds: 115))
    ..addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        scheduleMicrotask(() {
          if (mounted) {
            _step();
          }
        });
      }
    });
  int from = _campGround.spawn;
  int cell = _campGround.spawn;
  int facing = 2;
  int stride = 0;
  bool onFoot = false;
  bool roaming = false;
  int? destinationPerson;
  final List<int> held = [];
  List<int> route = [];
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) {
      held.clear();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    gait.dispose();
    super.dispose();
  }

  void _step() {
    if (gait.isAnimating || telling) {
      return;
    }
    if (ModalRoute.of(context)?.isCurrent != true) {
      held.clear();
      route = [];
      return;
    }
    final int next = held.isNotEmpty
        ? _campGround.step(cell, held.last)
        : route.isNotEmpty
        ? route.removeAt(0)
        : cell;
    if (next == cell) {
      if (destinationPerson != null) {
        setState(() {
          selected = destinationPerson!;
          answered = null;
          destinationPerson = null;
          roaming = false;
          facing = _look(_campPosition(cell), _seats[selected]);
        });
      } else if (held.isNotEmpty && facing != held.last) {
        setState(() => facing = held.last);
      }
      return;
    }
    setState(() {
      onFoot = true;
      from = cell;
      cell = next;
      facing = _campGround.direction(from, cell);
      stride++;
    });
    widget.cue('step-earth-${stride % 2}');
    gait.forward(from: 0);
  }

  void _go(int tile, {int? person}) {
    if (!_campGround.open(tile)) {
      return;
    }
    held.clear();
    route = _campGround.path(cell, tile);
    setState(() {
      roaming = person == null;
      destinationPerson = person;
    });
    _step();
  }

  void _talk(int i) {
    if (i == _playerSeat && !onFoot) {
      setState(() {
        selected = i;
        answered = null;
        roaming = false;
      });
      return;
    }
    _go(_meeting(i), person: i);
  }

  int get nearest {
    int index = 0;
    for (int i = 1; i < _playerSeat; i++) {
      if ((_seats[i] - _campPosition(cell)).distance < (_seats[index] - _campPosition(cell)).distance) {
        index = i;
      }
    }
    return index;
  }

  void _listen() {
    held.clear();
    route = [];
    destinationPerson = null;
    setState(() => telling = true);
  }

  static final Map<LogicalKeyboardKey, int> _directions = {
    LogicalKeyboardKey.arrowDown: 0,
    LogicalKeyboardKey.keyS: 0,
    LogicalKeyboardKey.arrowRight: 1,
    LogicalKeyboardKey.keyD: 1,
    LogicalKeyboardKey.arrowUp: 2,
    LogicalKeyboardKey.keyZ: 2,
    LogicalKeyboardKey.keyW: 2,
    LogicalKeyboardKey.arrowLeft: 3,
    LogicalKeyboardKey.keyA: 3,
    LogicalKeyboardKey.keyQ: 3,
  };

  KeyEventResult _key(FocusNode node, KeyEvent event) {
    final int? direction = _directions[event.logicalKey];
    if (direction != null) {
      if (event is KeyUpEvent) {
        held.remove(direction);
      }
      if (event is KeyDownEvent && !held.contains(direction)) {
        held.add(direction);
        route = [];
        destinationPerson = null;
        setState(() => roaming = true);
        _step();
      }
      return KeyEventResult.handled;
    }
    // E, like in the tales, but also Enter and Space, which press the
    // storyteller's button for a player who does not know the camp keys.
    final Set<LogicalKeyboardKey> talk = {LogicalKeyboardKey.keyE, LogicalKeyboardKey.enter, LogicalKeyboardKey.numpadEnter, LogicalKeyboardKey.space};
    if (talk.contains(event.logicalKey) && event is KeyDownEvent) {
      if (!node.hasPrimaryFocus && event.logicalKey != LogicalKeyboardKey.keyE) {
        // Enter and Space activate the tabbed control, even across the fire.
        return KeyEventResult.ignored;
      }
      if (destinationPerson != null) {
        return KeyEventResult.handled;
      }
      if (roaming) {
        _talk(nearest);
      } else if (selected != widget.s.chapter) {
        _talk(widget.s.chapter);
      } else {
        _listen();
      }
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final Session s = widget.s;
    if (telling) {
      return _Interlude(cue: widget.cue, s: s, home: widget.home, library: widget.library);
    }

    return Focus(
      autofocus: true,
      onKeyEvent: _key,
      onFocusChange: (focus) {
        if (!focus) {
          held.clear();
        }
      },
      child: Builder(
        builder: (context) {
          final Widget world = _CampWorld(
            s.chapter,
            cue: widget.cue,
            speaker: roaming || destinationPerson != null ? null : selected,
            reply: answered?.key,
            onPerson: _talk,
            onGround: _go,
            walk: gait,
            from: from,
            to: cell,
            direction: facing,
            onFoot: onFoot,
            stride: stride,
            pending: {
              for (int i = 0; i < _playerSeat; i++)
                if (s.talks(i).any((talk) => !s.asked.contains(talk.key))) i,
            },
          );
          final Widget top = Row(
            children: [
              _Frame(child: _Tool(strings.common.titleScreen, Icons.arrow_back, widget.home)),
              if (s.heardCount > 0) _Frame(child: _Tool(strings.common.stories, Icons.auto_stories_outlined, widget.library)),
              const SizedBox(width: 8),
              // The badge gives way on a narrow phone rather than pushing the buttons off screen.
              Expanded(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: _Frame(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.local_fire_department, size: 17, color: _ember),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              strings.camp.storyProgress(time: s.story.time, chapter: _romans[s.chapter]),
                              style: _label(color: _paper, size: 15),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
          if (destinationPerson != null || roaming) {
            return Stack(
              fit: StackFit.expand,
              children: [
                world,
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      children: [
                        top,
                        const Spacer(),
                        if (destinationPerson == null) _ActionButton(strings.camp.speak(who: _campers[nearest]), Icons.chat_bubble_outline, () => _talk(nearest)),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }
          final bool teller = selected == s.chapter;
          return _Stage(
            art: world,
            top: top,
            wide: 430,
            // Questions after a tale can make the panel taller than a short window.
            panel: _NarrationPanel(
              key: ValueKey((selected, answered?.key)),
              buttons: [
                if (teller)
                  _Button(strings.camp.listen(who: s.story.who), Icons.local_fire_department_outlined, _listen, primary: true)
                else
                  _Button(strings.camp.join(who: s.story.who), Icons.directions_walk, () => _talk(s.chapter)),
              ],
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              (teller
                                      ? strings.camp.speaking
                                      : selected == _playerSeat
                                      ? strings.camp.yourSeat
                                      : strings.camp.byTheFire)
                                  .toUpperCase(),
                              style: _label(color: teller ? _ember : _quiet),
                            ),
                            const SizedBox(height: 3),
                            Text(_campers[selected], style: _display(30)),
                          ],
                        ),
                      ),
                      _Tool(strings.camp.previous, Icons.chevron_left, () {
                        _talk((selected + _seats.length - 1) % _seats.length);
                      }),
                      _Tool(strings.camp.next, Icons.chevron_right, () {
                        _talk((selected + 1) % _seats.length);
                      }),
                    ],
                  ),
                  const _Ornament(),
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: Text(answered?.reply ?? _asides[s.chapter][selected], style: _prose(17)),
                  ),
                  if (answered?.note.isNotEmpty ?? false) ...[
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.edit_note, size: 18, color: _ember),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(strings.camp.noted, style: _label(color: _ember, size: 14)),
                        ),
                      ],
                    ),
                  ],
                  for (final CampTalk talk in s.talks(selected))
                    if (talk != answered)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton.icon(
                          key: ValueKey('ask-${talk.key}'),
                          style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6), alignment: Alignment.centerLeft),
                          onPressed: () {
                            s.ask(talk);
                            setState(() => answered = talk);
                          },
                          icon: Icon(s.asked.contains(talk.key) ? Icons.check : Icons.chat_bubble_outline, size: 17),
                          label: Text(talk.ask, style: _prose(16, color: s.asked.contains(talk.key) ? _quiet : _paper)),
                        ),
                      ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
