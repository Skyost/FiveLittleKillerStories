part of '../game_app.dart';

/// The room seen from the side: its backdrop, lights, weather, doors,
/// objects, witnesses, the player and the prowler, with a camera that keeps
/// the player in the middle of the screen except near the walls.
class _SideScene extends StatelessWidget {
  const _SideScene({
    required this.s,
    required this.room,
    required this.x,
    required this.facing,
    required this.pose,
    required this.gesture,
    required this.carried,
    required this.revisiting,
    required this.reactions,
    required this.ring,
    required this.cue,
    required this.progress,
    required this.opening,
    required this.running,
    required this.inspecting,
    required this.doorPressure,
    required this.hidden,
    required this.hidingFigure,
    required this.speaking,
    required this.speech,
    required this.nextPage,
    required this.hail,
    required this.witness,
    required this.visible,
    required this.lit,
    required this.darkness,
    required this.alert,
    required this.numbered,
    required this.prowler,
    required this.steps,
    required this.approach,
    required this.enter,
    required this.hide,
    required this.walk,
  });
  final Session s;
  final StageRoom room;
  final double x;
  final int facing;

  /// Frame of the walk cycle, or -1 at rest.
  final int pose;
  final _Gesture? gesture;
  final String? carried;
  final bool revisiting;
  final Set<String> reactions;
  final VoidCallback ring;
  final ValueChanged<String> cue;
  final double progress;
  final StageDoor? opening;
  final bool running;
  final bool inspecting;
  final double doorPressure;
  final StageSpot? hidden;
  final Widget? hidingFigure;
  final Resident? speaking;

  /// Words being said aloud, drawn above the speaker.
  final _Speech? speech;

  /// Moves a speech on to its next bubble.
  final VoidCallback nextPage;

  /// A witness who calls the player over, and what they call out.
  final (Resident, String)? hail;
  final _WitnessWalk? witness;

  /// Whether an object can be seen from where the player stands.
  final bool Function(Discovery) visible;

  /// An unlit object within reach can be felt without revealing its name.
  final bool Function(double, double) lit;

  /// Reach of the lantern and oil left, in a room still dark.
  final ({double halo, double oil})? darkness;

  /// Footsteps or a prowler: every hiding place shows itself.
  final bool alert;

  /// Objects in shortcut order, for the number keys.
  final List<Discovery> numbered;

  /// Sprite, position, facing and frame of the prowler, if it is in the
  /// room, and whether some light falls on it.
  final (String, double, int, int, bool)? prowler;

  /// The door behind which footsteps approach.
  final StageDoor? steps;
  final ValueChanged<Discovery> approach;
  final ValueChanged<int> enter;
  final ValueChanged<StageSpot> hide;
  final ValueChanged<double> walk;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final double scale = math.max(box.maxWidth / room.width, box.maxHeight / Stage.height);
      final double view = box.maxWidth / scale;
      final double camera = (x - view / 2).clamp(0, math.max(0, room.width - view)).toDouble();
      final _Lens lens = _Lens(scale, camera, (box.maxHeight - Stage.height * scale) / 2, viewport: box.biggest);
      final Place place = s.place;
      final bool animate = !MediaQuery.disableAnimationsOf(context);
      // A lock painted on a door shares one hit area and one focus stop with it.
      final Map<int, String> locks = {
        for (final entry in room.doors.entries)
          if (room.spots[s.story.rooms[entry.key].gate]?.x == entry.value.x) entry.key: s.story.rooms[entry.key].gate,
      };

