part of '../game_app.dart';

class _TitlePage extends StatelessWidget {
  const _TitlePage({required this.s, required this.started, required this.enter, required this.restart, required this.library, required this.settings});
  final Session s;
  final bool started;
  final VoidCallback enter;
  final VoidCallback restart;
  final VoidCallback library;
  final VoidCallback settings;
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final bool narrow = box.maxWidth < 680 || box.maxHeight > box.maxWidth * 1.1;
      // A phone held sideways: everything must fit without scrolling.
      final bool short = !narrow && box.maxHeight < 520;
      final double pad = narrow ? 24 : math.min(box.maxWidth * .075, 110);
      return Stack(
        fit: StackFit.expand,
        children: [
          const _CampWorld(0),
          _Veil(
            vertical: narrow,
            colors: narrow ? const [Color(0x00091720), Color(0x00091720), Color(0x9c0c151b), Color(0xe00c151b)] : const [Color(0xb90b141b), Color(0x980c141a), Color(0x300d1820), Color(0x00121a20)],
            stops: narrow ? const [0, .3, .55, .8] : const [0, .29, .51, .73],
          ),
          SafeArea(
            child: SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: math.max(0, box.maxHeight - MediaQuery.paddingOf(context).vertical)),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: pad, vertical: narrow ? 20 : (short ? 12 : 30)),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.local_fire_department_outlined, color: _ember, size: 24),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(strings.title.lake, style: _label(color: _paper, size: 15)),
                          ),
                          _Tool(strings.common.settings, Icons.tune, settings),
                        ],
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // In portrait the camp keeps the top half and the title rests below the fire.
                          SizedBox(height: narrow ? box.maxHeight * .36 : (short ? 0 : 30)),
                          Text(
                            strings.title.cover,
                            style: _display(narrow ? math.min(box.maxWidth * .15, 110) : math.min(math.min(box.maxWidth * .075, 112), short ? box.maxHeight * .14 : 112)),
                          ),
                          SizedBox(height: short ? 8 : 18),
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 410),
                            child: Text(strings.title.tagline, style: _prose(narrow ? 18 : (short ? 17 : 21))),
                          ),
                          SizedBox(height: short ? 14 : 27),
                          Wrap(
                            spacing: 12,
                            runSpacing: 10,
                            children: [
                              _Button(started ? strings.title.resume : strings.title.start, Icons.play_arrow_rounded, enter, primary: true),
                              if (started) _Button(strings.title.start, Icons.replay, restart),
                              if (s.heardCount > 0) _Button(strings.common.stories, Icons.auto_stories_outlined, library),
                            ],
                          ),
                          if (started)
                            Padding(
                              padding: const EdgeInsets.only(top: 12),
                              child: Text(
                                strings.title.checkpoint(time: s.story.time, who: s.story.who),
                                style: const TextStyle(color: _quiet),
                              ),
                            ),
                          if (s.storageMessage.isNotEmpty) Text(s.storageMessage),
                          SizedBox(height: short ? 6 : 30),
                        ],
                      ),
                      Wrap(
                        spacing: 20,
                        children: [
                          TextButton.icon(
                            onPressed: () => _guide(context),
                            icon: const Icon(Icons.gamepad_outlined, size: 16),
                            label: Text(strings.common.guide),
                          ),
                          TextButton.icon(onPressed: () => _credits(context), icon: const Icon(Icons.movie_filter_outlined, size: 16), label: Text(strings.common.credits)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    },
  );
}

