import 'dart:convert';

import 'package:five_little_killer_stories/adventure/confrontation.dart';
import 'package:five_little_killer_stories/adventure/story.dart';
import 'package:five_little_killer_stories/adventure/world_map.dart';
import 'package:five_little_killer_stories/i18n/strings.g.dart';
import 'package:flutter/foundation.dart';

/// How certain the player can be of a notebook entry.
enum EvidenceKind {
  /// Direct observations and named testimony.
  fact,

  /// Two accounts that cannot both be true.
  contradiction,

  /// A possibility the player has yet to confirm.
  theory,
}

/// A named observation, retained across chapters without a second save log.
enum Insight {
  /// The player's role at the fire.
  tales,

  /// The fifth name on the class photo.
  photo,

  /// Rose refuses Blanc's demand.
  rose,

  /// Blanc's motive.
  motive,

  /// Freddy remembers four children.
  four(EvidenceKind.contradiction),

  /// Is a child missing from their memories?
  missing(EvidenceKind.theory),

  /// Adrian saw Billy fall.
  fall(EvidenceKind.contradiction),

  /// Did the child in the picture witness the fall?
  witness(EvidenceKind.theory),

  /// The ferrywoman remembers both boys.
  passenger,

  /// Jason forgets one at the fire.
  forgot(EvidenceKind.contradiction),

  /// Rose and Émile protected the boy.
  hidden,

  /// The transmitter shut off before Adrian's turn.
  silence,

  /// The player's voice continues without them.
  borrow(EvidenceKind.contradiction),

  /// The risk of lending Adrian a voice.
  seat(EvidenceKind.theory),

  /// A matching yellow umbrella.
  umbrella,

  /// Red thread in two tales.
  thread,

  /// The Prompter counts the player as well.
  prompter(EvidenceKind.contradiction);

  const Insight([this.kind = EvidenceKind.fact]);

  /// Which page of the notebook carries the entry.
  final EvidenceKind kind;
}

/// Persisted phases. Menus are overlays and never replace the checkpoint.
enum Phase {
  /// A storyteller takes the floor.
  opening,

  /// Free investigation and inventory.
  explore,

  /// The radio cuts back to the listeners at the fire.
  fireside,

  /// The antagonist enters the scene.
  encounter,

  /// The storyteller finishes.
  closing,

  /// Player decides whether to answer Adrian.
  choice,

  /// The radio traps the player; a checkpoint is available.
  trapped,

  /// Final credits and replay.
  survived,
}

/// The listener the player asks about the sound on Adrian's recording.
enum RadioWitness {
  /// Freddy remembers the signal.
  freddy,

  /// Billy remembers who made the last knock.
  billy;

  /// The testimony can also be read later in the journal.
  String get testimony => this == freddy ? strings.broadcast.freddy : strings.broadcast.billy;
}

/// Campaign progress. Inventory is derived from discoveries and combinations.
class Session extends ChangeNotifier {
  /// Starts at the first storyteller.
  Session(this.stories) {
    cell = place.world.spawn;
  }

  /// Authored campaign.
  final List<Story> stories;

  /// Current tale.
  int chapter = 0;

  /// Current walkable tile and sprite orientation.
  int cell = 0;

  /// Facing, ordered south, east, north and west.
  int facing = 0;

  /// Horizontal position on the floor, in backdrop pixels. Older saves only have a tile.
  double? sideX;

  /// Whose voice the player followed when the radio reached the fire.
  RadioWitness? radioWitness;

  /// Whether this save contains a started campaign.
  bool started = false;

  /// Current room within the tale.
  int room = 0;

  /// Narrative phase.
  Phase phase = Phase.opening;

  Confrontation? _encounter;

  /// Active duel shared by play, the title screen and the save system.
  Confrontation get encounter => _encounter ??= Confrontation(chapter);

  /// Ordered discoveries in this visit.
  final Set<String> seen = {};

  /// Results in assembly order. A later assembly may consume an earlier one.
  final Set<String> crafted = {};

  /// Keepsakes retained between tales and during replay.
  final Set<String> memories = {};

