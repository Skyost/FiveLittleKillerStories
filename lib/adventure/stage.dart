import 'dart:convert';

import 'package:five_little_killer_stories/adventure/story.dart';
import 'package:flutter/services.dart';

/// Loads the six published room layouts. A missing layout is reported by the
/// asset bundle at startup, before a player can enter that chapter.
Future<Map<String, Stage>> loadStages([AssetBundle? bundle]) async {
  final AssetBundle source = bundle ?? rootBundle;
  final RecordData motion = jsonDecode(await source.loadString('assets/exploration/motion/sets.json')) as RecordData;
  final List<MapEntry<String, Stage>> entries = await Future.wait(
    chapterIds.map((id) async {
      final String raw = await source.loadString('assets/exploration/stages/$id.json');
      return MapEntry(id, Stage(jsonDecode(raw) as RecordData, motion: motion));
    }),
  );
  return Map.fromEntries(entries);
}

/// Where the rooms of one tale place their doors, objects and people when
/// seen from the side. Positions are pixels along the room, from its left.
class Stage {
  /// Reads one room per location of the tale, in the same order.
  Stage(RecordData data, {RecordData motion = const {}}) : rooms = [for (final room in data['rooms'] as List<dynamic>) StageRoom(room as RecordData, motion: motion)];

  /// Rows of every backdrop.
  static const int height = 144;

  /// Row on which every figure stands.
  static const int floor = 112;

  /// The staged rooms, indexed like the tale's locations.
  final List<StageRoom> rooms;

  /// Hiding places in the order their two directional strips are painted.
  late final List<StageSpot> hidingPlaces = [for (final room in rooms) ...room.hides];
}

/// A painted patch of the set. All timing uses the scene clock's eighths of a second.
class SceneryStrip {
  /// Reads a cutout and its cues from the set generator.
  SceneryStrip(RecordData data)
    : name = data['name'] as String,
      bounds = Rect.fromLTWH((data['x'] as num).toDouble(), (data['y'] as num).toDouble(), (data['width'] as num).toDouble(), (data['height'] as num).toDouble()),
      frames = data['frames'] as int,
      _delay = data['delay'] as int? ?? 0,
      _gap = data['gap'] as int? ?? 0,
      _hold = data['hold'] as int? ?? 1,
      _once = data['once'] == true,
      _stay = data['stay'] == true,
      _revisit = data['revisit'] == true,
      trigger = data['trigger'] as String?,
      after = data['after'] as String?,
      until = data['until'] as String?;

  /// Strip file stem, unique across the tales.
  final String name;

  /// Horizontal atlas in the shipped bundle.
  String get asset => 'assets/exploration/motion/$name.png';

  /// Rectangle in the room’s pixel grid.
  final Rect bounds;

  /// Number of cels.
  final int frames;
  final int _delay;
  final int _gap;
  final int _hold;
  final bool _once;
  final bool _stay;
  final bool _revisit;

  /// Stop ticking after the last change for a one-off event.
  int? get lastTick => _once ? _delay + frames * _hold : null;

  /// Play only just after reading this discovery.
  final String? trigger;

  /// Start when this discovery is in the notebook.
  final String? after;

  /// Stop when this discovery is in the notebook.
  final String? until;

  /// Whether this performance belongs to the current visit.
  bool active(Set<String> seen, Set<String> reactions, {required bool revisiting}) =>
      (after == null || seen.contains(after)) &&
      !seen.contains(until) &&
      (trigger == null || reactions.contains(trigger)) &&
      (!_revisit || revisiting) &&
      !(_once && !_revisit && trigger == null && revisiting);

  /// No cel during a rest means the original backdrop shows through.
  int? frameAt(int tick) {
    final int elapsed = tick - _delay;
    if (elapsed < 0) {
      return null;
    }
    final int duration = frames * _hold;
    if (_once && elapsed >= duration) {
      return _stay ? frames - 1 : null;
    }
    final int position = elapsed % (duration + _gap);
    return position < duration ? position ~/ _hold : null;
  }
}

/// How a figure leaves a room through a door.
enum DoorKind {
  /// A door in the back wall, entered by stepping in.
  back,

