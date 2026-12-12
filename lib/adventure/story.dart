import 'dart:convert';

import 'package:five_little_killer_stories/adventure/world_map.dart';
import 'package:five_little_killer_stories/i18n/strings.g.dart';
import 'package:flutter/services.dart';

/// Parsed JSON object from the bundled, versioned story catalogue.
typedef RecordData = Map<String, dynamic>;

List<String> _words(RecordData data, String key) => (data[key] as List<dynamic>? ?? []).cast<String>();
List<int> _values(RecordData data, String key) => (data[key] as List<dynamic>? ?? []).cast<int>();
List<RecordData> _objects(RecordData data, String key) => (data[key] as List<dynamic>).cast<RecordData>();

/// The order in which the fire burns down.
const chapterIds = ['noir', 'stage', 'forest', 'circus', 'radio', 'dawn'];

/// The text of every tale in [translations], keyed by chapter ID. Each tale is
/// its own file under `assets/languages/<locale>/stories/`.
Map<String, StoryText> taleTexts([Translations? translations]) {
  final Translations$stories$fr tales = (translations ?? strings).stories;
  return {'noir': tales.noir, 'stage': tales.stage, 'forest': tales.forest, 'circus': tales.circus, 'radio': tales.radio, 'dawn': tales.dawn};
}

/// Loads all authored locations and their interaction rules.
Future<List<Story>> loadStories() {
  final Map<String, StoryText> text = taleTexts();
  return Future.wait(chapterIds.map((id) async => Story(jsonDecode(await rootBundle.loadString('assets/stories/$id.json')) as RecordData, text[id]!)));
}

/// Device families. Their names are the `kind` values of the story catalogue.
enum PuzzleKind {
  /// Buttons pressed in order.
  sequence,

  /// Questions to a witness, then one deduction among [Puzzle.positions].
  interview,

  /// Two vessels filled, emptied and poured into each other.
  measure,

  /// Wheels turned to a stop among [Puzzle.positions].
  dials,

  /// Dials whose turn also moves the next one.
  coupled,

  /// Lamps that switch their neighbours too.
  lights,

  /// Three symbols rotated or swapped in their sockets.
  carousel,

  /// A sliding picture from assets/puzzles.
  mosaic,

  /// A walk through [Puzzle.grid] past landmarks in order.
  path,

  /// Points on a plan of [Puzzle.grid].
  rails,

  /// Linked compass vanes.
  vanes,

  /// A punched card, one row per label and one column per beat.
  roll,

  /// A siding that reorders wagons.
  shunt,

  /// A photographic proof chosen among several.
  contact,

  /// Radio presets and a call sign to answer.
  receiver,
}

/// A single device, route, or sequence that must be solved in a scene.
class Puzzle {
  /// Reads the mechanism and its target configuration, with its captions.
  Puzzle(RecordData data, PuzzleText text)
    : kind = PuzzleKind.values.byName(data['kind'] as String),
      prompt = text.prompt,
      labels = text.labels,
      answer = _values(data, 'answer'),
      testimony = _values(data, 'testimony'),
      exhibit = data['exhibit'] as int?,
      samples = _values(data, 'samples'),
      start = _values(data, 'start'),
      positions = text.positions ?? const [],
      grid = _words(data, 'grid'),
      replies = text.replies ?? const [],
      image = data['image'] as String? ?? '',
      onSet = data['onSet'] == true;

  /// Questions whose answers are material to this testimony.
  final List<int> testimony;

  /// Detail to confront the witness with, indexed from zero.
  final int? exhibit;

  /// Sections that must actually be compared before choosing a detail.
  final List<int> samples;

  /// Spoken replies indexed by interview question or single-choice answer.
  final List<String> replies;

  /// Illustration in assets/puzzles used by a mosaic.
  final String image;

  /// Whether the exchange is played with the actors in the room, like an
  /// interview, instead of on a device sheet.
  final bool onSet;

  /// Device family.
  final PuzzleKind kind;

  /// Instructions available before manipulating the device.
  final String prompt;

