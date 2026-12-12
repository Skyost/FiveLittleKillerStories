part of '../game_app.dart';

/// The camera cuts in on the same set. The witness stays in view while the
/// player looks through the evidence. No discovery is saved on cancellation.
class _Interview extends StatefulWidget {
  const _Interview(this.s, this.room, this.action, this.person, this.cue);
  final Session s;
  final StageRoom room;
  final Discovery action;
  final Resident? person;
  final ValueChanged<String> cue;
  @override
  State<_Interview> createState() => _InterviewState();
}

enum _Exchange { ask, compare, conclude, badge, resolve }

class _InterviewState extends State<_Interview> {
  late final Puzzle puzzle = widget.action.puzzle!;
  late final Mechanism attempt = Mechanism(puzzle);
  String get id => widget.action.id;
  bool get accusation => id == 'show';
  bool get phone => id == 'phone';
  ExchangeText get copy => strings.inquiry.cases[id]!;
  late String words = phone
      ? puzzle.prompt
      : accusation
      ? strings.inquiry.deny
      : copy.opening;
  int? station;
  String get speaker {
    if (station case final int index) {
      return strings.inquiry.stations[index];
    }
    return widget.person?.name ?? strings.staging.voices['${widget.s.story.id}_$id'] ?? strings.inquiry.operatorName;
  }

  _Exchange beat = _Exchange.ask;
  bool refuses = false;
  int turn = 0;
  final ScrollController controls = ScrollController();

  @override
  void dispose() {
    controls.dispose();
    super.dispose();
  }

  void _say(String line, _Exchange next, {bool refusal = false}) {
    if (controls.hasClients && beat != next) {
      controls.jumpTo(0);
    }
    setState(() {
      words = line.replaceAll(RegExp(r'^[«“]\s*|\s*[»”]$'), '');
      turn++;
      refuses = refusal;
      beat = next;
    });
  }