      return ColoredBox(
        color: _backstage,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapUp: (details) => walk(camera + details.localPosition.dx / scale),
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              lens.place(
                0,
                0,
                room.width.toDouble(),
                Stage.height.toDouble(),
                _Art(room.image(carried == null ? s.seen : {...s.seen, carried!}), fit: BoxFit.fill),
                key: const ValueKey('side-backdrop'),
              ),
              Positioned.fill(child: IgnorePointer(child: _Aftermath(this, lens))),
              if (animate) ...[
                if (witness case final _WitnessWalk walk when walk.curtain > 0) _swingDoor(lens, room, s.seen, room.doors[7]!, walk.curtain * .52, key: const ValueKey('closing-flap')),
                if (!alert && hidden == null && const {'forest-trailhead', 'forest-grove', 'radio-booth', 'radio-studio'}.contains(room.backdrop))
                  Positioned.fill(child: IgnorePointer(child: _FootstepEcho(this, lens))),
                if (room.backdrop == 'circus-ring')
                  Positioned.fill(
                    child: IgnorePointer(
                      child: TweenAnimationBuilder<double>(
                        tween: Tween(
                          end: facing == 3
                              ? -1
                              : facing == 1
                              ? 1
                              : 0,
                        ),
                        duration: const Duration(milliseconds: 920),
                        builder: (context, look, _) => CustomPaint(painter: _Audience(lens, x, look)),
                      ),
                    ),
                  ),
                for (final SceneryStrip strip in room.strips)
                  if ((strip.name != 'piano' || !s.seen.contains('piano')) && (strip.name != 'receiver' || s.readyToCall) && strip.active(s.seen, reactions, revisiting: revisiting))
                    lens.place(
                      strip.bounds.left,
                      strip.bounds.top,
                      strip.bounds.width,
                      strip.bounds.height,
                      IgnorePointer(
                        child: _SceneClock(
                          lastTick: strip.lastTick,
                          onTick: strip.name == 'receiver' && strip.bounds.center.dx >= camera && strip.bounds.center.dx <= camera + view
                              ? (tick) {
                                  if (strip.frameAt(tick) == 0) {
                                    ring();
                                  }
                                }
                              : null,
                          builder: (tick) {
                            final int? column = strip.frameAt(tick);
                            return column == null ? const SizedBox.shrink() : _Actor.scenery(strip.name, column, columns: strip.frames);
                          },
                        ),
                      ),
                      key: ValueKey('set-${strip.name}'),
                    ),
                if (_mirrorPanes[room.backdrop] case final List<Rect> panes) Positioned.fill(child: IgnorePointer(child: _MirrorEcho(lens, panes, s.story.id, x, facing, pose, hidden != null))),
              ],
              if (opening case final StageDoor door) _swingDoor(lens, room, s.seen, door, progress),
              Positioned.fill(
                child: IgnorePointer(
                  child: _SceneClock(
                    builder: (tick) => CustomPaint(
                      painter: _Lamps(
                        room,
                        lens,
                        tick,
                        off: {
                          for (final light in room.lights)
                            if (s.seen.contains(light.offAfter)) light,
                        },
                        trembling: steps != null || prowler != null,
                      ),
                    ),
                  ),
                ),
              ),
              // A passing witness stays tappable in front of a hiding place.
              for (final StageSpot refuge in room.hides) _refuge(lens, refuge),
              Positioned.fill(
                child: _SceneClock(
                  builder: (tick) => Stack(
                    clipBehavior: Clip.none,
                    children: [
                      for (final Resident person in place.residents.where((r) => _present(s, r) && room.residents.containsKey(r.sprite))) _witness(lens, person, room.residents[person.sprite]!, tick),
                      if (hidingFigure case final Widget figure)
                        lens.place(x - 24, Stage.floor - 45, 48, 48, IgnorePointer(child: figure), key: const ValueKey('side-player'))
                      else
                        _player(lens, tick, animate),
                      if (carried case final String prop) _inHand(lens, prop, gesture!.frame(progress), x, facing),
                      if (prowler case (final String sprite, final double at, final int heading, final int frame, _))
                        lens.figure(
                          at,
                          IgnorePointer(child: _ProwlerFigure(sprite, heading, frame, inspecting: inspecting && animate)),
                          key: const ValueKey('side-prowler'),
                        ),
                    ],
                  ),
                ),
              ),
              if (witness?.speaker case final String speaker when speaking == null && speech == null && !alert)
                Positioned.fill(
                  child: IgnorePointer(
                    child: _Overheard(
                      place.residents.firstWhere((r) => r.sprite == speaker).name,
                      speaker == 'blanc' ? strings.staging.denial : strings.staging.question,
                      lens,
                      speaker == 'blanc' ? witness!.x : room.residents[speaker]!.x,
                    ),
                  ),
                ),
              if (hail case (final Resident caller, final String call) when speech == null && !alert && room.residents.containsKey(caller.sprite))
                Positioned.fill(child: IgnorePointer(child: _Overheard(caller.name, call, lens, room.residents[caller.sprite]!.x))),
              if (darkness case (:final double halo, oil: _))
                Positioned.fill(
                  child: IgnorePointer(
                    child: _SceneClock(
                      builder: (tick) => CustomPaint(
                        key: const ValueKey('side-darkness'),
                        painter: _Darkness(room, lens, tick, x, halo),
                      ),
                    ),
                  ),
                ),
              // Out of every light, the prowler is a shape one can barely make out.
              if ((darkness, prowler) case (_?, (final String sprite, final double at, final int heading, final int frame, false)))
                lens.figure(
                  at,
                  IgnorePointer(child: _ProwlerFigure(sprite, heading, frame, unseen: true, inspecting: inspecting && animate)),
                  key: const ValueKey('side-prowler-unseen'),
                ),
              if (room.ambience.isNotEmpty)
                Positioned.fill(
                  child: IgnorePointer(
                    child: _SceneClock(builder: (tick) => CustomPaint(painter: _Ambience(room, lens, tick, room.lightsOn(s.seen).toList()))),
                  ),
                ),
              if (animate && room.backdrop == 'noir-office' && reactions.contains('phone')) Positioned.fill(child: IgnorePointer(child: _Dispatch(cue))),
              for (final MapEntry<int, StageDoor> e in room.doors.entries) _door(lens, e.key, e.value, locks[e.key]),
              for (final Discovery a in place.actions.where((a) => _residentFor(place, a.id) == null && room.spots.containsKey(a.id) && !locks.containsValue(a.id) && visible(a))) ...[
                _spot(lens, a, room.spots[a.id]!),
                if (room.spots[a.id]!.reflection case final Rect reflection)
                  lens.place(
                    reflection.left,
                    reflection.top,
                    reflection.width,
                    reflection.height,
                    ExcludeFocus(child: ExcludeSemantics(child: _SceneTarget(_caption(a, room.spots[a.id]!), () => approach(a)))),
                  ),
              ],
              Positioned.fill(
                child: IgnorePointer(
                  child: _SceneClock(builder: (tick) => CustomPaint(painter: _SideWeather(room, lens, tick, steps, animate ? doorPressure : 0))),
                ),
              ),
              if (speech case final _Speech words)
                Positioned.fill(
                  child: _Bubble(
                    key: ValueKey('speech-${words.page}'),
                    name: words.name,
                    text: words.current,
                    more: words.more,
                    next: nextPage,
                    anchor: words.at == null ? lens.at(_speakerX(words.speaker), _Bubble.head) : lens.at(words.at!.dx, words.at!.dy),
                  ),
                ),
            ],
          ),
        ),
      );
    },
  );

  /// Where the speaker stands: the hero, or a witness who may be walking.
  double _speakerX(Resident? speaker) {
    if (speaker == null) {
      return x;
    }
    if (witness case final _WitnessWalk walk when walk.actor == speaker.sprite) {
      return walk.x;
    }
    return room.residents[speaker.sprite]?.x ?? x;
  }

  Widget _player(_Lens lens, int tick, bool animate) {
    const Key player = ValueKey('side-player');
    final bool litLamp = (darkness?.halo ?? 0) > 0;
    final bool left = facing == 3;
    if (gesture == _Gesture.enter) {
      final double step = ((progress - .32) / .68).clamp(0, 1);
      return lens.place(
        x - 16 + 3 * step,
        Stage.floor - 45 + step * 3,
        32 - step * 6,
        48 - step * 9,
        IgnorePointer(
          child: Opacity(opacity: (1 - (step - .55) * 2.3).clamp(0, 1), child: _Actor.side(s.story.id, 2, 6 + (step * 4).floor() % 4)),
        ),
        key: player,
      );
    }
    if (gesture == _Gesture.startle && progress > .62) {
      final int away = left ? 1 : 3;
      return lens.figure(x + (left ? 1 : -1) * 4 * (1 - _part(progress, .62, 1)), IgnorePointer(child: _Actor.side(s.story.id, progress < .78 ? 0 : away, progress < .73 ? 1 : 0)), key: player);
    }
    final int? frame = gesture?.frame(progress) ?? (animate && pose >= 6 && running ? 11 + pose - 6 : null);
    if (frame != null) {
      final double shift = gesture == _Gesture.startle ? (left ? 1 : -1) * (4 * math.sin(progress * math.pi)).roundToDouble() : 0;
      return lens.place(
        x - 24 + shift,
        Stage.floor - 45,
        48,
        48,
        IgnorePointer(
          child: Stack(
            fit: StackFit.expand,
            children: [
              Transform.flip(flipX: left, child: _Actor.gesture(s.chapter, frame)),
              if (gesture == null)
                FractionallySizedBox(
                  widthFactor: 2 / 3,
                  child: CustomPaint(painter: _BreathAndLamp(tick, facing, pose, lamp: litLamp, breath: true)),
                ),
            ],
          ),
        ),
        key: player,
      );
    }
    if (pose < 0 && animate && !alert && speaking == null && !litLamp) {
      return lens.place(x - 24, Stage.floor - 45, 48, 48, IgnorePointer(child: _RestingActor(s.chapter, facing)), key: player);
    }
    final int rest = tick % 37 == 0 && tick > 0 ? 1 : (tick ~/ (alert ? 2 : 5) % 3 == 0 ? 2 : 0);
    return lens.figure(
      x,
      IgnorePointer(
        child: Stack(
          fit: StackFit.expand,
          children: [
            _Actor.side(s.story.id, facing, pose >= 0 ? pose : rest),
            if (litLamp || alert && animate)
              CustomPaint(
                painter: _BreathAndLamp(tick, facing, pose, lamp: litLamp, breath: alert && animate),
              ),
          ],
        ),
      ),
      key: player,
    );
  }

  Widget _door(_Lens lens, int destination, StageDoor door, String? lock) {
    final bool open = s.accessible(destination);
    final String name = s.story.rooms[destination].name;
    final bool edge = door.kind == DoorKind.edge;
    final int outward = room.outward(door);
    final double left = switch (outward) {
      -1 => 0,
      1 => room.width - 22.0,
      _ => door.x - 14,
    };
    Rect hit = Rect.fromLTWH(left, edge ? 60 : 56, edge ? 22 : 28, Stage.floor - (edge ? 60 : 56));
    if (lock != null) {
      final StageSpot spot = room.spots[lock]!;
      hit = hit.expandToInclude(spot.hitBox);
      final Discovery action = s.story.discoveries[lock]!;
      if (!open && visible(action)) {
        return _spot(lens, action, spot, area: hit);
      }
    }
    final int direction = switch (door.kind) {
      DoorKind.back || DoorKind.up => 2,
      DoorKind.down => 0,
      DoorKind.edge => outward < 0 ? 3 : 1,
    };
    return lens.place(
      hit.left,
      hit.top,
      hit.width,
      hit.height,
      _SceneTarget(
        open ? strings.explore.passage(destination: name) : strings.explore.locked,
        () => enter(destination),
        child: open
            ? Align(
                alignment: edge ? Alignment.center : (door.kind == DoorKind.down ? const Alignment(0, .7) : Alignment.topCenter),
                child: FractionallySizedBox(
                  widthFactor: edge ? .45 : .3,
                  heightFactor: edge ? .16 : .14,
                  child: CustomPaint(painter: _PassageMarker(direction)),
                ),
              )
            : null,
      ),
    );
  }

  /// A hiding place: its hit area, and corner marks that appear when the
  /// player comes near during a hunt or when someone is coming.
  Widget _refuge(_Lens lens, StageSpot refuge) {
    final bool shown = (alert || s.haunted && (refuge.x - x).abs() < 64) && hidden != refuge;
    return lens.place(
      refuge.x - refuge.extra / 2,
      Stage.floor - 34,
      refuge.extra.toDouble(),
      36,
      _SceneTarget(
        hidden == refuge ? strings.explore.leaveHiding : strings.explore.hide,
        () => hide(refuge),
        child: shown ? _SceneClock(builder: (tick) => CustomPaint(painter: _HideMark(alert ? .55 + .45 * math.sin(tick * .35).abs() : .55))) : null,
      ),
    );
  }

  String _caption(Discovery action, StageSpot spot) => '${lit(spot.x, spot.y) ? action.target : strings.explore.inTheDark}\n${strings.guide.inspectTitle}';

  Widget _spot(_Lens lens, Discovery a, StageSpot spot, {Rect? area}) {
    final int index = numbered.indexOf(a);
    final bool loose = room.backdrop == 'noir-office' && a.id == 'class' && s.seen.contains('clip');
    final Rect hit = loose ? spot.hitBox.expandToInclude(const Rect.fromLTRB(157, 61, 187, 82)) : area ?? spot.hitBox;
    return lens.place(
      hit.left,
      hit.top,
      hit.width,
      hit.height,
      _SceneTarget(
        _caption(a, spot),
        () => approach(a),
        child: s.markers
            ? Stack(
                children: [
                  Positioned(
                    left: (spot.x - 3 - hit.left) * lens.scale,
                    top: (spot.y - 3 - hit.top) * lens.scale,
                    width: 6 * lens.scale,
                    height: 6 * lens.scale,
                    child: _Hotspot(seen: s.seen.contains(a.id), number: index >= 0 && index < _digitKeys.length ? index + 1 : null),
                  ),
                ],
              )
            : null,
      ),
      key: ValueKey('side-object-${a.id}'),
    );
  }

  Widget _witness(_Lens lens, Resident person, StageSpot spot, int tick) {
    final _WitnessWalk? route = witness?.actor == person.sprite ? witness : null;
    final double feet = route?.x ?? spot.x;
    final bool chatting = speaking == null && witness?.speaker == person.sprite;
    final bool talking = speaking == person || chatting;
    final bool attentive = !chatting && (talking || (x - feet).abs() < 48 || route?.escort == true);
    final Discovery action = _conversation(s, person);
    final int worker = const ['prompter', 'seam', 'rose', 'lieutenant'].indexOf(person.sprite);
    final int beat = (tick + person.poseOffset) % (worker == 1 ? 14 : 54);
    final bool working = tick > 0 && worker >= 0 && beat < 10 && !attentive && !chatting;
    final bool evasive = tick > 0 && person.sprite == 'blanc' && talking && tick % 24 < 11;
    final bool pacing = const {'lieutenant', 'usher', 'driver', 'rose'}.contains(person.sprite) && route == null && witness?.speaker == null;
    final int step = (tick + person.poseOffset) % 76;
    final double distance = (x - feet).abs();
    final bool moving = pacing && !talking && tick > 0 && step < 16 && distance > 36;
    final bool guiding = route?.moving == true && speaking == null;
    final double stroll = moving ? math.min(step, 16 - step) * 1.5 * _part(distance, 36, 68) : 0;
    final int direction = guiding
        ? route!.direction
        : evasive
        ? 2
        : attentive
        ? (x > feet ? 1 : 3)
        : moving
        ? (step < 8 ? 1 : 3)
        : spot.extra;
    final int pose = guiding
        ? 6 + route!.stride % 4
        : moving
        ? 6 + (step ~/ 2) % 4
        : _expression(tick, person.poseOffset, speaking: talking);
    // The dots promise words; once they are said, the speech bubble takes over.
    final bool bubble = (talking || !s.seen.contains(action.id)) && speech?.speaker != person;
    // Keep the bubble and the person in one pointer and keyboard target.
    final double headroom = bubble ? 9 : 0;
    return lens.place(
      feet - 16 + stroll,
      Stage.floor - 45 - headroom,
      32,
      48 + headroom,
      _SceneTarget(
        '${person.name}\n${strings.explore.speak}',
        () => approach(action),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              top: headroom * lens.scale,
              child: working && !moving && !guiding
                  ? OverflowBox(
                      maxWidth: 48 * lens.scale,
                      minWidth: 48 * lens.scale,
                      child: Transform.flip(flipX: direction == 3, child: _Actor.work(worker, _idleArc[beat])),
                    )
                  : _Actor.side(person.sprite, direction, pose),
            ),
            if (speaking == person && person.sprite == 'blanc' && tick % 24 < 10)
              Positioned(
                left: (14 + tick % 24 * .65) * lens.scale,
                top: (headroom + 20 + tick % 24) * lens.scale,
                width: 7 * lens.scale,
                height: 7 * lens.scale,
                child: _Art(itemIcon('cutOutFace')),
              ),
            if (bubble) Positioned(left: 18 * lens.scale, top: 0, width: 9 * lens.scale, height: 7 * lens.scale, child: const _SpeechMark()),
          ],
        ),
      ),
      key: ValueKey('side-witness-${person.sprite}'),
    );
  }
}