/// Places narration beside the scene in landscape and below it in portrait.
///
/// The campfire art keeps its left third free of detail, so on wide screens
/// the text sits there like on the title page.
class _Stage extends StatelessWidget {
  const _Stage({required this.art, required this.panel, this.top, this.wide = 470});
  final Widget art;
  final Widget panel;
  final Widget? top;
  final double wide;
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final bool side = box.maxWidth >= 760 && box.maxWidth > box.maxHeight * 1.15;
      return Stack(
        fit: StackFit.expand,
        children: [
          art,
          _Veil(
            vertical: !side,
            colors: side ? const [Color(0xd9070d12), Color(0x8c070d12), Color(0x00070d12)] : const [Color(0x00070d12), Color(0x00070d12), Color(0xcc070d12)],
            stops: side ? const [0, .36, .62] : const [0, .4, 1],
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ?top,
                  Expanded(
                    child: Align(
                      alignment: side ? Alignment.centerLeft : Alignment.bottomCenter,
                      child: Padding(
                        padding: side ? EdgeInsets.only(left: math.min(60, box.maxWidth * .03)) : EdgeInsets.zero,
                        child: ConstrainedBox(
                          constraints: BoxConstraints(maxWidth: side ? math.min(wide, box.maxWidth * .42) : 640),
                          child: _Frame(child: panel),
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
  );
}

/// Sets the scene before the first tale: who sits around the fire, the rule
/// that makes the newcomer live every story, and how the evening goes.
class _Prologue extends StatefulWidget {
  const _Prologue({required this.done, required this.home});

  /// Joins the fire, at the last page or when the player skips ahead.
  final VoidCallback done;
  final VoidCallback home;
  @override
  State<_Prologue> createState() => _PrologueState();
}

class _PrologueState extends State<_Prologue> {
  int page = 0;
  @override
  Widget build(BuildContext context) {
    final List<String> titles = strings.prologue.titles;
    final bool last = page == titles.length - 1;
    return _Stage(
      art: const _CampWorld(0),
      top: Align(
        alignment: Alignment.topLeft,
        child: _Frame(child: _Tool(strings.common.titleScreen, Icons.arrow_back, widget.home)),
      ),
      panel: _NarrationPanel(
        key: ValueKey(page),
        buttons: [
          _Button(
            last ? strings.prologue.join : strings.prologue.next,
            last ? Icons.local_fire_department_outlined : Icons.arrow_forward,
            last ? widget.done : () => setState(() => page++),
            primary: true,
            autofocus: true,
          ),
          if (!last) _Button(strings.prologue.skip, Icons.fast_forward_outlined, widget.done),
        ],
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              strings.prologue.kicker(page: page + 1, total: titles.length).toUpperCase(),
              style: _label(),
            ),
            const SizedBox(height: 6),
            Text(titles[page], style: _display(34)),
            const _Ornament(),
            if (last) ...[
              // The evening in four steps, each with the icon the game uses for it.
              for (final (int i, IconData icon) in [Icons.hearing, Icons.search, Icons.visibility_off_outlined, Icons.local_fire_department_outlined].indexed)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Icon(icon, size: 20, color: _ember),
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: Text(strings.prologue.steps[i], style: _prose(16.5))),
                    ],
                  ),
                ),
              const SizedBox(height: 4),
              Text(strings.prologue.farewell, style: _prose(16.5, color: _quiet)),
            ] else
              Text(strings.prologue.pages[page], style: _prose(16.5)),
          ],
        ),
      ),
    );
  }
}

/// A thin rule with an ember diamond, between a heading and its text.
class _Ornament extends StatelessWidget {
  const _Ornament();
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: Row(
      children: [
        Container(width: 26, height: 2, color: _emberDeep),
        const SizedBox(width: 6),
        Transform.rotate(
          angle: math.pi / 4,
          child: Container(width: 7, height: 7, color: _ember),
        ),
        const SizedBox(width: 6),
        Expanded(child: Container(height: 1, color: _line)),
      ],
    ),
  );
}

class _Interlude extends StatelessWidget {
  const _Interlude({this.roomArt, required this.s, required this.home, required this.library});