  /// Button or control captions.
  final List<String> labels;

  /// Required configuration or landmark order.
  final List<int> answer;

  /// Initial configuration: lamps, masks, vane headings, wagons on the
  /// incoming line, or the starting direction of a `rails` route.
  final List<int> start;

  /// Display names for dial stops, `rails` stations or `shunt` wagons.
  final List<String> positions;

  /// Trail map or `rails` plan as rows of equal length.
  final List<String> grid;
}

/// An inspectable object, person, or apparatus.
class Discovery {
  /// Reads one hotspot.
  Discovery(RecordData data, DiscoveryText copy, PuzzleText? puzzleText)
    : id = data['id'] as String,
      name = copy.name,
      target = copy.target ?? copy.name,
      text = copy.text,
      needs = _words(data, 'needs'),
      tools = [if (data['tool'] case final String tool) tool, ..._words(data, 'tools')],
      item = data['item'] as String? ?? '',
      hint = copy.hint ?? '',
      puzzle = data['puzzle'] == null ? null : Puzzle(data['puzzle'] as RecordData, puzzleText!),
      brief = data['brief'] == true,
      offerTool = data['offerTool'] == true,
      secret = data['secret'] == true,
      clue = data['clue'] == true,
      cameo = data['cameo'] == true,
      finish = data['finish'] == true,
      escape = data['escape'] == true,
      evidence = data['evidence'] == true;

  /// Stable save key.
  final String id;

  /// Caption of the target.
  final String name;

  /// What the player can recognise before examining the painted object.
  final String target;

  /// Observation added to the journal.
  final String text;

  /// Discoveries required before interaction.
  final List<String> needs;

  /// Any one of these objects can be held to complete the interaction.
  final List<String> tools;

  /// Give a short pickup notice on first inspection, keeping the full journal entry.
  final bool brief;

  /// Allow a matching key to be taken straight from the bag at this lock.
  final bool offerTool;

  /// Object received upon success.
  final String item;

  /// In-world explanation when the target is blocked.
  final String hint;

  /// Optional mechanical challenge.
  final Puzzle? puzzle;

  /// Whether this discovery preserves a personal memory.
  final bool secret;

  /// Whether this optional detail contradicts what a storyteller says about
  /// the night. Clues are kept between tales, like memories.
  final bool clue;

  /// Whether this is the tale's meeting with the Prompter, who steps out of
  /// the story to talk to the player. Meetings are kept between tales.
  final bool cameo;

  /// Whether the player physically reaches the safe ending.
  final bool escape;

  /// Whether success ends the current chapter.
  final bool finish;

  /// Whether the bag lists this discovery as evidence the player can handle
  /// again.
  final bool evidence;

  /// Terminal discoveries hand over to the next scene as soon as they succeed.
  bool get opensFieldNote => !finish && !escape;
}

/// A person physically present in a room of the story.
class Resident {
  /// Reads the witness and the dialogue tied to their presence in the room.
  Resident(RecordData data, WitnessText copy)
    : sprite = data['sprite'] as String,
      action = data['action'] as String,
      name = copy.name,
      poseOffset = data['poseOffset'] as int,
      aside = copy.aside,
      greeting = copy.greeting,
      leaves = data['leaves'] as String? ?? '',
      curtainCall = data['curtainCall'] == true,
      followUps = switch (data['followUp']) {
        final String id => [id],
        final List<dynamic> ids => ids.cast<String>(),
        _ => const [],
      },
      waitsFor = data['waitsFor'] as String? ?? '',
      settledBy = _words(data, 'settledBy'),
      hailsAfter = data['hailsAfter'] as String? ?? '';

  /// Costume and original sprite sheet.
  final String sprite;

  /// Discovery reached by speaking to this witness.
  final String action;

  /// Name in the dialogue box.
  final String name;

  /// Offsets the idle animation so witnesses blink and speak on different beats.
  final int poseOffset;

  /// First exchange after a successful interaction.
  final String greeting;

  /// A line spoken when the player returns.
  final String aside;