  /// Clues found in any tale, as `tale.discovery`, kept between tales.
  final Set<String> clues = {};

  /// Tales in which the player met the Prompter, kept between tales.
  final Set<String> cameos = {};

  /// Questions asked at the fire, as `tale.question`, kept between tales.
  final Set<String> asked = {};

  /// Greatest chapter reached.
  int unlocked = 0;

  int _heard = 0;

  /// Chapters whose ending the player has already reached.
  int get heardCount => won
      ? stories.length
      : _heard > unlocked
      ? _heard
      : unlocked;

  /// Film, prop, reaction and last reply. Older closing saves start on the film.
  int _returnStep = 0;

  /// Moment reached during the return to the fire.
  int get returnStep => _returnStep;

  /// A completed return guarantees its central evidence even after [seen]
  /// has been cleared. Optional parallels need the actual matching objects.
  List<Insight> get insights {
    bool found(String tale, String action) => story.id == tale && seen.contains(action);
    bool returned(int index) => unlocked > index || chapter == index && _returnStep == 3;
    return [
      Insight.tales,
      if (returned(0) || found('noir', 'class')) Insight.photo,
      if (returned(0) || found('noir', 'rose')) Insight.rose,
      if (returned(0) || found('noir', 'show')) Insight.motive,
      if (returned(0)) Insight.four,
      if (returned(0) && !returned(2)) Insight.missing,
      if (returned(1)) Insight.fall,
      if (returned(1) && !returned(2)) Insight.witness,
      if (returned(2) || found('forest', 'passenger')) Insight.passenger,
      if (returned(2)) Insight.forgot,
      if (returned(3) || found('circus', 'convoy')) Insight.hidden,
      if (returned(4) || found('radio', 'curfew')) Insight.silence,
      if (returned(4)) ...[Insight.borrow, Insight.seat],
      if (clues.containsAll(const ['noir.umbrella', 'circus.umbrella'])) Insight.umbrella,
      if (clues.containsAll(const ['noir.spool', 'stage.cloak'])) Insight.thread,
      if (cameos.length >= 2) Insight.prompter,
    ];
  }

  /// True once the player has returned to the road.
  bool won = false;

  /// The object in the player's hand.
  String held = '';

  /// Persisted audio preference.
  bool sound = true;

  /// Persisted hotspot visibility preference.
  bool markers = false;

  /// Persisted preference for the killer prowling rooms during exploration.
  bool chase = true;

  /// Reports a storage error without preventing play.
  String storageMessage = '';

  /// Replaces the tales with the same ones read in another language. Saves
  /// only hold keys, so progress carries over unchanged.
  void retell(List<Story> tales) {
    assert(tales.length == stories.length && [for (int i = 0; i < tales.length; i++) tales[i].id == stories[i].id].every((same) => same), 'The tales must be the same, in the same order.');
    stories.setAll(0, tales);
    notifyListeners();
  }

  /// Current chapter data.
  Story get story => stories[chapter];

  /// Whether this is the sixth fire, at dawn, without a storyteller, a
  /// prowler or a duel.
  bool get isDawn => chapter == stories.length - 1;

  /// Whether this is the last tale told before dawn.
  bool get isLastTale => chapter == stories.length - 2;

  /// Current location data.
  Place get place => story.rooms[room];

  /// Whether the tale's killer is prowling, whatever the current room.
  bool get hunting => chase && phase == Phase.explore && (story.hunt?.active(seen) ?? false);

  /// Whether the killer may come into the current room.
  bool get haunted => hunting && story.hunt!.rooms.contains(place.id);

  /// Next main objective.
  String get objective {
    // These are steps towards the same call, not extra saved milestones.
    if (story.id == 'noir' && !seen.contains('phone')) {
      if (!seen.contains('ticket')) {
        return strings.explore.trace;
      }
      if (!seen.contains('lieutenant')) {
        return strings.explore.report;
      }
    }
    return story.milestones.entries.where((e) => !seen.contains(e.key)).firstOrNull?.value ?? strings.explore.returnToFire;
  }