/// Converts room pixels to screen pixels for one frame of the camera.
class _Lens {
  const _Lens(this.scale, this.camera, this.top, {this.viewport});

  final Size? viewport;

  /// Screen pixels per room pixel.
  final double scale;

  /// Room pixel at the left edge of the screen.
  final double camera;

  /// Screen row of the top of the room, negative when it overflows.
  final double top;

  Offset at(double x, double y) => Offset((x - camera) * scale, top + y * scale);

  Widget place(double x, double y, double width, double height, Widget child, {Key? key}) {
    final Rect bounds = at(x, y) & Size(width * scale, height * scale);
    // The camera clips the room. Keep targets beyond its edges out of Tab order.
    final Widget content = child is _SceneTarget && viewport != null ? ExcludeFocus(excluding: !bounds.overlaps(Offset.zero & viewport!), child: child) : child;
    return Positioned.fromRect(key: key, rect: bounds, child: content);
  }

  /// A 32 × 48 figure whose soles touch the floor at [x].
  Widget figure(double x, Widget child, {Key? key}) => place(x - 16, Stage.floor - 45, 32, 48, child, key: key);
}

/// Pools of light around lamps and windows, trembling when someone comes.
class _Lamps extends CustomPainter {
  const _Lamps(this.room, this.lens, this.tick, {required this.trembling, this.off = const {}});
  final Set<StageLight> off;
  final StageRoom room;
  final _Lens lens;
  final int tick;
  final bool trembling;

