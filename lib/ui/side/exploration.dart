part of '../game_app.dart';

Resident? _residentFor(Place place, String id) => place.residents.where((r) => r.speaksFor(id)).firstOrNull;
bool _present(Session s, Resident r) => s.present(r);

/// The first later conversation the evidence now allows, or the witness's
/// usual one. A witness is always met before being confronted.
Discovery _conversation(Session s, Resident person) {
  for (final String id in s.seen.contains(person.action) ? person.followUps : const <String>[]) {
    final Discovery next = s.story.discoveries[id]!;
    if (!s.seen.contains(id) && next.needs.every(s.seen.contains)) {
      return next;
    }
  }
  return s.story.discoveries[person.action]!;
}

class _SideExploration extends StatefulWidget {
  const _SideExploration({
    super.key,
    required this.visited,
    required this.cue,
    required this.s,
    required this.stage,
    required this.lantern,
    required this.savePosition,
    required this.home,
    required this.settings,
  });
  final ValueChanged<String> cue;
  final Session s;
  final Set<String> visited;
  final Stage stage;
  final Lantern lantern;
  final VoidCallback savePosition;
  final VoidCallback home;
  final VoidCallback settings;
  @override
  State<_SideExploration> createState() => _SideExplorationState();
}

class _SideExplorationState extends State<_SideExploration> with TickerProviderStateMixin, WidgetsBindingObserver, _Investigation {
  late final bool _revisiting;
  final Set<String> _reactions = {};
  StageRoom get room => widget.stage.rooms[s.room];

  /// Pixels per second along the floor.
  static const double pace = 54;

  /// How close the player must stand to reach a door, an object or a witness.
  static const double reach = 14;

  late final Ticker motion = createTicker(_tick);
  Duration last = Duration.zero;

  /// Name of the room, shown for a moment after each arrival.
  late final AnimationController banner = AnimationController(vsync: this, duration: const Duration(milliseconds: 2600));

  /// The red heartbeat at the edges of the screen while the prowler hunts.
  late final AnimationController dread = AnimationController(vsync: this, duration: const Duration(milliseconds: 620));

  late final AnimationController _gesture = AnimationController(vsync: this)..addListener(() => setState(() {}));
  _Gesture? _playing;
  String? _lifting;
  StageDoor? _opening;
  bool get _busy => _playing != null;
  bool get _running => prowler.threat == Threat.hunting || prowler.threat == Threat.steps;

  /// Feet of the player along the floor.
  double x = 0;

  /// Facing, ordered front, right, back and left like the sprite rows.
  int facing = 0;

  /// Distance walked, which drives the four steps of the walk cycle.
  double walked = 0;
  int footfalls = 0;

  /// Held arrow keys: -1 for left, 1 for right, most recent last.
  final List<int> held = [];

  /// A walk ordered by a tap, with what to do on arrival.
  double? goal;
  Discovery? pending;
  int? crossing;
  StageSpot? hideAt;

  /// The hiding place the player is in.
  StageSpot? hidden;

  /// Keep the same strip until the player has finished emerging. A second
  /// press reverses it from the current frame.
  StageSpot? _cover;
  double _coverOrigin = 0;
  bool _enterFromRight = false;
  late final AnimationController _coverMotion = AnimationController(vsync: this, duration: const Duration(milliseconds: 540))..addListener(() => setState(() {}));

  // Reach the painted prop before its pixels start to cover the actor.
  double get _visibleX {
    final StageSpot? cover = _cover;
    if (cover == null || _coverMotion.isDismissed && hidden == null) {
      return x;
    }
    final double t = (_coverMotion.value * 3).clamp(0, 1);
    return ui.lerpDouble(hidden == null ? x : _coverOrigin, cover.x, t)!;
  }

  Resident? speaking;
  _WitnessWalk? _witness;
  Timer? _pace;
  bool _entrancePlayed = false;

  void _follow(_WitnessWalk? walk) {
    _pace?.cancel();
    _witness = walk;
    if (walk == null) {
      return;
    }
    _pace = Timer.periodic(const Duration(milliseconds: 125), (timer) {
      if (!_calm || s.phase != Phase.explore || prowler.threat != Threat.quiet) {
        return;
      }
      final bool addressed = pending != null && _residentFor(s.place, pending!.id)?.sprite == walk.actor;
      final bool waiting = !walk.moving && walk.delay == 0;
      walk.advance(x, addressed);
      if (walk.curtain > 0 && walk.delay == 2) {
        cue('passage');
      }
      if (walk.done) {
        timer.cancel();
        walk.moving = false;
      }
      if (!waiting || walk.moving || walk.done) {
        setState(() {});
      }
    });
  }

  /// The killer's visits to this room.
  final Prowler prowler = Prowler();

  /// The lantern, which outlives the room's widget.
  Lantern get lantern => widget.lantern;