  /// The receiver should only signal once dispatch can be reached.
  bool get readyToCall => story.id == 'noir' && story.discoveries['phone']!.needs.every(seen.contains);

  /// Number of completed main objectives.
  int get beats => story.milestones.keys.where(seen.contains).length;

  /// Objects in the bag, in discovery and assembly order.
  List<String> get bag => _rebuildInventory(crafted).items.toList();

  /// Replays durable discoveries and recipes. An intermediate object can
  /// be spent only once, including when restoring an older checkpoint.
  ({Set<String> items, Set<String> results}) _rebuildInventory(Iterable<String> history) {
    final Set<String> items = {
      for (final id in seen)
        if (story.discoveries[id]?.item case final String item when item.isNotEmpty) item,
    };
    final Set<String> results = {};
    for (final String result in history) {
      final Recipe? recipe = story.recipes.where((r) => r.result == result).firstOrNull;
      if (recipe != null && items.containsAll(recipe.parts)) {
        items.removeAll(recipe.parts);
        items.add(result);
        results.add(result);
      }
    }
    return (items: items, results: results);
  }

  /// Whether a location is connected to the current investigation.
  bool accessible(int index) => index >= 0 && index < story.rooms.length && (story.rooms[index].gate.isEmpty || seen.contains(story.rooms[index].gate));

  /// Opens a room already discovered.
  void travel(int index) {
    if (phase != Phase.explore || !accessible(index)) {
      return;
    }
    if (room == index) {
      return;
    }
    sideX = null;
    room = index;
    cell = place.world.spawn;
    facing = 2;
    notifyListeners();
  }

  /// An open neighboring room at the given threshold.
  int? passageAt(int tile) => place.world.passages.entries.where((e) => e.value.contains(tile) && accessible(e.key)).firstOrNull?.key;

  /// Crosses an adjoining threshold and enters facing into the new space.
  bool cross(int destination, {double? arrivalX, int? arrivalFacing}) {
    if (phase != Phase.explore || passageAt(cell) != destination) {
      return false;
    }
    final WorldMap next = story.rooms[destination].world;
    final List<int>? entrance = next.passages[room];
    if (entrance == null) {
      return false;
    }
    final int threshold = next.nearestThreshold(room, next.spawn);
    int previous = threshold;
    int entry = threshold;
    for (final int step in next.path(threshold, next.spawn)) {
      previous = entry;
      entry = step;
      if (!entrance.contains(step)) {
        break;
      }
    }
    room = destination;
    sideX = arrivalX;
    cell = entry;
    facing = arrivalFacing ?? (entry == previous ? 2 : next.direction(previous, entry));
    notifyListeners();
    return true;
  }

  /// Reaches a witness, object or doorway on the map. A tile-only move
  /// discards any floor coordinate that belonged to the previous tile.
  void stand(int tile, {double? atX}) {
    if (phase != Phase.explore || !place.world.open(tile)) {
      return;
    }
    if (cell != tile || atX != null && sideX != atX) {
      cell = tile;
      sideX = atX;
      notifyListeners();
    }
  }

  /// Puts a carried object into the player's hand, or releases it.
  void equip(String item) {
    if (item.isEmpty || bag.contains(item)) {
      held = item;
      notifyListeners();
    }
  }

  /// Assembles two different carried objects.
  String combine(String a, String b) {
    final List<String> carried = bag;
    if (a != b && carried.contains(a) && carried.contains(b)) {
      for (final Recipe recipe in story.recipes) {
        if (recipe.parts.contains(a) && recipe.parts.contains(b)) {
          crafted.add(recipe.result);
          held = recipe.result;
          notifyListeners();
          return recipe.text;
        }
      }
    }
    return strings.bag.cannotCombine;
  }

  /// Only obvious key matches can be offered. Leave tool puzzles to the player.
  bool canOfferTool(Discovery action) =>
      action.offerTool &&
      action.tools.length == 1 &&
      action.tools.single != held &&
      bag.contains(action.tools.single) &&
      action.needs.every(seen.contains) &&
      !seen.contains(action.id) &&
      place.actions.contains(action) &&
      place.world.distance(cell, place.world.targets[action.id]!) <= 1;