  @override
  void paint(Canvas canvas, Size size) {
    for (final (int i, StageLight light) in room.lights.indexed) {
      if (off.contains(light)) {
        continue;
      }
      final double flicker = trembling ? (((tick + i * 3) * 7919) % 5 == 0 ? .25 : .85 + .15 * math.sin(tick * 1.7 + i)) : .92 + .08 * math.sin(tick * .4 + i * 2);
      final Color tint = switch (light.tint) {
        'cold' => _moonLight,
        'red' => _safeLight,
        _ => _lampLight,
      };
      final double strength = switch (light.tint) {
        'cold' => .10,
        'red' => .26,
        _ => .22,
      };
      final Offset centre = lens.at(light.x, light.y);
      final double radius = light.radius * lens.scale;
      canvas.drawCircle(
        centre,
        radius,
        Paint()
          ..blendMode = BlendMode.plus
          ..shader = RadialGradient(
            colors: [
              tint.withValues(alpha: strength * flicker),
              tint.withValues(alpha: 0),
            ],
          ).createShader(Rect.fromCircle(center: centre, radius: radius)),
      );
    }
  }

  @override
  bool shouldRepaint(_Lamps old) =>
      room != old.room || lens.top != old.lens.top || !setEquals(off, old.off) || tick != old.tick || trembling != old.trembling || lens.camera != old.lens.camera || lens.scale != old.lens.scale;
}