  /// Written warning, the visual twin of every sound of the prowler.
  String alarm = '';
  Timer? hush;
  String _pickup = '';
  Timer? _putAway;
  int? _destination;

  /// Words said aloud in the room, a bubble at a time.
  _Speech? _speech;
  Timer? _pageTimer;

  @override
  void _notify(String text, {int? destination}) {
    _putAway?.cancel();
    setState(() {
      _pickup = text;
      _destination = destination;
    });
    _timeNotice();
  }

  void _timeNotice() {
    _putAway?.cancel();
    if (_pickup.isEmpty || _speech != null) {
      return;
    }
    _putAway = Timer(
      Duration(seconds: math.max(6, _pickup.length ~/ 12)),
      () => setState(() {
        _pickup = '';
        _destination = null;
      }),
    );
  }

  @override
  Future<void> _speak(String text, {Resident? speaker, String? voice, String? from}) {
    _endSpeech();
    final StageSpot? source = from == null ? null : room.spots[from];
    final _Speech words = _Speech(
      text,
      name: speaker?.name ?? voice ?? strings.staging.hero,
      speaker: speaker,
      at: voice == null || source == null ? null : Offset(source.x, math.min(_Bubble.head, source.y - 10)),
    );
    _putAway?.cancel();
    setState(() => _speech = words);
    _turnPageLater();
    return words.done.future;
  }

  void _turnPageLater() {
    _pageTimer?.cancel();
    if (_speech case final _Speech words) {
      _pageTimer = Timer(words.reading, _nextPage);
    }
  }

  /// Shows the next bubble of the speech, or ends it after the last one.
  void _nextPage() {
    final _Speech? words = _speech;
    if (words == null || !mounted) {
      return;
    }
    if (words.more) {
      setState(() => words.page++);
      _turnPageLater();
    } else {
      _endSpeech();
    }
  }

  void _endSpeech() {
    _pageTimer?.cancel();
    final _Speech? words = _speech;
    if (words == null) {
      return;
    }
    _speech = null;
    _timeNotice();
    if (mounted) {
      setState(() {});
    }
    if (!words.done.isCompleted) {
      words.done.complete();
    }
  }

