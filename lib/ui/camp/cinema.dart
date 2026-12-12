part of '../game_app.dart';

enum _Shot { opening, crossing, restore, closing }

/// A short performance can be replayed or left immediately. Its clock
/// never advances the campaign. The final pose stays until the player acts.
class _Film extends StatefulWidget {
  const _Film({super.key, required this.chapter, required this.shot, required this.cue, this.onLine});
  final int chapter;
  final _Shot shot;
  final ValueChanged<int>? onLine;
  final ValueChanged<String> cue;

  @override
  State<_Film> createState() => _FilmState();
}

class _FilmState extends State<_Film> {
  int previous = 0;
  // One mark per spoken line, in eighths of a second. Space before the
  // first line belongs to the image. Billy and Adrian trade the last word.
  static const _openLines = [
    [11, 57],
    [10],
    [10, 65],
    [5, 28],
    [9, 87],
  ];
  static const _closeLines = [
    [27, 68],
    [10, 57, 91, 126],
    [5, 34, 73],
    [8, 64],
    [10, 75],
  ];
  static const _campCut = [61, 51, 67, 60, 68];
  static const _openings = [103, 86, 93, 79, 104];
  static const _closings = [112, 160, 111, 106, 122];
  static const _reveals = [65, 74, 73, 72, 96];
  static const _entrySounds = [(13, 'shutter'), (3, 'clap'), (2, 'bell'), (4, 'spin'), (1, 'embers-radio')];

  @override
  Widget build(BuildContext context) {
    final _Shot shot = widget.shot;
    final int chapter = widget.chapter;
    final List<(int, String)> sounds = switch (shot) {
      _Shot.opening => [_entrySounds[chapter], if (chapter == 0) (27, 'drop'), if (chapter == 1) (11, 'applause'), if (chapter == 1) (27, 'board'), if (chapter == 2) (21, 'wind')],
      _Shot.closing => [if (chapter == 2) (48, 'bell') else if (chapter == 4) (39, 'knocks') else (_campCut[chapter] - 4, 'passage')],
      _Shot.crossing => chapter == 0 ? [(_Negative.brakes, 'brakes')] : [(10, 'passage')],
      _Shot.restore => const [
        [(12, 'brakes'), (44, 'shutter')],
        [(12, 'step-wood-0'), (24, 'step-wood-1'), (48, 'clap')],
        [(10, 'wind'), (63, 'finding')],
        [(14, 'coin'), (48, 'shutter')],
        [(17, 'replay-step'), (35, 'replay-step'), (52, 'replay-step'), (69, 'coin')],
      ][chapter],
    };
    final bool still = MediaQuery.disableAnimationsOf(context);
    final int length = switch (shot) {
      _Shot.opening => _openings[chapter],
      _Shot.closing => _closings[chapter],
      _Shot.restore => _reveals[chapter],
      _Shot.crossing => chapter == 0 ? _Negative.frames : 66,
    };
    final List<int> lines = switch (shot) {
      _Shot.opening => _openLines[chapter],
      _Shot.closing => _closeLines[chapter],
      _Shot.crossing => [if (chapter == 0) _Negative.recognition else 56],
      _Shot.restore => [(length * .74).round()],
    };
    return _SceneClock(
      lastTick: length,
      onTick: (tick) {
        final int line = lines.lastIndexWhere((mark) => tick >= mark);
        if (line >= 0 && previous < lines[line]) {
          widget.onLine?.call(line);
        }
        // Never stack missed sounds on a slow frame.
        for (final (mark, sound) in sounds.reversed) {
          if (previous < mark && mark <= tick) {
            widget.cue(sound);
            break;
          }
        }
        previous = tick;
      },
      builder: (tick) {
        final int end = shot == _Shot.closing ? _campCut[chapter] : length;
        final double t = still ? 1 : (tick / end).clamp(0, 1);
        if (shot == _Shot.closing && chapter == 2 && !still && tick >= 48 && tick < end) {
          return _LakeSurface((tick - 48) / (end - 48), true);
        }
        if (shot == _Shot.closing && t == 1) {
          final int? speaker = switch (chapter) {
            0 => 4,
            1 => tick >= lines[2] && tick < lines[3] ? 4 : 1,
            2 => _playerSeat,
            _ => null,
          };
          return _CampShot(
            child: _CampWorld(chapter, returning: true, cue: widget.cue, hatOff: chapter == 0, gesture: chapter == 0 ? _CampGesture.spool : null, fallen: chapter == 4, speaker: speaker),
          );
        }
        return _Tableau(chapter: chapter, shot: shot, time: t);
      },
    );
  }
}