/// The small lives of a room: dust and moths in the lamplight, leaves and
/// fireflies outdoors, drips, sparks, confetti, stars, birds and lightning.
/// Everything is drawn on the backdrop's pixel grid.
class _Ambience extends CustomPainter {
  const _Ambience(this.room, this.lens, this.tick, this.lights);
  final StageRoom room;
  final _Lens lens;
  final int tick;

  /// The lamps still glowing, which dust, moths and sparks gather around.
  final List<StageLight> lights;

  static const List<Color> _confetti = [Color(0xffd9443a), Color(0xffe8c35a), Color(0xfff0e6d2), Color(0xff6aa0d8)];
  static const List<Color> _leaves = [Color(0xffb0642c), Color(0xff8a7a3a), Color(0xffc4893a)];

  @override
  void paint(Canvas canvas, Size size) {
    final double u = lens.scale;
    final double t = tick / 8;
    final Paint ink = Paint()..isAntiAlias = false;
    void dot(double x, double y, double w, double h, Color color) {
      final Offset at = lens.at(x.roundToDouble(), y.roundToDouble());
      canvas.drawRect(Rect.fromLTWH(at.dx, at.dy, w * u, h * u), ink..color = color);
    }

    Color tint(StageLight light) => switch (light.tint) {
      'cold' => _moonLight,
      'red' => _safeLight,
      _ => _lampLight,
    };
    final double width = room.width.toDouble();
    final Set<String> kinds = room.ambience;

    if (kinds.contains('stars')) {
      for (int i = 0; i < 16; i++) {
        final double shine = math.sin(t * (.7 + i % 4 * .3) + i * 1.9);
        if (shine > .3) {
          dot((i * 97 + 23) % width, 3 + (i * 7) % 24, 1, 1, _paper.withValues(alpha: .25 + .5 * (shine - .3)));
        }
      }
      // Now and then a shooting star.
      final int fall = tick % 190;
      if (fall < 6) {
        final double start = (tick ~/ 190 * 131) % (width - 60) + 40;
        for (int k = 0; k < 4; k++) {
          dot(start + fall * 7 - k * 2, 6.0 + fall * 2 - k, 1, 1, _paper.withValues(alpha: (1 - k / 4) * (1 - fall / 6)));
        }
      }
    }
    if (kinds.contains('motes')) {
      for (final (int l, StageLight light) in lights.indexed) {
        for (int i = 0; i < 7; i++) {
          final double r = light.radius;
          final double dx = math.sin(t * .23 + i * 1.7 + l) * r * .55;
          final double dy = (t * 2.2 + i * r / 7) % (r * 1.2) - r * .5;
          final double near = 1 - Offset(dx, dy * 1.6).distance / r;
          if (near > 0) {
            dot(light.x + dx, light.y + dy, 1, 1, tint(light).withValues(alpha: .65 * near * (.6 + .4 * math.sin(t * 3 + i))));
          }
        }
      }
    }
    if (kinds.contains('moths') && lights.isNotEmpty) {
      final StageLight lamp = lights.first;
      for (int i = 0; i < 2; i++) {
        final double a = t * (2.4 + i * .7) + i * math.pi;
        final bool open = (tick + i).isEven;
        dot(lamp.x + math.cos(a) * (7 + 3 * math.sin(t * 1.3 + i)), lamp.y - 4 + math.sin(a * 1.6) * 5, open ? 2 : 1, open ? 1 : 2, const Color(0xffe2d8bf));
      }
    }
    if (kinds.contains('sparks')) {
      for (final (int l, StageLight light) in lights.indexed) {
        final int beat = (tick + l * 11) % 31;
        if (beat > 2) {
          continue;
        }
        // A short crackle that jumps sideways in three steps.
        final int seed = (tick + l * 11) ~/ 31;
        double x = light.x + (seed * 7 % 9 - 4) * light.radius * .08;
        double y = light.y - light.radius * .2;
        for (int k = 0; k < 4; k++) {
          dot(x, y, 1, 1, Color.lerp(const Color(0xffe6f4ff), _moonLight, k / 4)!.withValues(alpha: 1 - beat / 3));
          x += (seed + k).isEven ? 1 : -1;
          y += 1 + (seed + k) % 2;
        }
      }
    }
    if (kinds.contains('drips')) {
      for (int i = 0; i < 2; i++) {
        final double x = width * (.31 + i * .41);
        final int beat = (tick + i * 23) % 47;
        if (beat < 30) {
          // A drop swells under the ceiling.
          dot(x, 33, 1, beat > 15 ? 2 : 1, _mist.withValues(alpha: .55));
        } else if (beat < 41) {
          final double s = (beat - 30) / 11;
          dot(x, 33 + s * s * (Stage.floor - 33), 1, 2, _mist.withValues(alpha: .7));
        } else {
          final double spread = (beat - 41).toDouble();
          dot(x - 1 - spread, Stage.floor - 1 - (spread > 2 ? 0 : 1), 1, 1, _mist.withValues(alpha: .6 - spread * .1));
          dot(x + 1 + spread, Stage.floor - 1 - (spread > 2 ? 0 : 1), 1, 1, _mist.withValues(alpha: .6 - spread * .1));
        }
      }
    }
    if (kinds.contains('leaves')) {
      for (int i = 0; i < 11; i++) {
        final double x = (i * 83 + tick * (.5 + i % 3 * .2) + math.sin(t * .8 + i) * 6) % (width + 20) - 10;
        final double y = (i * 29 + tick * (.45 + i % 2 * .2)) % (Stage.floor + 12) - 10;
        final bool flat = (tick ~/ 3 + i).isEven;
        dot(x, y, flat ? 2 : 1, flat ? 1 : 2, _leaves[i % _leaves.length]);
      }
    }
    if (kinds.contains('fireflies')) {
      for (int i = 0; i < 9; i++) {
        final double glow = math.sin(t * (.8 + i % 3 * .3) + i * 2.1);
        if (glow < .25) {
          continue;
        }
        final double x = (i * 67 + 30) % width + math.sin(t * .37 + i) * 16;
        final double y = 72 + (i * 13) % 30 + math.sin(t * .52 + i * 2) * 7;
        dot(x - 1, y - 1, 3, 3, const Color(0xffc4f078).withValues(alpha: .2 * glow));
        dot(x, y, 1, 1, const Color(0xffe2ff96).withValues(alpha: .9 * glow));
      }
    }
    if (kinds.contains('confetti') || kinds.contains('petals')) {
      final bool petals = kinds.contains('petals');
      for (int i = 0; i < (petals ? 14 : 22); i++) {
        final double x = (i * 71 + math.sin(t * .9 + i) * 9 + tick * .2) % width;
        final double y = (i * 37 + tick * (.35 + i % 3 * .12)) % (Stage.floor + 8) - 8;
        final bool edge = (tick ~/ 2 + i) % 3 == 0;
        final Color color = petals ? (i.isEven ? const Color(0xffc8324a) : const Color(0xffe07a8c)) : _confetti[i % _confetti.length];
        dot(x, y, edge ? 1 : 2, edge ? 2 : 1, color.withValues(alpha: .85));
      }
    }
    if (kinds.contains('birds')) {
      for (int i = 0; i < 3; i++) {
        final double x = (tick * .9 + i * 31) % (width + 80) - 40;
        final double y = 22 + i * 6 + math.sin(t + i) * 2;
        final bool up = (tick + i) % 4 < 2;
        const Color bird = Color(0xff2a2024);
        dot(x - 2, y + (up ? -1 : 1), 2, 1, bird);
        dot(x, y, 1, 1, bird);
        dot(x + 1, y + (up ? -1 : 1), 2, 1, bird);
      }
    }
    if (kinds.contains('lightning')) {
      final int beat = (tick + 94) % 137;
      if (beat == 0 || beat == 3) {
        canvas.drawRect(Offset.zero & size, Paint()..color = _mist.withValues(alpha: beat == 0 ? .28 : .16));
      }
    }
  }