  /// An opening at the left or right end of the room, crossed by walking on.
  edge,

  /// A flight of stairs going up.
  up,

  /// A flight of stairs going down.
  down,
}

/// One side-view room.
class StageRoom {
  /// Reads the backdrop size and every placement.
  StageRoom(RecordData data, {RecordData motion = const {}})
    : strips = [for (final entry in motion[data['backdrop']] as List<dynamic>? ?? const []) SceneryStrip(entry as RecordData)],
      width = data['width'] as int,
      backdrop = data['backdrop'] as String,
      backdropsAfter = Map<String, String>.from(data['backdropsAfter'] as RecordData? ?? {}),
      spawn = (data['spawn'] as num).toDouble(),
      weather = data['weather'] as String? ?? '',
      ambience = {for (final kind in data['ambience'] as List<dynamic>? ?? []) kind as String},
      dark = data['dark'] as bool? ?? false,
      litBy = data['litBy'] as String? ?? '',
      doors = {
        for (final MapEntry<String, dynamic> e in (data['doors'] as RecordData? ?? {}).entries)
          int.parse(e.key): StageDoor(
            (e.value as RecordData)['x'] as num,
            DoorKind.values.byName((e.value as RecordData)['kind'] as String? ?? 'back'),
            style: (e.value as RecordData)['style'] as String? ?? 'panel',
          ),
      },
      spots = {for (final MapEntry<String, dynamic> e in (data['spots'] as RecordData? ?? {}).entries) e.key: StageSpot(e.value as List<dynamic>)},
      residents = {for (final MapEntry<String, dynamic> e in (data['residents'] as RecordData? ?? {}).entries) e.key: StageSpot(e.value as List<dynamic>)},
      hides = [for (final h in data['hides'] as List<dynamic>? ?? []) StageSpot(h as List<dynamic>)],
      lights = [for (final l in data['lights'] as List<dynamic>? ?? []) StageLight(l as List<dynamic>)];

  /// Animated parts of the illustration, ordered from back to front.
  final List<SceneryStrip> strips;

  /// Pixels from the left wall to the right wall.
  final int width;

  /// Asset painted behind the figures.
  final String backdrop;

  /// Alternate sets keyed by the discovery that changes the room.
  final Map<String, String> backdropsAfter;

  /// The set visible at this point in the investigation.
  String backdropFor(Set<String> seen) => backdropsAfter.entries.where((e) => seen.contains(e.key)).lastOrNull?.value ?? backdrop;

  /// Bundled art for this room, including changes caused by discoveries.
  String image([Set<String> seen = const {}]) => 'assets/exploration/rooms/${backdropFor(seen)}.png';

  /// The way a figure walks to leave through [door]: -1 through an opening
  /// in the left wall, 1 in the right wall, 0 through a back door or stairs.
  int outward(StageDoor door) => door.kind != DoorKind.edge ? 0 : (door.x < width / 2 ? -1 : 1);

  /// The middle of [door], or for an opening at an end of the room the point
  /// [margin] pixels inside its wall, beyond it when negative.
  double threshold(StageDoor door, double margin) => switch (outward(door)) {
    -1 => margin,
    1 => width - margin,
    _ => door.x,
  };

  /// Where a figure stands just inside [door].
  double inside(StageDoor door) => door.x - 18 * outward(door);

  /// [x] kept clear of the walls, where a figure can stand.
  double walkable(double x) => x.clamp(10, width - 10).toDouble();

  /// Whether the room is still dark: lamps and the lantern are all there is.
  bool isDark(Set<String> seen) => dark && (litBy.isEmpty || !seen.contains(litBy));

  /// Lamps and windows still glowing after the discoveries [seen].
  Iterable<StageLight> lightsOn(Set<String> seen) => lights.where((light) => !seen.contains(light.offAfter));

  /// The glowing lamp that a figure standing at [x] is under, if any.
  StageLight? lampOver(double x, Set<String> seen) => lightsOn(seen).where((light) => (light.x - x).abs() < light.radius * .7).firstOrNull;

