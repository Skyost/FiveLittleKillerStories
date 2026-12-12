part of '../game_app.dart';

enum _Shot { opening, crossing, restore, closing, road, trapped }

/// A short performance can be replayed or left immediately. Its clock
/// never advances the campaign. The final pose stays until the player acts.
class _Film extends StatefulWidget {
  const _Film({super.key, required this.chapter, required this.shot, required this.cue, this.onCut});
  final int chapter;
  final _Shot shot;
  final VoidCallback? onCut;
  final ValueChanged<String> cue;

  @override
  State<_Film> createState() => _FilmState();
}

class _FilmState extends State<_Film> {
  bool sounded = false;
  bool cut = false;
  static const _openings = [80, 62, 82, 60, 92];
  static const _closings = [84, 98, 76, 80, 92];
  static const _reveals = [57, 66, 71, 60, 86];
  static const _entrySounds = [(23, 'drop'), (3, 'clap'), (2, 'wind'), (22, 'coin'), (1, 'static')];
  @override
  Widget build(BuildContext context) {
    final _Shot shot = widget.shot;
    final int chapter = widget.chapter;
    final (int, String)? sound = switch (shot) {
      _Shot.opening => _entrySounds[chapter],
      _Shot.closing => (39, 'passage'),
      _Shot.crossing => (10, chapter == 0 ? 'brakes' : 'passage'),
      _Shot.restore => (12, const ['brakes', 'clap', 'wind', 'coin', 'static'][chapter]),
      _ => null,
    };
    final bool still = MediaQuery.disableAnimationsOf(context);
    final int length = switch (shot) {
      _Shot.opening => _openings[chapter],
      _Shot.closing => _closings[chapter],
      _Shot.restore => _reveals[chapter],
      _Shot.crossing => 66,
      _Shot.road => 72,
      _Shot.trapped => 60,
    };
    return _SceneClock(
      lastTick: length,
      onTick: (tick) {
        final double at = switch (shot) {
          _Shot.closing => .68,
          _Shot.opening => chapter == 4 ? .65 : .42,
          _Shot.crossing => .85,
          _ => .74,
        };
        if (!cut && tick >= at * length) {
          cut = true;
          widget.onCut?.call();
        }
        // A slow frame can pass the cue's exact tick.
        if (!sounded && sound != null && tick >= sound.$1) {
          sounded = true;
          widget.cue(sound.$2);
        }
      },
      builder: (tick) {
        final double t = still ? 1 : (tick / length).clamp(0, 1);
        if (shot == _Shot.closing && t >= .68) {
          return _CampShot(
            child: _CampWorld(chapter, returning: true, cue: widget.cue, hatOff: chapter == 0, fallen: chapter == 4, speaker: chapter == 4 ? null : chapter),
          );
        }
        return _Tableau(chapter: chapter, shot: shot, time: t);
      },
    );
  }
}

/// One line of action over the full set, with dialogue below the actors.
/// Even the smallest landscape window reserves space for the exit.
class _StoryScene extends StatefulWidget {
  const _StoryScene({super.key, required this.s, required this.home, required this.library, required this.cue});
  final Session s;
  final VoidCallback home;
  final VoidCallback library;
  final ValueChanged<String> cue;
  @override
  State<_StoryScene> createState() => _StorySceneState();
}

class _StorySceneState extends State<_StoryScene> {
  int take = 0;
  bool second = false;
  int? checked;
  bool witnessed = false;
  final ScrollController subtitles = ScrollController();
  Session get s => widget.s;
  bool get opening => s.phase == Phase.opening;
  bool get dawn => s.isDawn;

  @override
  void dispose() {
    subtitles.dispose();
    super.dispose();
  }

  void _check(int friend) {
    setState(() {
      checked = friend;
      witnessed = true;
    });
    if (subtitles.hasClients) {
      subtitles.jumpTo(0);
    }
    widget.cue('step-earth-0');
  }