  @override
  bool shouldRepaint(_Ambience old) =>
      tick != old.tick || room != old.room || lens.camera != old.lens.camera || lens.scale != old.lens.scale || lens.top != old.lens.top || !listEquals(lights, old.lights);
}

/// Rain outside, and the visual twin of approaching footsteps: dust shaken
/// from the ceiling and a light flickering under the door.
class _SideWeather extends CustomPainter {
  const _SideWeather(this.room, this.lens, this.tick, this.steps, this.pressure);
  final double pressure;
  final StageRoom room;
  final _Lens lens;
  final int tick;
  final StageDoor? steps;

  @override
  void paint(Canvas canvas, Size size) {
    final double u = lens.scale;
    if (room.weather == 'rain' || room.weather == 'spray') {
      final bool spray = room.weather == 'spray';
      final Paint drop = Paint()
        ..color = _rain
        ..strokeWidth = math.max(1, u * .6);
      for (int i = 0; i < (spray ? 34 : 70); i++) {
        final double rx = (i * 97.3 + tick * (spray ? 4.6 : 2.1)) % (room.width + 20) - 10;
        final double ry = (i * 41.7 + tick * (spray ? 8 : 11)) % (Stage.floor + 6);
        final Offset start = lens.at(rx, ry);
        canvas.drawLine(start, start + Offset((spray ? -4 : -1.2) * u, (spray ? 3 : 5) * u), drop);
      }
    }
    if (room.weather == 'fog' || room.weather == 'spray') {
      // Banks of mist drifting along the floor at two speeds.
      for (int band = 0; band < 3; band++) {
        final double y = Stage.floor - 34 + band * 13;
        final double drift = (tick * (.35 + band * .2) + band * 90) % 160;
        for (double bx = -160 + drift; bx < room.width + 160; bx += 160) {
          final Rect bank = Rect.fromPoints(lens.at(bx, y), lens.at(bx + 120, y + 16));
          canvas.drawOval(
            bank,
            Paint()
              ..color = _mist.withValues(alpha: .09 - band * .02)
              ..maskFilter = MaskFilter.blur(BlurStyle.normal, 5 * u),
          );
        }
      }
    }
    if (room.weather == 'ash') {
      // Ash drifting down from the dead fire, and a few sparks rising.
      for (int i = 0; i < 40; i++) {
        final double ax = (i * 61.9 + math.sin((tick + i * 7) * .08) * 12 + tick * .3) % room.width;
        final double ay = (i * 37.3 + tick * .9) % Stage.floor;
        canvas.drawRect(Rect.fromLTWH(lens.at(ax, ay).dx, lens.at(ax, ay).dy, u, u), Paint()..color = _mist.withValues(alpha: .55));
      }
      for (int i = 0; i < 6; i++) {
        final double rise = (tick * 1.3 + i * 23) % 70;
        final Offset ember = lens.at(220 + i * 4 + math.sin((tick + i * 11) * .2) * 6, Stage.floor - 6 - rise);
        canvas.drawRect(Rect.fromLTWH(ember.dx, ember.dy, u, u), Paint()..color = _lampLight.withValues(alpha: 1 - rise / 70));
      }
    }
    final StageDoor? door = steps;
    if (door == null) {
      return;
    }
    final double centre = room.threshold(door, 10);
    // Carry the footfalls to the edge of a narrow view when the door is off screen.
    final double source = lens.at(centre, 0).dx;
    if (source < 0 || source > size.width) {
      final Alignment side = source < 0 ? Alignment.centerLeft : Alignment.centerRight;
      final Rect bounds = Offset.zero & size;
      final Gradient warning = LinearGradient(
        begin: side,
        end: -side,
        colors: [
          _blood.withValues(alpha: .18 + .09 * math.cos(tick * math.pi * .4)),
          _blood.withValues(alpha: 0),
        ],
        stops: const [0, .18],
      );
      canvas.drawRect(bounds, Paint()..shader = warning.createShader(bounds));
    }
    final Paint dust = Paint()..color = _quiet.withValues(alpha: .7);
    for (int i = 0; i < 9; i++) {
      final double fall = (tick * 1.6 + i * 9) % 50;
      final double dx = centre - 18 + (i * 13) % 36 + math.sin((tick + i) * .5);
      canvas.drawRect(Rect.fromLTWH(lens.at(dx, 0).dx, lens.at(0, 32 + fall).dy, u, u), dust);
    }
    if (door.kind != DoorKind.edge) {
      if (pressure > 0 && door.kind == DoorKind.back && !const ['flap', 'velvet', 'arch'].contains(door.style)) {
        final double handleY = door.style == 'hatch'
            ? 93
            : door.style == 'glass'
            ? 95
            : 89;
        final double dip = (pressure * 4).roundToDouble();
        canvas.drawLine(
          lens.at(door.x + 8, handleY),
          lens.at(door.x + 3, handleY + dip),
          Paint()
            ..color = _ink
            ..strokeWidth = 3 * u,
        );
        canvas.drawLine(
          lens.at(door.x + 8, handleY - 1),
          lens.at(door.x + 3, handleY + dip - 1),
          Paint()
            ..color = _lampLight
            ..strokeWidth = u,
        );
      }
      // Light under the door, cut by the shadow of feet that come and go.
      final double feet = (tick % 8) / 8;
      final Paint glow = Paint()..color = _lampLight.withValues(alpha: .75);
      final Offset sill = lens.at(door.x - 9, Stage.floor - 2);
      canvas.drawRect(Rect.fromLTWH(sill.dx, sill.dy, 18 * u, u), glow);
      canvas.drawRect(Rect.fromLTWH(sill.dx + (2 + 10 * feet) * u, sill.dy, 4 * u, u), Paint()..color = _silhouette);
    }
  }