  /// Whether a lamp lights the point ([x], [y]). Glows are wider than tall.
  bool glows(double x, double y, Set<String> seen) => lightsOn(seen).any((light) => Offset(x - light.x, (y - light.y) * .6).distance < light.radius * .9);

  /// Where a figure appears when it arrives without using a door.
  final double spawn;

  /// What drifts over the room: `rain`, `fog`, `spray`, `ash`, or nothing
  /// when empty or `clear`.
  final String weather;

  /// Small lives of the room drawn over it, from [ambiences].
  final Set<String> ambience;

  /// Every kind of [ambience]: dust in the lamplight, moths around the first
  /// lamp, falling leaves, fireflies, drips from the ceiling, electric sparks
  /// at the lamps, confetti, rose petals, twinkling stars, birds crossing the
  /// sky and lightning.
  static const List<String> ambiences = ['motes', 'moths', 'leaves', 'fireflies', 'drips', 'sparks', 'confetti', 'petals', 'stars', 'birds', 'lightning'];

  /// Whether only lamps and the player's lantern show what the room holds.
  final bool dark;

  /// The discovery that brings the light back, if any.
  final String litBy;

  /// Ways to the neighbouring locations, keyed by their index in the tale.
  final Map<int, StageDoor> doors;

  /// Objects to examine, keyed by the action they open.
  final Map<String, StageSpot> spots;

  /// Witnesses, keyed by their sprite.
  final Map<String, StageSpot> residents;

  /// Places where a figure can hide from the prowler.
  final List<StageSpot> hides;

  /// Lamps and windows that glow in the dark.
  final List<StageLight> lights;
}

/// A door along the floor.
class StageDoor {
  /// Places the door at [x].
  StageDoor(num x, this.kind, {this.style = 'panel'}) : x = x.toDouble();

  /// Middle of the opening.
  final double x;

  /// The painted door, curtain or open arch at this threshold.
  final String style;

  /// How it is crossed.
  final DoorKind kind;
}

/// A place along the floor, with the row of its marker and, for people and
/// hiding places, a facing or a width.
class StageSpot {
  /// Reads a marker, a resident's facing or a refuge's width. Discoveries
  /// may append the four bounds of a large or off-centre illustrated prop.
  StageSpot(List<dynamic> data)
    : x = (data[0] as num).toDouble(),
      y = (data.length > 1 ? data[1] as num : Stage.floor - 40).toDouble(),
      extra = data.length == 3 ? data[2] as int : 0,
      _object = data.length >= 6 ? _bounds(data, 2) : null,
      reflection = data.length == 10 ? _bounds(data, 6) : null;

  static Rect _bounds(List<dynamic> data, int start) => Rect.fromLTRB(
    (data[start] as num).toDouble(),
    (data[start + 1] as num).toDouble(),
    (data[start + 2] as num).toDouble(),
    (data[start + 3] as num).toDouble(),
  );

  /// Optional second touch area for a reflection separated from its object.
  final Rect? reflection;

  final Rect? _object;

  /// Touching either the marker or the painted object opens the discovery.
  Rect get hitBox {
    final Rect target = Rect.fromLTRB(x - 11, y - 9, x + 11, y + 23);
    return _object == null ? target : target.expandToInclude(_object);
  }

  /// Position along the room.
  final double x;

  /// Row of the hotspot marker above the object.
  final double y;

  /// Facing of a resident at rest (1 right, 3 left), or the width of a hiding place.
  final int extra;
}

/// A glow painted over the darkness.
class StageLight {
  /// Reads `[x, y, radius, colour]` where the colour is `warm`, `cold` or `red`.
  StageLight(List<dynamic> data)
    : x = (data[0] as num).toDouble(),
      y = (data[1] as num).toDouble(),
      radius = (data[2] as num).toDouble(),
      tint = data.length > 3 ? data[3] as String : 'warm',
      offAfter = data.length > 4 ? data[4] as String : '';

  /// Discovery that extinguishes this light.
  final String offAfter;

  /// Centre of the glow.
  final double x;

  /// Centre of the glow.
  final double y;

  /// Reach in pixels.
  final double radius;

  /// `warm`, `cold` or `red`.
  final String tint;
}
