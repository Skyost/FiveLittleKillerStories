part of '../game_app.dart';

/// Interaction panels and HUD for an investigation. Locomotion stays in the room.
mixin _Investigation on State<_SideExploration> {
  /// Campaign state.
  Session get s => widget.s;

  /// Staging supplies the same set art to the floor and to the travel menu.
  Stage get stage => widget.stage;

  /// Plays a sound cue.
  ValueChanged<String> get cue => widget.cue;

  /// Halts any walk before a panel takes the focus.
  void _stop();

  bool get _canTravel;
  bool _teachCombination = false;

  /// Shows an interface message at the top of the screen, with a way to
  /// [destination] when a place has just opened. Exploration goes on.
  void _notify(String text, {int? destination});

  /// Says [text] aloud in bubbles above [speaker], above the object [from]
  /// when another [voice] talks, or above the hero. Completes once the last
  /// bubble has been read.
  Future<void> _speak(String text, {Resident? speaker, String? voice, String? from});

  /// Plays the first inspection after any requirements and choices have succeeded.
  Future<void> _handleProp(Discovery action);

  /// Reacts when [found] begins or ends the killer's hunt.
  void _huntTurned(Discovery found);

  /// Lists nearby discoveries. In the dark only [visible] ones show their name.
  Future<void> _nearby(List<Discovery> discoveries, ValueChanged<Discovery> approach, {required bool Function(Discovery) visible}) async {
    _stop();
    final Discovery? choice = await _sheet<Discovery>(
      context,
      s.place.name,
      Builder(
        builder: (ctx) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(s.place.description, style: _prose(17)),
            const Divider(),
            if (discoveries.isEmpty) Text(strings.explore.nothingNearby, style: _prose(16, color: _quiet)),
            for (final a in discoveries)
              ListTile(
                key: ValueKey('nearby-${a.id}'),
                contentPadding: EdgeInsets.zero,
                leading: Icon(visible(a) ? (s.seen.contains(a.id) ? Icons.check : Icons.location_searching) : Icons.blur_on, color: _ember),
                title: Text(visible(a) ? a.name : strings.explore.inTheDark),
                onTap: () => Navigator.pop(ctx, a),
              ),
          ],
        ),
      ),
    );
    if (choice != null && mounted) {
      approach(choice);
    }
  }

  // Once a witness has given the player a lead, let them repeat it while
  // it still matters. Later touches return to their ordinary aside.
  String _reminder(Resident person) {
    final String? change = switch (person.sprite) {
      'blanc' when s.seen.contains('badge') => 'alibi',
      'rose' => 'camera',
      'usher' => 'testimony',
      'ferry' => 'passenger',
      'tailor' => 'convoy',
      'engineer' => 'curfew',
      _ => null,
    };
    if (change != null && s.seen.contains(change)) {
      return strings.inquiry.after[person.sprite]!;
    }
    final String? pending = switch ((s.story.id, person.action)) {
      ('noir', 'lieutenant') => 'phone',
      ('noir', 'blanc') => 'negatives',
      ('noir', 'rose') => 'restore',
      ('stage', 'seam') => 'testimony',
      ('forest', 'ferry') => 'passenger',
      ('circus', 'photographer') => 'song',
      ('circus', 'tailor') => 'wagons',
      ('radio', 'engineer') => 'wax',
      ('dawn', 'driver') => 'bus',
      _ => null,
    };
    return pending != null && !s.seen.contains(pending) ? person.greeting : person.aside;
  }

  /// Opens a discovery: its missing clue, its puzzle, then its account.
  ///
  /// A spoken reaction comes first. When the discovery has something to
  /// handle or keep, a document, an item or an unsettling detail, its field
  /// note follows the last bubble. Otherwise the notice above the set says
  /// that the account is in the notebook, alongside pickups and navigation.
  Future<void> _examine(Discovery a, Resident? person) async {
    final Widget? document = _document(s, a.id, cue, handle: true);
    final Widget? view = s.story.id == 'forest' && a.id == 'scope' ? const _LookoutView() : null;
    final String blocked = s.blocked(a);
    if (blocked.isNotEmpty) {
      if (!s.canOfferTool(a)) {
        await _note(context, a.name, blocked);
        return;
      }
      final bool? use = await _confirm(context, a.name, blocked, strings.explore.useKey);
      if (!mounted || use != true) {
        return;
      }
      s.equip(a.tools.single);
    }
    if (s.seen.contains(a.id)) {
      if (person != null && a.opensFieldNote) {
        unawaited(_speak(_reminder(person), speaker: person));
      } else {
        await _note(context, a.name, a.text, illustration: view, document: document);
      }
      return;
    }
    final bool interview = a.puzzle?.kind == PuzzleKind.interview;
    if (a.puzzle case final Puzzle puzzle) {
      final bool? result = interview || (s.story.id == 'noir' && (a.id == 'phone' || a.id == 'show'))
          ? await showDialog<bool>(context: context, builder: (_) => _Interview(s, stage.rooms[s.room], a, person, cue))
          : await _sheet<bool>(context, a.name, _Device(puzzle, s, cue));
      if (result != true || !mounted) {
        return;
      }
    }
    if (person == null && !a.finish && !a.escape && !MediaQuery.disableAnimationsOf(context)) {
      await _handleProp(a);
      if (!mounted) {
        return;
      }
    }
    if (a.item.isNotEmpty || a.puzzle != null || a.secret || a.clue || a.cameo) {
      cue('finding');
    }
    if (!s.discover(a, solved: a.puzzle != null)) {
      return;
    }
    final String key = '${s.story.id}_${a.id}';
    final String? line = strings.staging.lines[key];
    final String? voice = strings.staging.voices[key];
    final bool greeting = person != null && person.action == a.id;
    if (a.brief) {
      // Something picked up on the way: the bag tells it, the walk goes on.
      _notify(strings.explore.holding(item: s.story.itemName(a.item)));
    } else if (a.opensFieldNote && s.phase == Phase.explore) {
      final int unlocked = s.story.rooms.indexWhere((r) => r.gate == a.id);
      final (String, VoidCallback)? passage = _canTravel && unlocked >= 0
          ? (
              s.story.rooms[unlocked].name,
              () {
                if (mounted && _canTravel) {
                  s.travel(unlocked);
                }
              },
            )
          : null;
      // Words alone can leave out what the player needs to understand.
      final bool account = line != null && !greeting && (document != null || view != null || a.item.isNotEmpty || a.clue || a.secret);
      if (account) {
        await _speak(line, voice: voice, from: a.id);
        if (!mounted) {
          return;
        }
      }
      if (!account && (interview || greeting || line != null)) {
        if (passage != null) {
          _notify(strings.explore.unlocked(place: passage.$1), destination: unlocked);
        } else if (a.item.isNotEmpty) {
          _notify(strings.explore.holding(item: s.story.itemName(a.item)));
        } else if (line != null && !interview && !greeting) {
          _notify(strings.explore.noted);
        }
        // The interview has already played its final reply. An ordinary
        // reaction never queues a second account or delays the room motion.
        if (!interview) {
          if (greeting) {
            final Future<void> said = _speak(person.greeting, speaker: person);
            if (a.cameo || person.curtainCall) {
              await said;
            }
          } else if (line != null) {
            unawaited(_speak(line, voice: voice, from: a.id));
          }
        }
      } else {
        if (_hasScene(s, a.id)) {
          await _showDiscovery(context, s.chapter, a, cue, passage);
        } else {
          await _note(
            context,
            a.secret ? s.story.memento : a.name,
            a.text,
            document: document,
            illustration: view,
            passage: passage,
            tag: a.secret
                ? strings.explore.memento
                : a.clue
                ? strings.explore.clue
                : a.item.isEmpty
                ? strings.common.fieldNotes
                : strings.explore.holding(item: s.story.itemName(a.item)),
          );
          if (mounted && document != null) {
            // The hidden handwriting and repainted smile belong to the
            // observer, not to the person who wrote the original note.
            final String? reaction = switch (key) {
              'stage_lise' => strings.inquiry.handwriting,
              'circus_diary' => strings.inquiry.paint,
              _ => null,
            };
            if (reaction != null) {
              unawaited(_speak(reaction));
            }
          }
        }
      }
    }
    // The Prompter then shows the page of his notebook he wrote about the player.
    if (mounted && s.seen.contains(a.id) && (a.cameo || person != null && person.curtainCall)) {
      await _note(context, person?.name ?? a.name, a.text, tag: strings.explore.cameo);
    }
    if (mounted && s.seen.contains(a.id)) {
      _huntTurned(a);
    }
  }

  void _bag() {
    _stop();
    if (_teachCombination) {
      setState(() => _teachCombination = false);
    }
    _inventory(context, s, cue);
  }

  void _map() {
    _stop();
    _travel(context, s, stage, permitted: () => _canTravel);
  }

  void _journal() {
    _stop();
    _notes(context, s, cue);
  }

  Future<void> _menu() async {
    _stop();
    final int? choice = await _sheet<int>(
      context,
      strings.explore.camp,
      Builder(
        builder: (ctx) => Column(
          children: [
            for (final (i, label, icon) in [
              (0, strings.common.journal, Icons.menu_book_outlined),
              (1, strings.common.settings, Icons.tune),
              (2, strings.common.titleScreen, Icons.nights_stay_outlined),
            ])
              ListTile(leading: Icon(icon), title: Text(label), onTap: () => Navigator.pop(ctx, i)),
          ],
        ),
      ),
    );
    if (!mounted) {
      return;
    }
    switch (choice) {
      case 0:
        _journal();
      case 1:
        widget.settings();
      case 2:
        widget.home();
    }
  }

  /// The chapter and room titles, shown for a moment after each arrival.
  Widget _banner(Animation<double> banner, bool short) => IgnorePointer(
    child: AnimatedBuilder(
      animation: banner,
      builder: (context, child) {
        final double t = banner.value;
        final double opacity = !banner.isAnimating ? 0 : (t < .12 ? t / .12 : (t > .78 ? (1 - t) / .22 : 1));
        return opacity == 0 ? const SizedBox.shrink() : Opacity(opacity: opacity, child: child);
      },
      child: Align(
        alignment: const Alignment(0, -.42),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              strings.explore.chapterTitle(chapter: _romans[s.chapter], title: s.story.title).toUpperCase(),
              style: _label().copyWith(
                shadows: const [Shadow(color: _ink, offset: Offset(1, 1), blurRadius: 3)],
              ),
            ),
            const SizedBox(height: 4),
            Text(
              s.place.name,
              textAlign: TextAlign.center,
              style: _display(short ? 30 : 44).copyWith(
                shadows: const [
                  Shadow(color: _ink, offset: Offset(2, 2)),
                  Shadow(color: Color(0xaa000000), blurRadius: 14),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );

  /// Objective, tools, warnings, the object in hand and the main action.
  ///
  /// [action] is the icon, label and callback of the contextual button; [extra]
  /// sits next to the observe button.
  Widget _hud({
    required bool short,
    required String alarm,
    required String pickup,
    required int? destination,
    required String hint,
    required VoidCallback observe,
    (IconData, String, VoidCallback)? action,
    List<Widget> extra = const [],
  }) {
    final bool narrow = MediaQuery.sizeOf(context).width < 560;
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.all(short ? 6 : 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Flexible(
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 360),
                      child: _Frame(
                        child: Tooltip(
                          message: strings.explore.openNotebook,
                          child: InkWell(
                            onTap: _journal,
                            customBorder: _bevel,
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(10, 6, 12, 8),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(s.place.name, style: _display(short ? 19 : 23), maxLines: short ? 2 : 3, overflow: TextOverflow.ellipsis),
                                  if (s.beats > 0)
                                    Text(
                                      strings.explore.steps(done: s.beats, total: s.story.milestones.length),
                                      style: _label(color: _quiet),
                                    ),
                                  const SizedBox(height: 3),
                                  Text(s.objective, style: _prose(14, color: _quiet).copyWith(height: 1.2)),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                _Frame(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _Tool(strings.common.locations, Icons.explore_outlined, _map),
                      _Tool(strings.explore.bag(count: s.bag.length), Icons.backpack_outlined, _bag),
                      _Tool(strings.common.menu, Icons.menu, _menu),
                    ],
                  ),
                ),
              ],
            ),
            if (alarm.isNotEmpty)
              _Notice(alarm, fill: const Color(0xf2401018), live: true)
            else if (pickup.isNotEmpty)
              Flexible(
                flex: 8,
                child: Align(
                  alignment: Alignment.topCenter,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(child: IgnorePointer(child: _Notice(pickup, live: true))),
                      if (destination != null && _canTravel && !short)
                        _Button(s.story.rooms[destination].name, Icons.directions_walk, () {
                          if (_canTravel) {
                            s.travel(destination);
                          }
                        }),
                    ],
                  ),
                ),
              )
            else if (hint.isNotEmpty)
              _Notice(hint),
            const Spacer(),
            // On a narrow screen the held object gets a line of its own above
            // the buttons, so its name is never cut down to a few letters.
            if (narrow && s.held.isNotEmpty) ...[
              Align(
                alignment: Alignment.bottomLeft,
                child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 320), child: _heldChip(lines: 2)),
              ),
              const SizedBox(height: 6),
            ],
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _Frame(child: _Tool(strings.explore.observe, Icons.visibility_outlined, observe)),
                ...extra,
                const SizedBox(width: 6),
                if (!narrow && s.held.isNotEmpty) Flexible(flex: 2, child: _heldChip(lines: 1)),
                const Spacer(),
                if (action case (final IconData icon, final String label, final VoidCallback onPressed))
                  // The next thing to do matters more than the gap before it on narrow screens.
                  Flexible(flex: 4, child: _ActionButton(label, icon, onPressed)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// The object in hand, which opens the bag. Its name wraps on [lines].
  Widget _heldChip({required int lines}) => _Frame(
    child: Tooltip(
      message: '${strings.explore.holding(item: s.story.itemName(s.held))}\n${strings.explore.openBag}',
      child: InkWell(
        onTap: _bag,
        customBorder: _bevel,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(4, 4, 12, 4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _ItemIcon(s.held, size: 32, lit: true),
              const SizedBox(width: 7),
              Flexible(
                child: Text(s.story.itemName(s.held), style: _display(17), maxLines: lines, overflow: TextOverflow.ellipsis),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

/// A short line centred under the HUD: a hint, or in red a warning that
/// screen readers announce, the visual twin of the prowler's sounds.
class _Notice extends StatelessWidget {
  const _Notice(this.text, {this.fill = _panelFill, this.live = false});
  final String text;
  final Color fill;
  final bool live;
  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.topCenter,
    heightFactor: 1,
    child: Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Semantics(
        liveRegion: live,
        child: _Frame(
          fill: fill,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: Text(
              text,
              style: _display(16, color: _paper).copyWith(letterSpacing: .3),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    ),
  );
}