  /// Explains which prerequisite is missing.
  String blocked(Discovery action) {
    if (place.actions.contains(action) && place.world.distance(cell, place.world.targets[action.id]!) > 1) {
      return strings.explore.getCloser;
    }
    if (seen.contains(action.id)) {
      return '';
    }
    if (canOfferTool(action)) {
      return strings.explore.keyInBag;
    }
    if (story.id == 'noir' && action.id == 'phone' && !readyToCall) {
      if (!seen.contains('ticket')) {
        return strings.explore.returnForTicket;
      }
      return !seen.contains('lieutenant') ? strings.explore.missingOfficer : strings.explore.missingMap;
    }
    // A witness may still have the missing evidence, even in an older save
    // that reached the last room without the follow-up interview.
    for (final String id in action.needs) {
      final Discovery prerequisite = story.discoveries[id]!;
      if (!seen.contains(id) && prerequisite.puzzle?.kind == PuzzleKind.interview && prerequisite.hint.isNotEmpty) {
        return prerequisite.hint;
      }
    }
    final bool needsTool = action.tools.isNotEmpty && !action.tools.contains(held);
    if (needsTool || !action.needs.every(seen.contains)) {
      return action.hint.isEmpty ? strings.explore.missingClue : action.hint;
    }
    return '';
  }

  /// Records a successful interaction and advances the narrative when needed.
  bool discover(Discovery action, {bool solved = false}) {
    if (phase != Phase.explore || !place.actions.contains(action) || seen.contains(action.id) || blocked(action).isNotEmpty || action.puzzle != null && !solved) {
      return false;
    }
    seen.add(action.id);
    if (action.item.isNotEmpty) {
      held = action.item;
    }
    if (action.secret) {
      memories.add(story.id);
    }
    if (action.clue) {
      clues.add(story.clueKey(action));
    }
    if (action.cameo) {
      cameos.add(story.id);
    }
    if (story.id == 'radio' && action.id == 'engineer' && radioWitness == null) {
      phase = Phase.fireside;
    }
    if (action.escape) {
      phase = Phase.survived;
      won = true;
    }
    if (action.finish) {
      phase = isDawn ? Phase.choice : Phase.encounter;
    }
    notifyListeners();
    return true;
  }

  /// Records a fireside answer before the player goes back to the studio.
  void hearWitness(RadioWitness witness) {
    if (phase == Phase.fireside && radioWitness == null) {
      radioWitness = witness;
      notifyListeners();
    }
  }

  /// Resumes the interrupted broadcast after the player reads the answer.
  void resumeBroadcast() {
    if (phase == Phase.fireside && radioWitness != null) {
      phase = Phase.explore;
      notifyListeners();
    }
  }

  /// Whether every clue of every tale has been found, which changes how
  /// Adrian's call and the morning road are told.
  bool get understood => stories.every((tale) => cluesFound(tale) == tale.clues.length);

  /// Clues of [tale] already found, in any visit.
  int cluesFound(Story tale) => tale.clues.where((clue) => clues.contains(tale.clueKey(clue))).length;

  /// Tales in which the Prompter waits for the player.
  Iterable<Story> get prompted => stories.where((tale) => tale.cameo != null);

  /// Whether the player has met the Prompter in every tale where he waits,
  /// which brings him to the morning road.
  bool get followedPrompter => prompted.every((tale) => cameos.contains(tale.id));

  /// Whether [person] is in the room: a witness may have left, and the
  /// Prompter's curtain call needs every earlier meeting.
  bool present(Resident person) => (person.leaves.isEmpty || !seen.contains(person.leaves)) && (!person.curtainCall || followedPrompter);

  /// Tale the friends discuss at the current fire, if one has been told.
  Story? get lastTale => chapter > 0 && chapter < stories.length ? stories[chapter - 1] : null;

  bool _knows(CampTalk talk) => talk.clue.isEmpty || clues.contains(talk.clueKey);