  @override
  Widget build(BuildContext context) {
    void lookUp() => setState(() => checked = null);
    final bool short = MediaQuery.sizeOf(context).height < 520;
    final bool replayable = !dawn && !MediaQuery.disableAnimationsOf(context);
    final bool kept = s.memories.contains(s.story.id);
    final String caption = checked != null
        ? strings.camp.goodbyes[checked!]
        : dawn && !witnessed
        ? strings.explore.checkFriend
        : opening
        ? s.story.opening
        : s.story.ending;
    final List<String> beats = caption.split('\n\n');
    final String dialogue = !replayable || beats.length == 1
        ? caption
        : second
        ? beats.skip(1).join('\n')
        : beats.first;
    final String label = opening
        ? strings.camp.enterStory[s.story.id]!
        : s.isLastTale
        ? strings.camp.callFriends
        : strings.camp.rejoinGroup;
    return ColoredBox(
      color: _ink,
      child: SafeArea(
        child: LayoutBuilder(
          builder: (context, box) {
            final bool wide = box.maxWidth > 680;
            final Widget advance = _Button(label, opening ? Icons.arrow_forward : Icons.local_fire_department_outlined, opening ? s.begin : s.next, primary: true, autofocus: true);
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Row(
                    children: [
                      _Tool(strings.common.titleScreen, Icons.arrow_back, widget.home),
                      Expanded(
                        child: Text(
                          opening ? '${_romans[s.chapter]}  ·  ${s.story.title}' : strings.camp.returnToFire,
                          style: _display(short ? 19 : 23),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      if (!opening && s.chapter == 0) _Tool(strings.common.stories, Icons.auto_stories_outlined, widget.library),
                      if (replayable) _Tool(strings.staging.recall, Icons.menu_book_outlined, () => _note(context, s.story.title, caption)),
                      if (replayable)
                        _Tool(
                          strings.explore.replayScene,
                          Icons.replay,
                          () => setState(() {
                            take++;
                            second = false;
                          }),
                        )
                      else
                        const SizedBox(width: 48),
                    ],
                  ),
                ),
                Expanded(
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      if (dawn)
                        _CampShot(
                          child: _CampWorld(s.chapter, fallen: true, checking: checked, onCheck: _check),
                        )
                      else
                        _Film(
                          key: ValueKey(take),
                          chapter: s.chapter,
                          shot: opening ? _Shot.opening : _Shot.closing,
                          cue: widget.cue,
                          onCut: () {
                            if (subtitles.hasClients) {
                              subtitles.jumpTo(0);
                            }
                            setState(() => second = true);
                          },
                        ),
                      const _Veil(vertical: true, colors: [Color(0x72060b10), Color(0x00060b10), Color(0x00060b10), _ink], stops: [0, .12, .8, 1]),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(12, 2, 12, short ? 4 : 14),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: 980, maxHeight: box.maxHeight * (wide ? .39 : .49)),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: Focus(
                            skipTraversal: true,
                            onKeyEvent: (node, event) => _scrollProse(subtitles, event),
                            child: Scrollbar(
                              controller: subtitles,
                              thumbVisibility: true,
                              child: SingleChildScrollView(
                                controller: subtitles,
                                padding: const EdgeInsets.symmetric(horizontal: 10),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Semantics(
                                      liveRegion: true,
                                      child: Text(dialogue.replaceAll('\n\n', '\n'), style: _prose(short ? 16 : 19).copyWith(height: 1.26), textAlign: TextAlign.center),
                                    ),
                                    if (!opening && (!replayable || second)) ...[
                                      const SizedBox(height: 6),
                                      Text(
                                        [
                                          if (kept) strings.camp.keptMemento(memento: s.story.memento) else strings.camp.missedMemento,
                                          if (s.story.clues.isNotEmpty) strings.camp.cluesFound(found: s.cluesFound(s.story), total: s.story.clues.length),
                                        ].join('   ·   '),
                                        style: _label(color: _quiet, size: 13),
                                        textAlign: TextAlign.center,
                                      ),
                                      if (s.chapter == 0 && s.cluesFound(s.story) > 0) Text(strings.explore.returnHint, style: _prose(15, color: _ember)),
                                    ],
                                    if (dawn && checked == null) ...[
                                      Wrap(
                                        alignment: WrapAlignment.center,
                                        children: [
                                          for (int i = 0; i < 4; i++) TextButton(autofocus: i == 0 && !witnessed, onPressed: () => _check(i), child: Text(_campers[i])),
                                        ],
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: short ? 3 : 12),
                        if (checked != null) _Button(strings.common.proceed, Icons.arrow_forward, lookUp, primary: true, autofocus: true) else if (!dawn || witnessed) advance,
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

bool _hasScene(Session s, String id) => !s.isDawn && (id == 'threshold' || id == 'restore');

/// The discovery has already been saved. Skipping a crossing leaves the
/// ordinary door usable, and travelling uses the same gate as the map.
Future<void> _showDiscovery(BuildContext context, int chapter, Discovery action, ValueChanged<String> cue, (String, VoidCallback)? passage) async {
  int take = 0;
  bool revealed = false;
  final bool walk = action.id == 'threshold' && passage != null;
  final bool? travel = await showDialog<bool>(
    context: context,
    builder: (ctx) => Dialog.fullscreen(
      backgroundColor: _ink,
      child: SafeArea(
        child: StatefulBuilder(
          builder: (context, rebuild) => LayoutBuilder(
            builder: (context, box) => Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(action.name, style: _display(23), textAlign: TextAlign.center),
                      ),
                      _Tool(strings.staging.recall, Icons.menu_book_outlined, () => _note(ctx, action.name, action.text)),
                      if (!MediaQuery.disableAnimationsOf(context))
                        _Tool(
                          strings.explore.replayScene,
                          Icons.replay,
                          () => rebuild(() {
                            take++;
                            revealed = false;
                          }),
                        ),
                      _Tool(strings.common.close, Icons.close, () => Navigator.pop(ctx)),
                    ],
                  ),
                ),
                if (walk)
                  Expanded(
                    child: _WalkOn(key: ValueKey(take), cue: cue, chapter: chapter, caption: action.text, confirm: (_) => Navigator.pop(ctx, true), skip: () => Navigator.pop(ctx, false)),
                  )
                else ...[
                  Expanded(
                    child: _Film(key: ValueKey(take), chapter: chapter, shot: action.id == 'threshold' ? _Shot.crossing : _Shot.restore, cue: cue, onCut: () => rebuild(() => revealed = true)),
                  ),
                  ConstrainedBox(
                    constraints: BoxConstraints(maxHeight: box.maxHeight * .54, maxWidth: 760),
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        children: [
                          if (revealed || MediaQuery.disableAnimationsOf(context))
                            Semantics(
                              liveRegion: true,
                              child: Text(action.text, style: _prose(box.maxHeight < 460 ? 16 : 19), textAlign: TextAlign.center),
                            )
                          else
                            const SizedBox(height: 32),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 10,
                            runSpacing: 6,
                            alignment: WrapAlignment.center,
                            children: [
                              _Button(strings.common.proceed, Icons.arrow_forward, () => Navigator.pop(ctx, false), primary: true, autofocus: true),
                              if (passage != null) _Button(passage.$1, Icons.directions_walk, () => Navigator.pop(ctx, true)),
                            ],
                          ),
                        ],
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
  );
  if (travel == true && context.mounted) {
    passage?.$2();
  }
}

/// Leave enough space above and below the ashes to reach all four friends.
class _CampShot extends StatelessWidget {
  const _CampShot({required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) => Center(
      child: SizedBox(width: math.min(box.maxWidth, box.maxHeight * 2.65), height: box.maxHeight, child: child),
    ),
  );
}
