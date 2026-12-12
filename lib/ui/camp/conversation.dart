part of '../game_app.dart';

/// The listening circle stays in the same place when the player starts
/// walking. Only the controls and the speaker's words change.
class _CampConversation extends StatelessWidget {
  const _CampConversation({required this.world, required this.controls, required this.words, required this.top, this.next, this.name});
  final _CampWorld world;
  final Widget controls;
  final Widget top;
  final String? words;
  final String? name;
  final VoidCallback? next;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: _night,
    child: SafeArea(
      child: LayoutBuilder(
        builder: (context, box) {
          final double w = box.maxWidth;
          final double h = box.maxHeight;
          final bool side = w >= 570 && w > h * 1.16 || w > h * 1.35;
          final double panel = side ? math.min(414, w * .405) : math.min(294, h * .37);
          final double inset = side ? 0 : panel;
          final double headroom = side && h < 490 ? 8 : 66;
          final double left = side ? panel + 14 : 0;
          final double space = h - inset - headroom;
          final double speech = math.min(155, space * .43);
          final double scale = math.min((w - left) / 210, (space - speech) / 201);
          // The trees extend underneath the controls. At extreme aspect ratios
          // the outer edge fades into the same ink as the controls.
          final double x = math.max(w - 600 * scale, math.min(0, left + (w - left) / 2 - 402 * scale));
          final double y = math.min(0, headroom + (space + speech) / 2 - 237 * scale);
          final int? speaker = world.speaker;
          final Offset anchor = world.voicePosition;
          final bool talking = speaker != null && words != null;
          return Stack(
            fit: StackFit.expand,
            children: [
              Positioned(
                left: x,
                top: y,
                width: 600 * scale,
                height: 400 * scale,
                child: world,
              ),
              if (side && x > 0)
                Positioned(
                  left: x,
                  top: 0,
                  bottom: 0,
                  width: math.min(w * .2, 110),
                  child: const _Veil(vertical: false, colors: [_night, Color(0x00070d12)], stops: [0, 1]),
                ),
              if (y + 400 * scale < h)
                Positioned(
                  top: y + 350 * scale,
                  height: 50 * scale,
                  left: 0,
                  right: 0,
                  child: const _Veil(vertical: true, colors: [Color(0x00070d12), _night], stops: [0, 1]),
                ),
              if (side) const _Veil(vertical: false, colors: [Color(0xac070d12), Color(0x00070d12)], stops: [0, .51]),
              Positioned(left: 8, right: headroom < 10 ? w - panel : 8, top: 8, child: top),
              if (talking)
                Positioned(
                  top: headroom,
                  left: left,
                  right: 0,
                  height: math.max(64, y + math.min(157, anchor.dy - 43) * scale - headroom),
                  child: _ExchangeBubble(
                    key: ValueKey((speaker, words)),
                    name: name ?? _campers[speaker],
                    text: words!,
                    at: x + anchor.dx * scale - left,
                    gutter: 10,
                    next: next,
                  ),
                ),
              Positioned(
                left: 8,
                right: side ? w - panel - 6 : 8,
                top: side ? 66 : h - panel + 4,
                bottom: 8,
                child: Align(
                  alignment: side ? Alignment.centerLeft : Alignment.bottomCenter,
                  child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 580), child: controls),
                ),
              ),
            ],
          );
        },
      ),
    ),
  );
}

/// The cutting lathe interrupts the story. Whichever friend answers, the
/// fourth knock belongs to Adrian. Replays never choose another witness.
class _RadioBreak extends StatefulWidget {
  const _RadioBreak(this.s, this.home, this.cue);
  final Session s;
  final VoidCallback home;
  final ValueChanged<String> cue;
  @override
  State<_RadioBreak> createState() => _RadioBreakState();
}

class _RadioBreakState extends State<_RadioBreak> {
  int take = 0;
  bool comparing = false;
  int section = 0;
  int? hint;
  void _seek(int value) {
    if (section != value) {
      setState(() {
        section = value;
        hint = null;
      });
      widget.cue('comparison-$section');
    }
  }

  void _listen() {
    final int? objection = FireProof.recording.objection(section);
    if (objection != null) {
      setState(() => hint = objection);
      widget.cue('comparison-$section');
    } else {
      comparing = false;
      _play(RadioWitness.freddy);
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && take == 0) {
        widget.cue('comparison-2');
      }
    });
  }

  void _play([RadioWitness? witness]) {
    if (witness != null) {
      widget.s.hearWitness(witness);
    }
    setState(() => take++);
    widget.cue('comparison-2');
  }

  @override
  Widget build(BuildContext context) {
    final RadioWitness? witness = widget.s.radioWitness;
    return _CampConversation(
      top: Align(
        alignment: Alignment.centerLeft,
        child: _Frame(child: _Tool(strings.common.titleScreen, Icons.arrow_back, widget.home)),
      ),
      world: _CampWorld(widget.s.chapter, speaker: comparing ? 0 : witness?.index ?? 4, gesture: comparing ? null : _CampGesture.knocks, reply: comparing ? 'listen-$section' : 'knocks-$take'),
      words: comparing ? (hint == null ? strings.vigil.hear : strings.vigil.wrongTape[hint!]) : witness?.testimony ?? strings.broadcast.interruption,
      controls: _Frame(
        child: comparing
            ? Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 8, 7),
                child: _EvidenceSelector(
                  proof: FireProof.recording,
                  index: section,
                  select: _seek,
                  confirm: _listen,
                  label: strings.inquiry.sounds[section],
                  action: strings.vigil.playFor,
                  content: _SceneClock(
                    key: ValueKey(section),
                    lastTick: 16,
                    builder: (tick) {
                      final bool moving = tick < 16 && !MediaQuery.disableAnimationsOf(context);
                      return FittedBox(
                        child: SizedBox(width: 270, height: 64, child: CustomPaint(painter: _TakeComparison(section + (moving ? (tick % 8) / 8 : .5), moving ? tick ~/ 8 : null))),
                      );
                    },
                  ),
                ),
              )
            : _NarrationPanel(
                key: ValueKey(witness),
                choices: witness == null,
                buttons: witness == null
                    ? [
                        _Button(strings.broadcast.askFreddy, Icons.hearing, () {
                          setState(() => comparing = true);
                          widget.cue('comparison-0');
                        }, primary: true),
                        _Button(strings.broadcast.askBilly, Icons.hearing, () => _play(RadioWitness.billy)),
                      ]
                    : [_Button(strings.broadcast.resume, Icons.radio_outlined, widget.s.resumeBroadcast, primary: true, autofocus: true)],
                child: Row(
                  children: [
                    Expanded(child: Text(strings.broadcast.title, style: _display(22))),
                    _Tool(strings.broadcast.listen, Icons.replay, _play),
                  ],
                ),
              ),
      ),
    );
  }
}