  /// Questions the player can ask [camper] before the next tale begins.
  List<CampTalk> talks(int camper) {
    final Story? tale = lastTale;
    if (phase != Phase.opening || tale == null) {
      return const [];
    }
    return [
      for (final talk in tale.talks)
        if (talk.camper == camper && _knows(talk)) talk,
    ];
  }

  /// Remembers a question so its answer stays in the field notes.
  void ask(CampTalk talk) {
    if (talks(talk.camper).contains(talk) && asked.add(talk.key)) {
      notifyListeners();
    }
  }

  /// Answers that contradict a tale, in the order of the campaign.
  List<CampTalk> get remarks => [
    for (final tale in stories)
      for (final talk in tale.talks)
        if (talk.note.isNotEmpty && asked.contains(talk.key) && _knows(talk)) talk,
  ];

  /// Enters the investigation from the fire.
  void begin() {
    if (phase == Phase.opening) {
      phase = Phase.explore;
      notifyListeners();
    }
  }

  /// Applies and checkpoints a gesture, including a failed catch or a blocked step.
  void playEncounter(int action) {
    if (phase == Phase.encounter && !encounter.caught && !encounter.won && action >= 0 && action < encounter.controls.length) {
      encounter.act(action);
      notifyListeners();
    }
  }

  /// Starts a fresh attempt after the antagonist catches the player.
  void retryEncounter() {
    if (phase == Phase.encounter && encounter.caught) {
      _encounter = Confrontation(chapter);
      notifyListeners();
    }
  }

  /// Returns to the frame narrative after a confrontation.
  void endEncounter() {
    if (phase == Phase.encounter && encounter.won) {
      _encounter = null;
      phase = Phase.closing;
      if (_heard <= chapter) {
        _heard = chapter + 1;
      }
      notifyListeners();
    }
  }

  /// Goes from the closing shot through the exchange before the next tale.
  void next() {
    if (phase == Phase.closing && chapter < stories.length - 1) {
      if (_returnStep < 3) {
        _returnStep++;
        notifyListeners();
        return;
      }
      _start(chapter + 1);
    }
  }

  /// Reopens an already reached chapter.
  void replay(int index) {
    if (index >= 0 && index <= unlocked) {
      _start(index);
    }
  }

  /// Starts a fresh campaign at Freddy's fire, keeping the player's settings.
  void startNewGame() {
    started = true;
    unlocked = 0;
    _heard = 0;
    won = false;
    memories.clear();
    clues.clear();
    cameos.clear();
    asked.clear();
    radioWitness = null;
    _start(0);
  }

  void _start(int index) {
    _encounter = null;
    _returnStep = 0;
    chapter = index;
    if (index > unlocked) {
      unlocked = index;
    }
    if (story.id == 'radio') {
      radioWitness = null;
    }
    room = 0;
    sideX = null;
    cell = place.world.spawn;
    facing = 0;
    phase = Phase.opening;
    held = '';
    seen.clear();
    crafted.clear();
    notifyListeners();
  }

  /// Determines the fate of the sixth camper.
  void answer({required bool followRoad}) {
    if (phase != Phase.choice) {
      return;
    }
    if (followRoad) {
      phase = Phase.explore;
      sideX = null;
      room = story.rooms.length - 1;
      cell = place.world.spawn;
      facing = 2;
    } else {
      phase = Phase.trapped;
    }
    notifyListeners();
  }

  /// Restores the emergency-radio checkpoint.
  void retry() {
    if (phase == Phase.trapped) {
      phase = Phase.choice;
      notifyListeners();
    }
  }

  /// Switches the soundscape, interactive markers or prowling killers.
  void settings({bool? audio, bool? hotspots, bool? pursuit}) {
    sound = audio ?? sound;
    markers = hotspots ?? markers;
    chase = pursuit ?? chase;
    notifyListeners();
  }