  void _ask(int index) {
    final bool known = attempt.canCompare;
    attempt.press(index);
    if (!known && attempt.canCompare) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && controls.hasClients) {
          controls.jumpTo(controls.position.maxScrollExtent);
        }
      });
    }
    if (phone && attempt.solved) {
      Navigator.pop(context, true);
      return;
    }
    if (accusation) {
      final bool wrong = !attempt.solved && attempt.values.length == puzzle.answer.length;
      _say(
        attempt.solved
            ? strings.inquiry.point
            : wrong
            ? strings.inquiry.order
            : strings.inquiry.deny,
        attempt.solved ? _Exchange.badge : _Exchange.ask,
        refusal: wrong,
      );
      return;
    }
    if (id == 'radio') {
      station = index;
    }
    _say(puzzle.replies[index], _Exchange.ask, refusal: phone);
  }

  void _inspect(int index) {
    setState(() => attempt.inspect(index));
    widget.cue(id == 'engineer' ? 'comparison-$index' : 'passage');
  }

  void _present() {
    final bool accepted = attempt.present();
    if (id == 'radio') {
      station = accepted ? attempt.selected : null;
    }
    _say(accepted ? copy.recognition : copy.refusal, accepted ? _Exchange.conclude : _Exchange.compare, refusal: !accepted);
  }

  void _answer(int index) {
    attempt.press(puzzle.labels.length + index);
    if (id == 'radio') {
      station = index;
    }
    _say(attempt.solved ? copy.closing : copy.objection, attempt.solved ? _Exchange.resolve : _Exchange.ask, refusal: !attempt.solved);
  }

  @override
  Widget build(BuildContext context) {
    final Session s = widget.s;
    final Resident? person = widget.person;
    final StageRoom room = widget.room;
    final StageSpot spot = person == null ? room.spots[id]! : room.residents[person.sprite]!;
    return Dialog.fullscreen(
      backgroundColor: _ink,
      child: SafeArea(
        child: LayoutBuilder(
          builder: (context, box) {
            final bool short = box.maxHeight < 500;
            final bool comparing = beat == _Exchange.compare || accusation;
            final double panel = math.min(box.maxHeight * (short ? .48 : .50), comparing ? (box.maxWidth < 580 ? 355.0 : 282.0) : (box.maxWidth < 580 ? 332.0 : 212.0));
            final double scene = box.maxHeight - panel;
            final double width = box.maxWidth;
            // Put the actual prop (phone or radio) under the tail on voice calls.
            final double scale = math.max(width / room.width, scene / Stage.floor);
            final double actorHeight = math.min(scene * .55, width * .47);
            final double feet = scene - 3;
            final double target = width * .64;
            final double left = (target - spot.x * scale).clamp(math.min(0.0, width - room.width * scale), 0.0);
            final double at = person == null ? left + spot.x * scale : width / 2 + math.min(width * .2, actorHeight * .58);
            final double heroX = (at > width * .5 ? at - actorHeight * 1.12 : at + actorHeight * 1.12).clamp(actorHeight / 3, width - actorHeight / 3);
            // The receiver is below eye level. Keep its balloon clear of
            // the actor's face, including when a long answer wraps.
            final double inset = person == null ? math.max(0, math.min(heroX, width - heroX) + actorHeight * .3 - 47) : 0;
            final double insetLeft = heroX < at ? inset : 0;
            final double top = feet - Stage.floor * scale;
            final double anchor = person == null ? (top + spot.y * scale).clamp(scene * .45, scene * .77) : scene - actorHeight * .87;
            return Stack(
              fit: StackFit.expand,
              children: [
                Positioned(
                  left: left,
                  top: top,
                  width: room.width * scale,
                  height: Stage.height * scale,
                  child: _Art(room.image(s.seen), fit: BoxFit.fill),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  top: 0,
                  height: scene,
                  child: _SceneClock(
                    key: ValueKey(turn),
                    builder: (tick) {
                      final bool hesitation = refuses && (tick < 6 || MediaQuery.disableAnimationsOf(context));
                      final bool lookAway = hesitation || (person?.sprite == 'blanc' && tick % 40 > 31);
                      Widget actor(double x, String sprite, int direction, int frame) =>
                          Positioned(left: x - actorHeight / 3, top: feet - actorHeight * .94, width: actorHeight * 2 / 3, height: actorHeight, child: _Actor.side(sprite, direction, frame));
                      return Stack(
                        children: [
                          actor(heroX, s.story.id, heroX < at ? 1 : 3, beat == _Exchange.compare ? 4 : _expression(tick, 1)),
                          if (person != null) actor(at, person.sprite, lookAway ? 2 : 3, hesitation ? 1 : _expression(tick, person.poseOffset, speaking: true)),
                          if (accusation && beat == _Exchange.resolve)
                            Positioned(
                              left: (heroX + at) / 2 - 20,
                              top: feet - actorHeight * .55,
                              width: 40,
                              height: 40,
                              child: TweenAnimationBuilder<double>(
                                duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 350),
                                curve: Curves.easeOut,
                                tween: Tween(begin: 1, end: 0),
                                builder: (context, t, child) => Transform.translate(offset: Offset(-26 * t, 40 * t), child: child),
                                child: _Art(itemIcon('blancBadge')),
                              ),
                            ),
                          if (person == null)
                            Positioned(
                              left: at - 12,
                              top: anchor - 4,
                              child: Icon(tick % 8 < 4 ? Icons.volume_up : Icons.volume_down, color: _ember),
                            ),
                        ],
                      );
                    },
                  ),
                ),
                Positioned(top: 4, left: 4, child: _Tool(strings.common.close, Icons.close, () => Navigator.pop(context))),
                Positioned(top: 4, right: 4, child: _Tool(strings.device.readNotes, Icons.menu_book_outlined, () => _notes(context, s, widget.cue))),
                Positioned(
                  left: insetLeft,
                  right: inset - insetLeft,
                  top: 3,
                  height: anchor - 3,
                  child: _ExchangeBubble(key: ValueKey(turn), name: speaker, text: words, at: at - insetLeft),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  height: panel,
                  child: ColoredBox(
                    color: _night,
                    child: Scrollbar(
                      controller: controls,
                      thumbVisibility: true,
                      child: SingleChildScrollView(
                        controller: controls,
                        padding: const EdgeInsets.fromLTRB(12, 6, 12, 10),
                        child: Center(
                          child: ConstrainedBox(
                            constraints: BoxConstraints(maxWidth: 920, minHeight: math.max(0, panel - 20)),
                            child: Center(child: _choices(short)),
                          ),
                        ),
                      ),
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

  Widget _choices(bool short) {
    final bool scanned = attempt.inspected.containsAll(puzzle.samples);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (beat == _Exchange.ask && !phone)
          Padding(
            padding: const EdgeInsets.only(bottom: 5),
            child: Text(
              puzzle.prompt,
              textAlign: TextAlign.center,
              style: _prose(short ? 15 : 17, color: _paper),
            ),
          ),
        if (accusation && beat == _Exchange.ask)
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 580),
            child: Row(
              children: [
                for (final (i, label) in puzzle.labels.indexed)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3),
                      child: OutlinedButton(
                        autofocus: i == 0,
                        onPressed: () => _ask(i),
                        style: OutlinedButton.styleFrom(padding: const EdgeInsets.all(4)),
                        child: Column(
                          children: [
                            SizedBox(height: short ? 40 : 76, child: _NegativeFrame(2 - i)),
                            Text(label, textAlign: TextAlign.center),
                            if (attempt.values.contains(i)) Text((attempt.values.indexOf(i) + 1).toString(), style: _label()),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        if (beat == _Exchange.compare) ...[
          _Exhibit(id, attempt, copy, _inspect, short: short),
          if (!scanned) Text(strings.inquiry.listen, style: _label()),
        ],
        if (beat == _Exchange.conclude) Text(strings.inquiry.consider, style: _label()),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 4,
          children: [
            if (beat == _Exchange.ask && !accusation) ...[
              for (final (i, label) in puzzle.labels.indexed)
                _Button(
                  label,
                  attempt.heard.contains(i)
                      ? Icons.check
                      : phone
                      ? Icons.call
                      : Icons.chat_bubble_outline,
                  () => _ask(i),
                  autofocus: i == 0,
                ),
              if (attempt.canCompare) _Button(copy.object, Icons.backpack_outlined, () => _say(words, _Exchange.compare), primary: true),
            ],
            if (beat == _Exchange.compare || beat == _Exchange.conclude)
              _Button(strings.inquiry.back, Icons.hearing, () {
                station = null;
                _say(copy.opening, _Exchange.ask);
              }),
            if (beat == _Exchange.compare) _Button(strings.inquiry.show, Icons.front_hand_outlined, attempt.selected != null && scanned ? _present : null, primary: true),
            if (beat == _Exchange.conclude)
              for (final (i, option) in puzzle.positions.indexed) _Button(option, Icons.chat_bubble_outline, () => _answer(i), autofocus: i == 0),
            if (beat == _Exchange.badge) _Button(strings.inquiry.badge, Icons.local_police_outlined, () => _say(strings.inquiry.confession, _Exchange.resolve), primary: true, autofocus: true),
            if (beat == _Exchange.resolve)
              _Button(
                strings.common.proceed,
                Icons.arrow_forward,
                () => Navigator.pop(context, true),
                primary: true,
                autofocus: true,
              ),
          ],
        ),
      ],
    );
  }
}

/// Speech waits for a decision. The scroll area keeps large type readable
/// without covering the actors or pushing the choices out of a small window.
class _ExchangeBubble extends StatefulWidget {
  const _ExchangeBubble({required this.name, required this.text, required this.at, super.key});
  final String name;
  final String text;
  final double at;
  @override
  State<_ExchangeBubble> createState() => _ExchangeBubbleState();
}

class _ExchangeBubbleState extends State<_ExchangeBubble> {
  final ScrollController scroll = ScrollController();

  @override
  void dispose() {
    scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final double width = math.min(540, math.max(100, box.maxWidth - 94));
      final double at = widget.at;
      final double left = (at - width * .5).clamp(47, math.max(47, box.maxWidth - width - 47));
      return Padding(
        padding: EdgeInsets.only(left: left, right: math.max(0, box.maxWidth - left - width)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Flexible(
              child: _Frame(
                child: Focus(
                  onKeyEvent: (_, event) => _scrollProse(scroll, event),
                  child: Scrollbar(
                    thumbVisibility: true,
                    controller: scroll,
                    child: SingleChildScrollView(
                      controller: scroll,
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                      child: Semantics(
                        liveRegion: true,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(widget.name.toUpperCase(), style: _label(size: 13)),
                            Text(widget.text, style: _prose(box.maxHeight < 135 ? 16 : 18).copyWith(height: 1.2)),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment(((at - left) / width * 2 - 1).clamp(-.94, .94), 0),
              child: const SizedBox(width: 12, height: 8, child: CustomPaint(painter: _BubbleTail())),
            ),
          ],
        ),
      );
    },
  );
}