/// Empty speaker fields are captions for the image. Keep the same attribution
/// on replay, in the transcript and when all lines appear at once.
typedef _Beat = (String, String);

String _transcript(List<_Beat> lines) => [
  for (final (name, words) in lines) [if (name.isNotEmpty) name, words].join('\n'),
].join('\n\n');

class _Subtitles extends StatelessWidget {
  const _Subtitles(this.lines, {this.start = false});
  final List<_Beat> lines;
  final bool start;

  @override
  Widget build(BuildContext context) {
    final bool short = MediaQuery.sizeOf(context).height < 520;
    final TextAlign align = start ? TextAlign.start : TextAlign.center;
    return Semantics(
      liveRegion: true,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: start ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          for (final (index, (name, words)) in lines.indexed) ...[
            if (index > 0) const SizedBox(height: 8),
            if (name.isNotEmpty) Text(name.toUpperCase(), style: _label(size: 13), textAlign: align),
            Text(
              words,
              style: _prose(
                start
                    ? 16.5
                    : short
                    ? 16
                    : 19,
              ).copyWith(height: 1.26),
              textAlign: align,
            ),
          ],
        ],
      ),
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
  int line = -1;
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
    if (!opening && s.returnStep > 0) {
      return _ReturnToFire(s, widget.home, widget.cue);
    }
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
    final List<String> beats = caption.split('\n').where((text) => text.isNotEmpty).toList();
    final List<String> speakers = checked != null
        ? [strings.staging.hero]
        : dawn && !witnessed
        ? ['']
        : opening
        ? strings.staging.openingSpeakers[s.chapter]
        : strings.staging.closingSpeakers[s.chapter];
    final List<_Beat> script = [for (final (i, beat) in beats.indexed) (speakers[i], beat)];
    final String label = opening
        ? strings.camp.enterStory[s.story.id]!
        : s.isLastTale
        ? strings.endings.returnToRadio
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
                      if (replayable) _Tool(strings.staging.recall, Icons.menu_book_outlined, () => _note(context, s.story.title, _transcript(script))),
                      if (replayable)
                        _Tool(
                          strings.explore.replayScene,
                          Icons.replay,
                          () => setState(() {
                            take++;
                            line = -1;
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
                          onLine: (index) {
                            if (subtitles.hasClients) {
                              subtitles.jumpTo(0);
                            }
                            setState(() => line = index);
                          },
                        ),
                      const _Veil(vertical: true, colors: [Color(0x72060b10), Color(0x00060b10), Color(0x00060b10), _ink], stops: [0, .12, .8, 1]),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(12, 2, 12, short ? 4 : 14),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: 980, minHeight: replayable ? math.min(100, box.maxHeight * .24) : 0, maxHeight: box.maxHeight * (wide ? .39 : .49)),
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
                                    if (!replayable) _Subtitles(script) else if (line >= 0) _Subtitles([script[line]]),
                                    if (!opening && (!replayable || line >= beats.length - 1)) ...[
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
                      if (chapter == 0 && action.id == 'restore') _Tool(strings.vigil.closeUp, Icons.movie_filter_outlined, () => _reconstruct(ctx, cue)),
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
                    child: _Film(key: ValueKey(take), chapter: chapter, shot: action.id == 'threshold' ? _Shot.crossing : _Shot.restore, cue: cue, onLine: (_) => rebuild(() => revealed = true)),
                  ),
                  ConstrainedBox(
                    constraints: BoxConstraints(maxHeight: box.maxHeight * .54, maxWidth: 760),
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        children: [
                          if (revealed || MediaQuery.disableAnimationsOf(context))
                            _Subtitles([
                              if (MediaQuery.disableAnimationsOf(context))
                                ('', action.text)
                              else if (action.id == 'threshold' && chapter == 0)
                                (_campers[0], strings.staging.rose)
                              else if (action.id == 'threshold')
                                ('', action.text)
                              else if (chapter == 4) ...[
                                (strings.staging.lighthouse, strings.staging.revelation[chapter]),
                                (_campers[4], strings.staging.heard),
                              ] else
                                (_campers[chapter], strings.staging.revelation[chapter]),
                            ])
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