  /// Serializes a consistent checkpoint in a single write.
  String encode() => jsonEncode({
    'version': 1,
    'cell': cell,
    if (sideX != null) 'sideX': sideX,
    if (radioWitness != null) 'radioWitness': radioWitness!.name,
    'facing': facing,
    'started': started,
    'chapter': chapter,
    'room': room,
    'phase': phase.name,
    if (phase == Phase.closing && _returnStep > 0) 'returnStep': _returnStep,
    if (phase == Phase.encounter) 'encounter': encounter.checkpoint(),
    'seen': seen.toList(),
    'crafted': crafted.toList(),
    'memories': memories.toList(),
    'clues': clues.toList(),
    'cameos': cameos.toList(),
    'asked': asked.toList(),
    'held': held,
    'unlocked': unlocked,
    if (_heard > unlocked) 'heard': _heard,
    'won': won,
    'sound': sound,
    'markers': markers,
    'chase': chase,
  });

  /// Restores a validated snapshot without partially mutating a live session.
  static Session decode(List<Story> stories, String raw) {
    final RecordData data = jsonDecode(raw) as RecordData;
    if (data['version'] != 1) {
      throw const FormatException('Unknown save version.');
    }
    final Session s = Session(stories)
      ..chapter = data['chapter'] as int
      ..unlocked = data['unlocked'] as int;
    if (s.chapter < 0 || s.unlocked >= stories.length || s.chapter > s.unlocked) {
      throw const FormatException('Unknown chapter.');
    }
    s.phase = Phase.values.byName(data['phase'] as String);
    if (s.phase == Phase.closing) {
      s._returnStep = (data['returnStep'] as int? ?? 0).clamp(0, 3);
    }
    s._heard = (data['heard'] as int? ?? (s.phase == Phase.closing ? s.chapter + 1 : s.unlocked)).clamp(0, s.unlocked + 1);
    if (s.phase == Phase.encounter) {
      if (s.isDawn) {
        throw const FormatException('The last chapter has no confrontation.');
      }
      s._encounter = Confrontation.resume(s.chapter, data['encounter']);
    }
    for (final String id in (data['seen'] as List<dynamic>).cast<String>()) {
      if (s.story.discoveries.containsKey(id)) {
        s.seen.add(id);
      }
    }
    final List<String> history = (data['crafted'] as List<dynamic>).cast<String>();
    s.crafted.addAll(s._rebuildInventory(history).results);
    s.memories.addAll((data['memories'] as List<dynamic>).cast<String>().where(chapterIds.take(stories.length - 1).contains));
    // Saves from before clues and fireside questions simply have none yet.
    final Set<String> clueKeys = {
      for (final tale in stories)
        for (final clue in tale.clues) tale.clueKey(clue),
    };
    final Set<String> talkKeys = {
      for (final tale in stories)
        for (final talk in tale.talks) talk.key,
    };
    s.clues.addAll((data['clues'] as List<dynamic>? ?? []).cast<String>().where(clueKeys.contains));
    s.asked.addAll((data['asked'] as List<dynamic>? ?? []).cast<String>().where(talkKeys.contains));
    s.cameos.addAll((data['cameos'] as List<dynamic>? ?? []).cast<String>().where(s.prompted.map((tale) => tale.id).toSet().contains));
    final int room = data['room'] as int;
    s.room = s.accessible(room) ? room : 0;
    if (data['sideX'] case final num x when room == s.room && x.isFinite) {
      s.sideX = x.toDouble();
    }
    s.radioWitness = RadioWitness.values.where((w) => w.name == data['radioWitness']).firstOrNull;
    if (s.phase == Phase.fireside && (s.story.id != 'radio' || !s.seen.contains('engineer'))) {
      s.phase = Phase.explore;
    }
    final String held = data['held'] as String;
    s.held = s.bag.contains(held) ? held : '';
    final int savedCell = data['cell'] as int? ?? s.place.world.spawn;
    s.cell = s.place.world.open(savedCell) ? savedCell : s.place.world.spawn;
    s.facing = (data['facing'] as int? ?? 0).clamp(0, 3);
    s.started = data['started'] != false;
    s.won = data['won'] == true;
    s.sound = data['sound'] != false;
    s.markers = data['markers'] == true;
    // Saves from before prowling killers existed simply keep them on.
    s.chase = data['chase'] != false;
    return s;
  }
}