  /// Discovery after which the witness has left.
  final String leaves;

  /// Whether the witness only shows up once the player has met the Prompter
  /// in every tale told before.
  final bool curtainCall;

  /// Later conversations, in order, once the witness can be confronted with
  /// new evidence.
  final List<String> followUps;

  /// Discovery the witness asks for in their greeting. Until it is made,
  /// talking to them again repeats the request.
  final String waitsFor;

  /// Discoveries that close the witness's part. Once all are made, they
  /// speak their closing line, `inquiry.after` under their sprite.
  final List<String> settledBy;

  /// Discovery after which the witness calls the player over, until the
  /// player has spoken to them.
  final String hailsAfter;

  /// Whether talking to this witness opens the discovery [id].
  bool speaksFor(String id) => action == id || followUps.contains(id);

  /// What the witness says when the player comes back, given what is [seen].
  WitnessReply reply(Set<String> seen) {
    if (settledBy.isNotEmpty && settledBy.every(seen.contains)) {
      return WitnessReply.settled;
    }
    return waitsFor.isNotEmpty && !seen.contains(waitsFor) ? WitnessReply.request : WitnessReply.aside;
  }

  /// Whether the witness calls the player over, given what is [seen].
  bool hails(Set<String> seen) => hailsAfter.isNotEmpty && seen.contains(hailsAfter) && !seen.contains(action);
}

/// What a witness says when the player talks to them again.
enum WitnessReply {
  /// Their greeting, repeating a request that is still pending.
  request,

  /// Their closing line, once their part is over.
  settled,

  /// Their ordinary aside.
  aside,
}

/// An illustrated location.
class Place {
  /// Reads one explorable room.
  Place(RecordData data, StoryText story)
    : id = data['id'] as String,
      name = story.rooms[data['id']]!.name,
      description = story.rooms[data['id']]!.description,
      gate = data['gate'] as String,
      world = WorldMap(data['world'] as RecordData),
      surface = data['surface'] as String? ?? 'wood',
      residents = (data['residents'] as List<dynamic>? ?? []).cast<RecordData>().map((r) => Resident(r, story.witnesses[r['action']]!)).toList(),
      actions = _objects(data, 'actions').map((a) => Discovery(a, story.discoveries[a['id']]!, story.puzzles[a['id']])).toList();

  /// Stable key in the story catalogue.
  final String id;

  /// Material under the player’s feet.
  final String surface;

  /// Actors working or waiting here.
  final List<Resident> residents;

  /// Top-down collision and route data.
  final WorldMap world;

  /// Name on the travel map.
  final String name;

  /// First-person environmental description.
  final String description;

  /// Discovery that opens the route here.
  final String gate;

  /// All targets at this location.
  final List<Discovery> actions;
}

/// Two ingredients and the object they produce.
class Recipe {
  /// Reads an inventory combination.
  Recipe(RecordData data, this.text) : parts = _words(data, 'parts'), result = data['result'] as String;

  /// Objects removed from the bag.
  final List<String> parts;

  /// Object added to the bag.
  final String result;

  /// Narration after assembly.
  final String text;
}

/// A question the player can ask a friend at the fire after a tale.
class CampTalk {
  /// Reads one exchange about the tale [story].
  CampTalk(this.story, RecordData data, CampTalkText text)
    : id = data['id'] as String,
      camper = data['camper'] as int,
      clue = data['clue'] as String? ?? '',
      ask = text.ask,
      reply = text.reply,
      note = text.note ?? '';

  /// Tale the conversation looks back on.
  final String story;

  /// Stable key within the tale, kept in saves.
  final String id;

  /// Seat of the friend who answers, as in the camp roster.
  final int camper;

  /// Clue of the same tale needed before the question occurs to the player.
  final String clue;

  /// The player's question.
  final String ask;

  /// The friend's answer.
  final String reply;

  /// What the field notes keep when the answer does not match the tale.
  final String note;

  /// Save key unique across the campaign.
  String get key => '$story.$id';

