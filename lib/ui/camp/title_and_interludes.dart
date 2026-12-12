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
          const _CampWorld(0, vacant: true),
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
  const _Interlude({required this.cue, this.roomArt, required this.s, required this.home, required this.library});

  /// A final road or radio backdrop. Interludes at the fire use the animated camp.
  final String? roomArt;
  final ValueChanged<String> cue;
  final Session s;
  final VoidCallback home;
  final VoidCallback library;
  @override
  Widget build(BuildContext context) {
    final Phase p = s.phase;
    if (p == Phase.opening || p == Phase.closing) {
      return _StoryScene(key: ValueKey((p, s.chapter)), s: s, home: home, library: library, cue: cue);
    }
    final String kicker = switch (p) {
      Phase.fireside => strings.camp.byTheFire,
      Phase.choice || Phase.trapped => strings.camp.sixthTime(time: s.story.time),
      _ => strings.camp.epilogue,
    };
    final String heading = switch (p) {
      Phase.fireside => strings.broadcast.title,
      Phase.choice => strings.camp.voiceOnLine,
      Phase.trapped => strings.camp.sixthStory,
      _ => strings.camp.morningRoad,
    };
    final String body = switch (p) {
      Phase.fireside => s.radioWitness == null ? strings.broadcast.interruption : s.radioWitness!.testimony,
      Phase.choice => strings.endings.radioCall + (s.understood ? strings.endings.understood : ''),
      Phase.trapped => strings.endings.trapped,
      _ => s.story.ending + (s.memories.length == 5 ? strings.endings.reflections : '') + (s.understood ? strings.endings.farewell : ''),
    };
    final List<Widget> buttons = switch (p) {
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
    return _Stage(
      art: roomArt == null
          ? _CampWorld(s.chapter, speaker: s.radioWitness?.index ?? s.chapter)
          : p == Phase.survived || p == Phase.trapped
          ? _Film(chapter: s.chapter, shot: p == Phase.survived ? _Shot.road : _Shot.trapped, cue: cue)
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
            Text(heading, style: _display(34)),
            const _Ornament(),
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
          ],
        ),
      ),
    );
  }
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