  /// A final road or radio backdrop. Interludes at the fire use the animated camp.
  final String? roomArt;
  final Session s;
  final VoidCallback home;
  final VoidCallback library;
  @override
  Widget build(BuildContext context) {
    final Phase p = s.phase;
    final bool last = s.isDawn;
    final String kicker = switch (p) {
      Phase.opening when last => strings.camp.sixthTime(time: s.story.time),
      Phase.opening => strings.camp.taleTime(chapter: _romans[s.chapter], time: s.story.time),
      Phase.fireside => strings.camp.byTheFire,
      Phase.closing => strings.camp.taleEnding(chapter: _romans[s.chapter]),
      Phase.choice || Phase.trapped => strings.camp.sixthTime(time: s.story.time),
      _ => strings.camp.epilogue,
    };
    final String heading = switch (p) {
      Phase.opening => s.story.title,
      Phase.closing => strings.camp.returnToFire,
      Phase.fireside => strings.broadcast.title,
      Phase.choice => strings.camp.voiceOnLine,
      Phase.trapped => strings.camp.sixthStory,
      _ => strings.camp.morningRoad,
    };
    final String? teller = switch (p) {
      Phase.opening when !last => strings.camp.toldBy(who: s.story.who),
      Phase.closing => s.story.title,
      _ => null,
    };
    final String body = switch (p) {
      Phase.opening => s.story.opening,
      Phase.fireside => s.radioWitness == null ? strings.broadcast.interruption : s.radioWitness!.testimony,
      Phase.closing => s.story.ending,
      Phase.choice => strings.endings.radioCall + (s.understood ? strings.endings.understood : ''),
      Phase.trapped => strings.endings.trapped,
      _ => s.story.ending + (s.memories.length == 5 ? strings.endings.reflections : '') + (s.understood ? strings.endings.farewell : ''),
    };
    final bool fallen = p == Phase.closing && s.isLastTale || p == Phase.opening && last;

    final List<Widget> buttons = switch (p) {
      Phase.opening => [
        _Button(
          strings.camp.enterStory[s.story.id]!,
          Icons.arrow_forward,
          s.begin,
          primary: true,
          autofocus: true,
        ),
      ],
      Phase.closing => [
        if (s.isLastTale)
          _Button(strings.camp.callFriends, Icons.record_voice_over_outlined, s.next, primary: true, autofocus: true)
        else
          _Button(strings.camp.rejoinGroup, Icons.local_fire_department_outlined, s.next, primary: true, autofocus: true),
        if (s.chapter == 0) _Button(strings.common.stories, Icons.auto_stories_outlined, library),
      ],
      Phase.fireside =>
        s.radioWitness == null
            ? [
                _Button(strings.broadcast.askFreddy, Icons.hearing, () => s.hearWitness(RadioWitness.freddy), primary: true),
                _Button(strings.broadcast.askBilly, Icons.hearing, () => s.hearWitness(RadioWitness.billy)),
              ]
            : [_Button(strings.broadcast.resume, Icons.radio_outlined, s.resumeBroadcast, primary: true, autofocus: true)],
      Phase.choice => [
        _Button(strings.endings.followHeadlights, Icons.wb_twilight, () => s.answer(followRoad: true), primary: true),
        _Button(strings.endings.answer, Icons.mic_none, () => s.answer(followRoad: false)),
      ],
      Phase.trapped => [_Button(strings.endings.returnToRadio, Icons.replay, s.retry, primary: true, autofocus: true)],
      _ => [
        _Button(strings.common.credits, Icons.movie_outlined, () => _credits(context), primary: true),
        _Button(strings.camp.revisit, Icons.auto_stories_outlined, library),
        _Button(strings.common.titleScreen, Icons.nights_stay_outlined, home),
      ],
    };
    final bool kept = s.memories.contains(s.story.id);
    return _Stage(
      art: roomArt == null
          ? _CampWorld(
              s.chapter,
              speaker: fallen
                  ? null
                  : p == Phase.fireside && s.radioWitness != null
                  ? s.radioWitness!.index
                  : s.chapter.clamp(0, 4),
              fallen: fallen,
              hatOff: p == Phase.opening && s.chapter == 0,
            )
          : _Art(roomArt!, alignment: const Alignment(.5, 0)),
      top: Align(
        alignment: Alignment.topLeft,
        child: _Frame(child: _Tool(strings.common.titleScreen, Icons.arrow_back, home)),
      ),
      panel: _NarrationPanel(
        key: ValueKey((p, s.radioWitness)),
        choices: p == Phase.choice || p == Phase.fireside && s.radioWitness == null,
        buttons: buttons,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(kicker.toUpperCase(), style: _label()),
            const SizedBox(height: 6),
            Text(heading, style: _display(p == Phase.opening ? 38 : 34)),
            if (teller != null) ...[const SizedBox(height: 4), Text(teller, style: _prose(15, color: _quiet))],
            if (p == Phase.opening && s.chapter == 0) const _HatHandoff() else const _Ornament(),
            if (p == Phase.fireside && s.radioWitness == null)
              if (_residentFor(s.place, 'engineer') case final Resident engineer) ...[
                Text(strings.explore.quotation(speech: engineer.greeting), style: _prose(16.5)),
                const SizedBox(height: 12),
              ],
            if (p == Phase.choice) ...[
              Text(s.story.transition.text, style: _prose(16.5)),
              const SizedBox(height: 12),
            ],
            Text(body, style: _prose(16.5)),
            if (p == Phase.opening && last) ...[
              const SizedBox(height: 12),
              const _Goodbyes(),
            ],
            if (p == Phase.closing && !last) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(kept ? Icons.bookmark : Icons.bookmark_border, size: 18, color: kept ? _ember : _quiet),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      kept ? strings.camp.keptMemento(memento: s.story.memento) : strings.camp.missedMemento,
                      style: _label(color: kept ? _ember : _quiet, size: 15),
                    ),
                  ),
                ],
              ),
              if (s.story.clues.isNotEmpty) ...[
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.help_outline, size: 18, color: _quiet),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        strings.camp.cluesFound(found: s.cluesFound(s.story), total: s.story.clues.length),
                        style: _label(color: _quiet, size: 15),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}