  @override
  bool shouldRepaint(_SideWeather old) => tick != old.tick || pressure != old.pressure || steps != old.steps || lens.camera != old.lens.camera || lens.scale != old.lens.scale;
}

/// The dark of an unlit room, with holes for its lamps and the lantern.
class _Darkness extends CustomPainter {
  const _Darkness(this.room, this.lens, this.tick, this.x, this.halo);
  final StageRoom room;
  final _Lens lens;
  final int tick;

  /// Feet of the player.
  final double x;

  /// Reach of the lantern, or zero when it is out.
  final double halo;

  @override
  void paint(Canvas canvas, Size size) {
    final double u = lens.scale;
    canvas.saveLayer(Offset.zero & size, Paint());
    canvas.drawRect(Offset.zero & size, Paint()..color = _unlit);
    // A solid oval softened by a blur: gradients under dstOut are not drawn
    // alike by every renderer, a blurred mask is.
    void hole(Offset centre, double radius, double strength) {
      canvas.drawOval(
        Rect.fromCenter(center: centre, width: radius * 1.15, height: radius * 1.15 / .6),
        Paint()
          ..blendMode = BlendMode.dstOut
          ..color = Color.fromRGBO(0, 0, 0, strength)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, radius * .22),
      );
    }

    for (final (int i, StageLight light) in room.lights.indexed) {
      hole(lens.at(light.x, light.y + 10), light.radius * 1.25 * u * (.97 + .03 * math.sin(tick * .5 + i)), .95);
    }
    if (halo > 0) {
      hole(lens.at(x, Stage.floor - 26), halo * u, 1);
    } else {
      // Eyes get used to the dark: the player's own outline stays readable.
      hole(lens.at(x, Stage.floor - 22), 16 * u, .55);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_Darkness old) => tick != old.tick || x != old.x || halo != old.halo || lens.camera != old.lens.camera || lens.scale != old.lens.scale;
}