  /// Save key of [clue], in the form of [Story.clueKey].
  String get clueKey => '$story.$clue';
}

/// When and where a tale's killer prowls during the investigation. It wakes
/// with one discovery, haunts only some rooms, and withdraws with another.
class Hunt {
  /// Reads the `hunt` object of a chapter.
  Hunt(RecordData data, String story)
    : from = data['from'] as String,
      until = data['until'] as String,
      rooms = _words(data, 'rooms').toSet(),
      start = strings.explore.huntStart[story]!,
      end = strings.explore.huntEnd[story]!;

  /// Discovery that alerts the killer.
  final String from;

  /// Discovery after which the killer stops prowling.
  final String until;

  /// Places where the killer may come in.
  final Set<String> rooms;

  /// What the player senses when the hunt begins. It also tells where.
  final String start;

  /// What the player senses when it ends.
  final String end;

  /// Whether the killer prowls once [seen] has been discovered.
  bool active(Set<String> seen) => seen.contains(from) && !seen.contains(until);
}

/// One of the five campfire tales or their shared finale.
class Story {
  /// Reads the chapter including milestones in narrative order.
  Story(RecordData data, StoryText text)
    : id = data['id'] as String,
      title = text.title,
      who = text.who,
      time = text.time,
      opening = text.opening,
      ending = text.ending,
      memento = text.memento,
      rooms = _objects(data, 'rooms').map((r) => Place(r, text)).toList(),
      recipes = _objects(data, 'recipes').map((r) => Recipe(r, text.recipes[r['result']]!)).toList(),
      _items = text.items,
      talks = [
        for (final row in (data['talks'] as List<dynamic>? ?? []).cast<RecordData>()) CampTalk(data['id'] as String, row, strings.camp.talks['${data['id']}_${row['id']}']!),
      ],
      milestones = {for (final row in _objects(data, 'milestones')) row['id'] as String: text.objectives[row['id']]!},
      hunt = data['hunt'] == null ? null : Hunt(data['hunt'] as RecordData, data['id'] as String);

  final Map<String, String> _items;

  /// Display name for the immutable item key used by recipes and existing saves.
  String itemName(String id) => _items[id]!;

  /// Art and audio prefix.
  final String id;

  /// Original story title.
  final String title;

  /// Person telling the story.
  final String who;

  /// Time around the campfire.
  final String time;

  /// Transition into the protagonist's life.
  final String opening;

  /// Narrative resolution.
  final String ending;

  /// Optional souvenir name.
  final String memento;

  /// Traversable locations.
  final List<Place> rooms;

  /// Available combinations.
  final List<Recipe> recipes;

  /// Questions about this tale at the following fire.
  final List<CampTalk> talks;

  /// Optional details that do not fit the storyteller's account.
  late final List<Discovery> clues = [
    for (final room in rooms)
      for (final action in room.actions)
        if (action.clue) action,
  ];

  /// The tale's meeting with the Prompter, if it has one.
  late final Discovery? cameo = discoveries.values.where((action) => action.cameo).firstOrNull;

  /// Save key of one of [clues], unique across the campaign.
  String clueKey(Discovery clue) => '$id.${clue.id}';

  /// Main story beats and their objective captions.
  final Map<String, String> milestones;

  /// The killer's prowling, absent from the shared finale.
  final Hunt? hunt;

  /// Room whose last discovery ends the tale, where its duel or the
  /// sixth camper's call takes place.
  late final int finale = rooms.indexWhere((room) => room.actions.any((action) => action.finish));

  /// Last discovery, read as the confrontation or the final choice begins.
  late final Discovery transition = rooms[finale].actions.singleWhere((action) => action.finish);

  /// Only a first meeting gets a greeting. Blanc has already spoken by then.
  late final Resident? challenger = rooms[finale].residents.where((person) => person.action == transition.id).firstOrNull;

  /// Discoveries indexed by their stable local key.
  late final Map<String, Discovery> discoveries = {
    for (final room in rooms)
      for (final action in room.actions) action.id: action,
  };
}