/// The player may linger with any friend before going for help.
class _Goodbyes extends StatelessWidget {
  const _Goodbyes();

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8,
    runSpacing: 6,
    children: [
      for (final (int i, String memory) in strings.camp.goodbyes.indexed)
        OutlinedButton(
          style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 10)),
          onPressed: () => _note(context, _campers[i], memory),
          child: Text(_campers[i]),
        ),
    ],
  );
}

/// Keeps the scroll thumb attached to this page when a short window clips the prose.
class _NarrationPanel extends StatefulWidget {
  const _NarrationPanel({super.key, required this.buttons, required this.child, this.choices = false});

  /// A choice follows the line it answers. Simple navigation stays in reach.
  final bool choices;
  final List<Widget> buttons;
  final Widget child;
  @override
  State<_NarrationPanel> createState() => _NarrationPanelState();
}

class _NarrationPanelState extends State<_NarrationPanel> {
  final ScrollController scroll = ScrollController();
  @override
  void dispose() {
    scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Widget actions = Padding(
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 10),
      child: Wrap(spacing: 8, runSpacing: 6, children: widget.buttons),
    );
    return Focus(
      autofocus: widget.choices,
      skipTraversal: true,
      onKeyEvent: (node, event) => _scrollProse(scroll, event, arrows: node.hasPrimaryFocus),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * .78),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Flexible(
              child: Scrollbar(
                controller: scroll,
                thumbVisibility: true,
                child: SingleChildScrollView(
                  controller: scroll,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(padding: const EdgeInsets.fromLTRB(16, 10, 16, 4), child: widget.child),
                      if (widget.choices) actions,
                    ],
                  ),
                ),
              ),
            ),
            if (!widget.choices) actions,
          ],
        ),
      ),
    );
  }
}

/// The brim stays in Freddy's hand until the listener's fingers close on it.
class _HatHandoff extends StatelessWidget {
  const _HatHandoff();
  @override
  Widget build(BuildContext context) => Center(
    child: SizedBox(
      width: 232,
      height: 64,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 9),
        duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 1450),
        builder: (context, moment, _) => _Actor.campStrip('handoff', moment.round(), columns: 10),
      ),
    ),
  );
}

/// A darkening veil that lets text sit over the art.
///
/// It is painted as thin bands instead of a gradient shader, because some
/// renderers truncate linear gradients that span a whole window.
class _Veil extends StatelessWidget {
  const _Veil({required this.vertical, required this.colors, required this.stops});
  final bool vertical;
  final List<Color> colors;
  final List<double> stops;
  @override
  Widget build(BuildContext context) => IgnorePointer(child: CustomPaint(painter: _VeilPainter(vertical, colors, stops)));
}

class _VeilPainter extends CustomPainter {
  const _VeilPainter(this.vertical, this.colors, this.stops);
  final bool vertical;
  final List<Color> colors;
  final List<double> stops;

  Color _at(double t) {
    if (t <= stops.first) {
      return colors.first;
    }
    for (int i = 1; i < stops.length; i++) {
      if (t <= stops[i]) {
        return Color.lerp(colors[i - 1], colors[i], (t - stops[i - 1]) / (stops[i] - stops[i - 1]))!;
      }
    }
    return colors.last;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final double length = vertical ? size.height : size.width;
    final int bands = math.max(1, (length / 4).ceil());
    final double step = length / bands;
    final Paint p = Paint();
    for (int i = 0; i < bands; i++) {
      p.color = _at((i + .5) / bands);
      if (p.color.a == 0) {
        continue;
      }
      // Bands meet edge to edge: overlapping translucent bands would show stripes.
      final double from = (i * step).roundToDouble();
      final double to = i == bands - 1 ? length : ((i + 1) * step).roundToDouble();
      canvas.drawRect(vertical ? Rect.fromLTRB(0, from, size.width, to) : Rect.fromLTRB(from, 0, to, size.height), p);
    }
  }

  @override
  bool shouldRepaint(_VeilPainter old) => vertical != old.vertical || colors != old.colors || stops != old.stops;
}