  /// Waits for the prowler's next visit, or for a panel to close.
  Timer? prowl;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    FocusManager.instance.addEarlyKeyEventHandler(_escape);
    _revisiting = !widget.visited.add(room.backdrop);
    _arrive();
    _schedule(prowler.firstVisit());
  }

  /// Runs the frame clock only while something moves, so an idle room costs
  /// nothing and tests can settle.
  void _wake() {
    if (!motion.isActive) {
      last = Duration.zero;
      motion.start();
    }
  }

  void _schedule(int seconds) {
    prowl?.cancel();
    prowl = Timer(Duration(seconds: seconds), () {
      if (!mounted) {
        return;
      }
      if (!_haunted || room.doors.isEmpty) {
        _schedule(6);
      } else if (!_calm) {
        _schedule(3);
      } else {
        _knock();
      }
    });
  }

  /// Places the player on the door they came through, where they stood
  /// before leaving for the title screen, or on the saved tile.
  void _arrive() {
    final WorldMap world = s.place.world;
    facing = s.facing;
    if (s.sideX case final double saved) {
      x = saved;
    } else if (_savedDiscovery(world) case final Discovery a) {
      final StageSpot spot = _spotOf(a)!;
      x = spot.x - _standOff(a, spot);
      if (x != spot.x) {
        facing = 1;
      }
    } else if (room.doors.entries.where((e) => world.passages[e.key]?.contains(s.cell) ?? false).firstOrNull case final MapEntry<int, StageDoor> e) {
      x = room.inside(e.value);
    } else {
      x = room.spawn;
    }
    x = room.walkable(x);
    s.sideX = x;
    s.facing = facing;
  }

  /// Before floor coordinates were saved, two props could share one tile.
  /// Prefer the last one actually examined there.
  Discovery? _savedDiscovery(WorldMap world) {
    if (s.cell == world.spawn) {
      return null;
    }
    final Iterable<Discovery> candidates = s.place.actions.where((a) => world.targets[a.id] == s.cell && _spotOf(a) != null);
    final Map<String, Discovery> byId = {for (final a in candidates) a.id: a};
    return s.seen.toList().reversed.map((id) => byId[id]).nonNulls.firstOrNull ?? candidates.firstOrNull;
  }

  Timer? _pendingSave;

  // Snapshot at most once per second during a held walk, and immediately on
  // release. The campaign store serializes these with discoveries and exits.
  void _remember() {
    s.sideX = x;
    s.facing = facing;
    _pendingSave ??= Timer(const Duration(seconds: 1), _flush);
  }

  void _flush() {
    if (_pendingSave != null) {
      _pendingSave!.cancel();
      _pendingSave = null;
      widget.savePosition();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _follow(null);
    } else if (!_entrancePlayed && !_revisiting) {
      final _WitnessWalk? walk = _WitnessWalk.entrance(room, s.seen);
      // A checkpoint beside a witness must resume within speaking distance.
      if (walk != null && (walk.end - x).abs() > reach + 16) {
        _follow(walk);
      }
    }
    _entrancePlayed = true;
    if (room.hides.isNotEmpty) {
      unawaited(precacheImage(AssetImage('assets/exploration/covers/${s.story.id}.png'), context));
    }
    if (!MediaQuery.disableAnimationsOf(context)) {
      unawaited(precacheImage(const AssetImage('assets/exploration/motion/gestures.png'), context));
      for (final String prop in room.backdropsAfter.keys.where(_looseProps.contains)) {
        unawaited(precacheImage(const AssetImage('assets/exploration/motion/pickups.png'), context));
        unawaited(precacheImage(AssetImage(room.image({prop})), context));
      }
    }
    if (MediaQuery.disableAnimationsOf(context) && _gesture.isAnimating) {
      _gesture.value = 1;
    }
    if (MediaQuery.disableAnimationsOf(context) && _coverMotion.isAnimating) {
      _coverMotion.value = hidden == null ? 0 : 1;
    }
    if (!MediaQuery.disableAnimationsOf(context) && banner.status == AnimationStatus.dismissed) {
      banner.forward();
    }
  }

  @override
  void dispose() {
    _pace?.cancel();
    _pendingSave?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    FocusManager.instance.removeEarlyKeyEventHandler(_escape);
    hush?.cancel();
    prowl?.cancel();
    _putAway?.cancel();
    _pageTimer?.cancel();
    if (_speech?.done case final Completer<void> done when !done.isCompleted) {
      done.complete();
    }
    motion.dispose();
    _gesture.dispose();
    _coverMotion.dispose();
    banner.dispose();
    dread.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) {
      _stop();
    }
  }

  @override
  void _stop() {
    _flush();
    held.clear();
    goal = null;
    pending = null;
    crossing = null;
    hideAt = null;
  }

  /// Nothing moves while a panel, a device or a conversation holds the player.
  bool get _calm => (ModalRoute.of(context)?.isCurrent ?? true) && speaking == null && !_busy;

  @override
  void didUpdateWidget(_SideExploration oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!s.chase && prowler.threat != Threat.quiet) {
      _gone(strings.explore.passedBy);
    }
  }

  /// Whether the room is still dark: lamps and the lantern are all there is.
  bool get _dark => room.isDark(s.seen);

  /// Whether the lantern shines: lit, not empty and not smothered in a hiding place.
  bool get _shining => lantern.shining && hidden == null;

  /// Reach of the lantern in room pixels, wavering as the oil runs low.
  double get _halo => _dark && _shining ? lantern.reach(walked) : 0;

  /// The lamp of the room the player stands under, if any.
  StageLight? get _underLamp => room.lampOver(x, s.seen);

  /// Whether a point of the room can be seen.
  bool _lit(double px, double py) => !_dark || room.glows(px, py, s.seen) || Offset(px - x, (py - Stage.floor + 26) * .6).distance < _halo;

  /// Whether the prowler can find the player from afar: in the light, or
  /// carrying a lit lantern through the dark.
  bool get _exposed => hidden == null && (!_dark || _shining || _underLamp != null);

  @override
  bool get _canTravel => !s.chase || prowler.threat == Threat.quiet;

  /// The killer only comes into the rooms of its hunt, and never where a
  /// witness stands.
  // The Prompter is not part of the tale and does not keep its killer away.
  bool get _haunted => s.haunted && !s.place.residents.any((r) => _present(s, r) && !s.story.discoveries[r.action]!.cameo);

  /// Tells the player when [found] wakes the killer or sends it away.
  @override
  void _huntTurned(Discovery found) {
    final Hunt? hunt = s.story.hunt;
    if (!s.chase || hunt == null) {
      return;
    }
    if (found.id == hunt.from && s.hunting) {
      _say(hunt.start, seconds: 7);
      // The killer heard it: in a room it haunts, it comes once that is read.
      _schedule(8);
    } else if (found.id == hunt.until) {
      if (prowler.threat == Threat.quiet) {
        _say(hunt.end, seconds: 7);
      } else {
        _gone(hunt.end, seconds: 7);
      }
    }
  }

  void _tick(Duration elapsed) {
    // Long frames are cut short so a stall never teleports anyone.
    final double dt = math.min(.1, (elapsed - last).inMicroseconds / 1e6);
    last = elapsed;
    if (!mounted) {
      return;
    }
    if (_busy) {
      motion.stop();
      return;
    }
    if (!_calm) {
      // Everything waits behind a panel; the prowler resumes once it closes.
      held.clear();
      motion.stop();
      if (prowler.threat != Threat.quiet) {
        prowl?.cancel();
        prowl = Timer(const Duration(milliseconds: 400), _wake);
      }
      return;
    }
    final bool moved = _walk(dt);
    final bool menaced = !_busy && _prowl(dt);
    final bool burning = _fuel(dt, moved);
    if (moved || menaced || burning) {
      setState(() {});
    }
    if (mounted && held.isEmpty && goal == null && prowler.threat == Threat.quiet && !_refilling) {
      motion.stop();
    }
  }

  bool get _refilling => _dark && _underLamp != null && lantern.oil < 1;

  /// Burns the lantern while walking through the dark and fills it under a
  /// lamp. Returns whether the gauge changed.
  bool _fuel(double dt, bool moved) {
    if (!_dark) {
      return false;
    }
    final double before = lantern.oil;
    if (_underLamp != null) {
      lantern.fill(dt);
    } else if (moved && _shining && (held.isNotEmpty || goal != null) && lantern.burn(dt)) {
      _say(strings.explore.lanternOut);
    }
    return lantern.oil != before;
  }

  void _toggleLamp() {
    setState(lantern.toggle);
    cue('passage');
    if (_shining && hidden == null && held.isEmpty && goal == null && !MediaQuery.disableAnimationsOf(context)) {
      unawaited(_perform(_Gesture.lamp));
    }
  }

  /// Advances the player, then acts on arrival. Returns whether anything changed.
  bool _walk(double dt) {
    final double? target = goal;
    if (held.isEmpty && (target == null || target == x)) {
      if (target != null) {
        _reached();
        return true;
      }
      return false;
    }
    _leaveCover();
    // Keep the walk queued while the knees unfold or the cupboard opens.
    // Footsteps start when the walking sprite is back on the floor.
    if (_coverMotion.status == AnimationStatus.reverse) {
      return false;
    }
    final int direction = held.isNotEmpty ? held.last : (target! - x).sign.toInt();
    final double step = pace * (_running ? 1.32 : 1) * dt;
    double next = x + direction * step;
    if (target != null && held.isEmpty && (target - x).abs() <= step) {
      next = target;
    }
    facing = direction > 0 ? 1 : 3;
    // Openings at either end of the room are crossed by walking on.
    for (final MapEntry<int, StageDoor> e in room.doors.entries) {
      final int outward = room.outward(e.value);
      if (outward != 0 && outward == direction && s.accessible(e.key) && (outward < 0 ? next <= 12 : next >= room.width - 12)) {
        _cross(e.key);
        return true;
      }
    }
    next = room.walkable(next);
    if (next != x) {
      walked += (next - x).abs();
      x = next;
      _remember();
      if (walked ~/ 13 != footfalls) {
        footfalls = walked ~/ 13;
        cue('step-${s.place.surface}-${footfalls % 2}');
      }
    }
    if (target != null && held.isEmpty && x == room.walkable(target)) {
      _reached();
    }
    return true;
  }

  void _reached() {
    final Discovery? action = pending;
    final int? door = crossing;
    final StageSpot? refuge = hideAt;
    _stop();
    if (action != null) {
      _act(action);
    } else if (door != null) {
      _enter(door);
    } else if (refuge != null) {
      _hide(refuge);
    }
  }

  void _go(double target, {Discovery? action, int? door, StageSpot? refuge}) {
    _stop();
    goal = room.walkable(target);
    pending = action;
    crossing = door;
    hideAt = refuge;
    _wake();
  }

  StageSpot? _spotOf(Discovery a) {
    final Resident? person = _residentFor(s.place, a.id);
    if (person == null) {
      return room.spots[a.id];
    }
    final StageSpot? mark = room.residents[person.sprite];
    return mark == null || _witness?.actor != person.sprite ? mark : _witness!.at(mark);
  }

  bool _available(Discovery a) {
    final Resident? person = _residentFor(s.place, a.id);
    return _spotOf(a) != null && (person == null || _present(s, person) && _conversation(s, person).id == a.id);
  }

  /// An object can be found when it is lit, or groped for within arm's reach.
  bool _visible(Discovery a) {
    final StageSpot spot = _spotOf(a)!;
    return _residentFor(s.place, a.id) != null || _lit(spot.x, spot.y) || (spot.x - x).abs() <= reach;
  }

  bool _findable(Discovery a) => _available(a) && _visible(a);

  // Leave the soles clear of clues lying on the ground, and leave room
  // for two people to face one another during a conversation.
  double _standOff(Discovery a, StageSpot spot) {
    if (_residentFor(s.place, a.id) != null) {
      return 16;
    }
    return spot.y >= Stage.floor - 18 ? 10 : 0;
  }

  double _standingPlace(Discovery a, StageSpot spot) {
    // Let an outstretched hand meet the object, without obscuring it.
    final bool handling = !a.finish && !a.escape && !s.seen.contains(a.id) && !MediaQuery.disableAnimationsOf(context);
    final double distance = math.max(_standOff(a, spot), handling ? 10.0 : 0.0);
    return spot.x + (x < spot.x ? -1 : 1) * distance;
  }

  void _approach(Discovery a) {
    final StageSpot? spot = _spotOf(a);
    if (spot == null || !_available(a)) {
      return;
    }
    final double target = _standingPlace(a, spot);
    if ((target - x).abs() < 2) {
      _stop();
      _act(a);
    } else {
      _go(target, action: a);
    }
  }

  /// The closest object, witness or door within reach.
  (Discovery?, int?) _near() {
    Discovery? found;
    double best = reach;
    for (final Discovery a in s.place.actions.where(_findable)) {
      final bool person = _residentFor(s.place, a.id) != null;
      final double d = (_spotOf(a)!.x - x).abs() - (person ? 16 : 0) - (s.seen.contains(a.id) ? 0 : 2);
      if (d < best) {
        best = d;
        found = a;
      }
    }
    int? door;
    double doorBest = reach;
    for (final MapEntry<int, StageDoor> e in room.doors.entries) {
      final double d = (room.inside(e.value) - x).abs();
      if (d < doorBest) {
        doorBest = d;
        door = e.key;
      }
    }
    // A door shares its spot with the lock that keeps it shut: the lock comes first until it gives.
    if (found != null && door != null) {
      return s.seen.contains(found.id) && s.accessible(door) ? (null, door) : (found, null);
    }
    return (found, door);
  }

  StageSpot? _nearHide() => room.hides.where((h) => (h.x - x).abs() <= h.extra / 2 + 4).firstOrNull;

  void _interact() {
    final (Discovery? action, int? door) = _near();
    _stop();
    if (action != null) {
      // Walks beside a witness first rather than talking from inside them.
      _approach(action);
    } else if (door != null) {
      _enter(door);
    } else {
      _observe();
    }
  }

  void _observe() {
    const double neighbourhood = 68;
    final List<Discovery> nearby = s.place.actions.where((a) => _available(a) && (_spotOf(a)!.x - x).abs() <= neighbourhood).toList();
    _nearby(nearby, _approach, visible: _visible);
  }

  Future<void> _perform(_Gesture gesture, {StageDoor? door, String? lifting}) async {
    _stop();
    _playing = gesture;
    _lifting = lifting;
    _opening = door;
    _gesture.duration = Duration(milliseconds: gesture.duration);
    try {
      await _gesture.forward(from: 0).orCancel;
    } on TickerCanceled {
      // Changing accessibility settings can finish an action immediately.
    } finally {
      if (mounted) {
        setState(() {
          _playing = null;
          _lifting = null;
          _opening = null;
        });
        if (held.isNotEmpty || prowler.threat != Threat.quiet || _refilling) {
          _wake();
        }
      }
    }
  }

  @override
  Future<void> _handleProp(Discovery action) {
    final StageSpot spot = room.spots[action.id]!;
    if (action.offerTool || action.id == 'latch') {
      return _perform(_Gesture.unlock);
    }
    if (action.clue) {
      return _perform(_Gesture.startle);
    }
    final _Gesture gesture = spot.y >= Stage.floor - 18
        ? _Gesture.gather
        : spot.y < 60
        ? _Gesture.high
        : _Gesture.reach;
    final bool loose = room.backdropsAfter.containsKey(action.id) && _looseProps.contains(action.id);
    return _perform(gesture, lifting: loose ? action.id : null);
  }

  Future<void> _enter(int destination) async {
    final StageDoor door = room.doors[destination]!;
    final bool openLeaf = door.kind == DoorKind.back && s.accessible(destination) && !MediaQuery.disableAnimationsOf(context);
    if ((room.inside(door) - x).abs() > (openLeaf ? 1 : reach)) {
      _go(room.inside(door), door: destination);
      return;
    }
    if (!s.accessible(destination)) {
      _note(context, s.place.name, strings.explore.locked);
      return;
    }
    if (door.kind == DoorKind.edge) {
      // Keep walking through the opening.
      _go(room.threshold(door, 0));
      held.add(room.outward(door));
      goal = null;
      _wake();
      return;
    }
    if (openLeaf) {
      await _perform(_Gesture.enter, door: door);
      if (!mounted) {
        return;
      }
    }
    _cross(destination);
  }

  void _cross(int destination) {
    _stop();
    final StageRoom next = widget.stage.rooms[destination];
    final StageDoor entrance = next.doors[s.room]!;
    cue('passage');
    s.stand(s.place.world.nearestThreshold(destination, s.cell), atX: x);
    s.cross(
      destination,
      arrivalX: next.inside(entrance),
      arrivalFacing: switch (next.outward(entrance)) {
        -1 => 1,
        1 => 3,
        _ => 0,
      },
    );
  }

  Future<void> _act(Discovery a) async {
    final Resident? person = _residentFor(s.place, a.id);
    if (person != null && !_present(s, person)) {
      return;
    }
    _endSpeech();
    final StageSpot spot = _spotOf(a)!;
    setState(() {
      facing = (spot.x - x).abs() < 3 ? 2 : (spot.x > x ? 1 : 3);
      _leaveCover();
      speaking = person;
    });
    _remember();
    s.stand(s.place.world.targets[a.id]!, atX: x);
    _flush();
    try {
      final bool newDiscovery = !s.seen.contains(a.id);
      await _examine(a, person);
      if (mounted && newDiscovery && s.seen.contains(a.id)) {
        _reactions.add(a.id);
        if (person != null && s.phase == Phase.explore && s.place.actions.contains(a) && !MediaQuery.disableAnimationsOf(context)) {
          final _WitnessWalk? guide = _WitnessWalk.guide(room, a.id, spot.x);
          if (guide != null) {
            _follow(guide);
          }
        }
        // A witness who calls the player over is reached by the ordinary,
        // interruptible walk. They only count as met on arrival, including
        // when a checkpoint is reloaded.
        for (final Resident caller in s.place.residents) {
          if (caller.hailsAfter == a.id && caller.hails(s.seen) && s.present(caller)) {
            _approach(s.story.discoveries[caller.action]!);
            break;
          }
        }
        if (a.item.isNotEmpty && s.crafted.isEmpty && s.story.recipes.any((recipe) => recipe.parts.contains(a.item) && recipe.parts.every(s.bag.contains))) {
          _teachCombination = true;
        }
      }
    } finally {
      if (mounted) {
        setState(() => speaking = null);
      }
    }
  }

  void _hide(StageSpot refuge) {
    if ((refuge.x - x).abs() > refuge.extra / 2 + 4) {
      _go(refuge.x, refuge: refuge);
      return;
    }
    // Unless the prowler watched the player slip in, it has lost the trail.
    _stop();
    final bool seen = prowler.watchHide(x, exposed: _exposed);
    setState(() {
      if (_cover != refuge || _coverMotion.isDismissed) {
        _enterFromRight = x == refuge.x ? facing == 3 : x > refuge.x;
        _coverMotion.value = 0;
      }
      _coverOrigin = x;
      _cover = refuge;
      x = refuge.x;
      hidden = refuge;
      facing = _enterFromRight ? 3 : 1;
      if (MediaQuery.disableAnimationsOf(context)) {
        _coverMotion.value = 1;
      } else {
        _coverMotion.forward();
      }
    });
    _remember();
    _flush();
    _say(seen ? strings.explore.spotted : strings.explore.hidden, keep: prowler.threat != Threat.quiet);
  }

  void _leaveCover({bool retraceStep = false}) {
    if (hidden == null) {
      return;
    }
    // On a held direction, walk on from the prop instead of stepping back
    // towards the approach point first.
    if (retraceStep || _coverMotion.value < 1 / 3) {
      x = _coverOrigin;
    }
    hidden = null;
    if (alarm == strings.explore.hidden) {
      alarm = '';
    }
    if (MediaQuery.disableAnimationsOf(context)) {
      _coverMotion.value = 0;
    } else {
      _coverMotion.reverse();
    }
  }

  void _toggleHide() {
    if (hidden != null) {
      setState(() => _leaveCover(retraceStep: true));
      _remember();
      _flush();
    } else if (_nearHide() case final StageSpot refuge) {
      _hide(refuge);
    }
  }

  void _say(String message, {bool keep = false, int seconds = 4}) {
    hush?.cancel();
    setState(() => alarm = message);
    if (!keep) {
      hush = Timer(Duration(seconds: seconds), () {
        if (mounted) {
          setState(() => alarm = '');
        }
      });
    }
  }

  String get _intruder => room.hides.isEmpty ? strings.explore.prowlerFlee : strings.explore.sideProwler;

  /// Moves the prowler on and turns what it does into sounds and warnings.
  /// Returns whether the scene changed.
  bool _prowl(double dt) {
    if (prowler.threat == Threat.quiet) {
      return false;
    }
    for (final ProwlEvent event in prowler.advance(dt, room, player: x, hidden: hidden != null, exposed: _exposed)) {
      switch (event) {
        case ProwlEvent.footstep:
          cue('step-${s.place.surface}-${prowler.footfall}');
        case ProwlEvent.entered:
          cue('passage');
          _say(prowler.threat == Threat.hunting ? _intruder : strings.explore.hidden, keep: true);
          if (!MediaQuery.disableAnimationsOf(context)) {
            dread.repeat(reverse: true);
          }
        case ProwlEvent.sought:
          _say(_intruder, keep: true);
        case ProwlEvent.left:
          _gone(strings.explore.passedBy);
        case ProwlEvent.caught:
          _caught();
      }
    }
    return true;
  }

  /// Footsteps behind the door farthest from the player.
  void _knock() {
    // Give the player time to reach an open exit even from the far end of a room.
    double escapeTime = 0;
    if (room.hides.isEmpty) {
      double distance = room.width.toDouble();
      for (final MapEntry<int, StageDoor> entry in room.doors.entries) {
        if (s.accessible(entry.key)) {
          distance = math.min(distance, (room.inside(entry.value) - x).abs());
        }
      }
      escapeTime = distance / pace + 1.5;
    }
    prowler.knock(room, x, escapeTime: escapeTime);
    _say(room.hides.isEmpty ? strings.explore.footstepsFlee : strings.explore.footsteps, keep: true);
    _wake();
  }

  void _gone(String message, {int seconds = 4}) {
    prowler.leave();
    _schedule(prowler.rest());
    dread
      ..stop()
      ..value = 0;
    _say(message, seconds: seconds);
  }

  /// Caught in the open: the player comes to away from the prowler's path.
  void _caught() {
    _stop();
    x = prowler.wakeUpPlace(room);
    facing = 0;
    hidden = null;
    _cover = null;
    _coverMotion.reset();
    _remember();
    _flush();
    _gone(strings.explore.caught);
  }

  // Tooltips consume Escape before ordinary shortcuts. Let a single press
  // open the menu while hovering a prop, leaving modal routes in charge when open.
  KeyEventResult _escape(KeyEvent event) {
    if (event is! KeyDownEvent || event.logicalKey != LogicalKeyboardKey.escape || !_calm) {
      return KeyEventResult.ignored;
    }
    Tooltip.dismissAllToolTips();
    unawaited(_menu());
    return KeyEventResult.handled;
  }

  KeyEventResult _key(FocusNode _, KeyEvent event) {
    final LogicalKeyboardKey key = event.logicalKey;
    if (_horizontal[key] case final int direction) {
      if (event is KeyUpEvent) {
        setState(() => held.remove(direction));
        _flush();
      } else if (event is KeyDownEvent && !held.contains(direction)) {
        goal = null;
        pending = null;
        crossing = null;
        hideAt = null;
        held.add(direction);
        if (!_busy) {
          _wake();
        }
      }
      return KeyEventResult.handled;
    }
    if (_busy) {
      return KeyEventResult.handled;
    }
    if (_speech != null && _turnsPage.contains(key)) {
      if (event is KeyDownEvent) {
        _nextPage();
      }
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.keyF || key == LogicalKeyboardKey.keyL) {
      if (event is KeyDownEvent && _dark) {
        _toggleLamp();
      }
      return KeyEventResult.handled;
    }
    final bool up = key == LogicalKeyboardKey.arrowUp || key == LogicalKeyboardKey.keyZ || key == LogicalKeyboardKey.keyW || key == LogicalKeyboardKey.keyE;
    final bool down = key == LogicalKeyboardKey.arrowDown || key == LogicalKeyboardKey.keyS || key == LogicalKeyboardKey.keyH;
    if (!up && !down) {
      return KeyEventResult.ignored;
    }
    if (event is KeyDownEvent) {
      up ? _interact() : _toggleHide();
    }
    return KeyEventResult.handled;
  }

  /// Keys that move a speech on to its next bubble.
  static final Set<LogicalKeyboardKey> _turnsPage = {
    LogicalKeyboardKey.keyE,
    LogicalKeyboardKey.arrowUp,
    LogicalKeyboardKey.enter,
    LogicalKeyboardKey.numpadEnter,
    LogicalKeyboardKey.space,
  };

  static final Map<LogicalKeyboardKey, int> _horizontal = {
    LogicalKeyboardKey.arrowLeft: -1,
    LogicalKeyboardKey.keyA: -1,
    LogicalKeyboardKey.keyQ: -1,
    LogicalKeyboardKey.arrowRight: 1,
    LogicalKeyboardKey.keyD: 1,
  };

  @override
  Widget build(BuildContext context) {
    final bool short = MediaQuery.sizeOf(context).height < 460;
    final (Discovery? closest, int? doorway) = _near();
    final StageSpot? refuge = _nearHide();
    final bool keyboard = _hasKeyboard(context);
    final StageSpot? ticket = room.spots['ticket'];
    final bool teach = s.chapter == 0 && !s.seen.contains('ticket');
    final bool atTicket = ticket != null && (ticket.x - x).abs() <= reach;
    final String lesson = ticket == null
        ? strings.explore.returnForTicket
        : atTicket
        ? (keyboard ? strings.explore.readKeyboard : strings.explore.readTouch)
        : (keyboard ? strings.explore.sideKeyboardHint : strings.explore.sideTouchHint);
    final Resident? caller = teach ? null : s.place.residents.where((r) => r.hails(s.seen) && s.present(r)).firstOrNull;
    final bool walking = held.isNotEmpty || goal != null;
    final List<Discovery> listed = s.place.actions.where(_findable).toList();
    final bool alert = prowler.threat != Threat.quiet;
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.keyI): _bag,
        const SingleActivator(LogicalKeyboardKey.keyJ): _journal,
        const SingleActivator(LogicalKeyboardKey.keyM): _map,
        for (int i = 0; i < math.min(_digitKeys.length, listed.length); i++) SingleActivator(_digitKeys[i]): () => _approach(listed[i]),
      },
      child: Focus(
        autofocus: true,
        onKeyEvent: _key,
        onFocusChange: (focus) {
          if (!focus) {
            _stop();
          }
        },
        child: AbsorbPointer(
          absorbing: _busy,
          child: Stack(
            fit: StackFit.expand,
            children: [
              _SideScene(
                s: s,
                room: room,
                x: _visibleX,
                facing: facing,
                revisiting: _revisiting,
                reactions: _reactions,
                ring: () {
                  if (_calm && !alert) {
                    cue('telephone');
                  }
                },
                gesture: _playing,
                carried: _gesture.value >= .5 ? _lifting : null,
                progress: _gesture.value,
                opening: _opening,
                running: _running,
                inspecting: prowler.inspecting,
                doorPressure: prowler.doorPressure,
                pose: walking && hidden == null ? 6 + (walked ~/ 6) % 4 : -1,
                hidden: hidden,
                hidingFigure: _cover != null && (hidden != null || !_coverMotion.isDismissed)
                    ? _Actor.hiding(
                        s.story.id,
                        widget.stage.hidingPlaces.indexOf(_cover!) * 2 + (_enterFromRight ? 1 : 0),
                        (_coverMotion.value * 6).floor(),
                        rows: widget.stage.hidingPlaces.length * 2,
                      )
                    : null,
                speaking: speaking ?? _speech?.speaker,
                speech: _speech,
                nextPage: _nextPage,
                hail: caller == null ? null : (caller, strings.explore.hail),
                witness: _witness,
                cue: (sound) {
                  if (_calm && !alert) {
                    cue(sound);
                  }
                },
                visible: _findable,
                lit: _lit,
                darkness: _dark ? (halo: _halo, oil: lantern.oil) : null,
                alert: alert,
                numbered: keyboard ? listed : const [],
                prowler: prowler.present ? (Duel.values[s.chapter].prowler, prowler.x, prowler.facing, 6 + (prowler.walked ~/ 6) % 4, _lit(prowler.x, Stage.floor - 26)) : null,
                steps: prowler.threat == Threat.steps ? prowler.lair : null,
                approach: _approach,
                enter: _enter,
                hide: (refuge) => hidden == refuge ? _toggleHide() : _hide(refuge),
                walk: _go,
              ),
              if (prowler.present)
                IgnorePointer(
                  child: AnimatedBuilder(
                    animation: dread,
                    builder: (context, _) => DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          radius: .95,
                          colors: [const Color(0x00600a14), Color.fromRGBO(120, 10, 22, (prowler.threat == Threat.searching ? .14 : .28) + .2 * dread.value)],
                          stops: const [.55, 1],
                        ),
                      ),
                    ),
                  ),
                ),
              _banner(banner, short),
              _hud(
                short: short,
                alarm: alarm,
                // A travel shortcut must never intercept the tap on a bubble.
                pickup: _speech == null ? _pickup : '',
                destination: _destination,
                hint: teach
                    ? lesson
                    : _teachCombination && s.crafted.isEmpty && !_dark
                    ? strings.explore.combineHint
                    : _dark && !short && !lantern.tried && lantern.lit && lantern.oil > .85
                    ? (keyboard ? strings.explore.darkKeyboardHint : strings.explore.darkTouchHint)
                    : '',
                observe: _observe,
                extra: [
                  if (_dark) ...[
                    const SizedBox(width: 6),
                    _Frame(
                      child: _LanternGauge(oil: lantern.oil, lit: lantern.lit, toggle: _toggleLamp),
                    ),
                  ],
                  if (hidden != null || refuge != null) ...[
                    const SizedBox(width: 6),
                    _Frame(
                      child: _Tool(hidden != null ? strings.explore.leaveHiding : strings.explore.hide, hidden != null ? Icons.visibility : Icons.visibility_off_outlined, _toggleHide),
                    ),
                  ],
                ],
                action: closest != null
                    ? (_residentFor(s.place, closest.id) != null ? Icons.chat_bubble_outline : Icons.search, closest.name, _interact)
                    : doorway != null
                    ? (
                        s.accessible(doorway) ? Icons.directions_walk : Icons.lock_outline,
                        s.accessible(doorway) ? s.story.rooms[doorway].name : strings.explore.locked,
                        _interact,
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