/// Corner marks around a hiding place.
class _HideMark extends CustomPainter {
  const _HideMark(this.strength);
  final double strength;

  @override
  void paint(Canvas canvas, Size size) {
    final double arm = math.min(size.width, size.height) * .28;
    final Paint pen = Paint()
      ..color = _paper.withValues(alpha: .7 * strength)
      ..style = PaintingStyle.stroke
      ..strokeWidth = math.max(1.5, size.height / 26);
    final double w = size.width;
    final double h = size.height;
    for (final (Offset corner, Offset dx, Offset dy) in [
      (Offset.zero, Offset(arm, 0), Offset(0, arm)),
      (Offset(w, 0), Offset(-arm, 0), Offset(0, arm)),
      (Offset(0, h), Offset(arm, 0), Offset(0, -arm)),
      (Offset(w, h), Offset(-arm, 0), Offset(0, -arm)),
    ]) {
      canvas.drawPath(
        Path()
          ..moveTo((corner + dx).dx, (corner + dx).dy)
          ..lineTo(corner.dx, corner.dy)
          ..lineTo((corner + dy).dx, (corner + dy).dy),
        pen,
      );
    }
  }

  @override
  bool shouldRepaint(_HideMark old) => strength != old.strength;
}

/// The lantern in the corner of the screen: a switch and what is left in it.
class _LanternGauge extends StatelessWidget {
  const _LanternGauge({required this.oil, required this.lit, required this.toggle});
  final double oil;
  final bool lit;
  final VoidCallback toggle;

  @override
  Widget build(BuildContext context) {
    final String label = lit ? strings.explore.lanternOff : strings.explore.lanternOn;
    final String remaining = strings.explore.lanternLeft(percent: (oil * 100).round());
    return Semantics(
      key: const ValueKey('side-lantern'),
      button: true,
      label: label,
      value: remaining,
      child: Tooltip(
        message: '$remaining\n$label',
        excludeFromSemantics: true,
        child: InkWell(
          onTap: toggle,
          customBorder: _bevel,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(6, 6, 8, 6),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(lit && oil > 0 ? Icons.flashlight_on : Icons.flashlight_off, color: lit && oil > 0 ? _lampLight : _quiet),
                const SizedBox(width: 6),
                SizedBox(
                  width: 34,
                  height: 8,
                  child: CustomPaint(painter: _Gauge(oil)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Gauge extends CustomPainter {
  const _Gauge(this.level);
  final double level;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = _backstage);
    canvas.drawRect(Rect.fromLTWH(1, 1, (size.width - 2) * level, size.height - 2), Paint()..color = level < .2 ? _safeLight : _lampLight);
  }

  @override
  bool shouldRepaint(_Gauge old) => level != old.level;
}

/// The prowler as the tale's killer standing against the light: its own
/// clothes, darkened, with a thin pale rim so that it still reads against a
/// dark doorway. Out of every light, only that rim is left to guess at.
class _ProwlerFigure extends StatelessWidget {
  const _ProwlerFigure(this.sprite, this.heading, this.frame, {this.unseen = false, this.inspecting = false});
  final bool inspecting;
  final String sprite;
  final int heading;
  final int frame;

  /// Whether the figure stands in the dark, beyond the lamps and the lantern.
  final bool unseen;

  static const Color _rim = Color(0x40d8d4cc);
  static const Color _dimRim = Color(0x38b8bccb);

  /// Darker by half and slightly cold, as a figure that has the lamp behind it.
  static const ColorFilter _shade = ColorFilter.matrix([.52, 0, 0, 0, 2, 0, .52, 0, 0, 4, 0, 0, .58, 0, 9, 0, 0, 0, 1, 0]);

  /// The voice on channel six has no body, as on its broadcast.
  static const ColorFilter _ghost = ColorFilter.mode(Color(0xff3e5a68), BlendMode.srcATop);

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      // One room pixel: the figure is 32 room pixels wide.
      final double u = box.maxWidth / 32;
      final int pose = inspecting ? 4 : frame;
      Widget cut(Color color) => ColorFiltered(colorFilter: ColorFilter.mode(color, BlendMode.srcATop), child: _Actor.side(sprite, heading, pose));
      return Transform.rotate(
        alignment: Alignment.bottomCenter,
        angle: inspecting ? (heading == 1 ? .17 : -.17) : 0,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            for (final Offset step in const [Offset(-1, 0), Offset(1, 0), Offset(0, -1)]) Transform.translate(offset: step * u, child: cut(unseen ? _dimRim : _rim)),
            if (unseen) cut(_unlit) else ColorFiltered(colorFilter: sprite == 'radio' ? _ghost : _shade, child: _Actor.side(sprite, heading, pose)),
          ],
        ),
      );
    },
  );
}
