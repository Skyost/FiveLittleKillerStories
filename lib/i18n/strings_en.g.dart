///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';

import 'strings.g.dart';

// Path: <root>
class TranslationsEn extends Translations with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsEn({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
    : assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
      _meta =
          meta ??
          TranslationMetadata(
            locale: AppLocale.en,
            overrides: overrides ?? {},
            cardinalResolver: cardinalResolver,
            ordinalResolver: ordinalResolver,
          ),
      super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <en>.
  final TranslationMetadata<AppLocale, Translations> _meta;
  @override
  TranslationMetadata<AppLocale, Translations> get $meta => _meta;

  late final TranslationsEn _root = this; // ignore: unused_field

  @override
  TranslationsEn $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsEn(meta: meta ?? this.$meta);

  // Translations
  @override
  late final _Translations$bag$en bag = _Translations$bag$en._(_root);
  @override
  late final _Translations$broadcast$en broadcast = _Translations$broadcast$en._(_root);
  @override
  late final _Translations$camp$en camp = _Translations$camp$en._(_root);
  @override
  late final _Translations$chapters$en chapters = _Translations$chapters$en._(_root);
  @override
  late final _Translations$common$en common = _Translations$common$en._(_root);
  @override
  late final _Translations$credits$en credits = _Translations$credits$en._(_root);
  @override
  late final _Translations$device$en device = _Translations$device$en._(_root);
  @override
  late final _Translations$direction$en direction = _Translations$direction$en._(_root);
  @override
  late final _Translations$duel$en duel = _Translations$duel$en._(_root);
  @override
  late final _Translations$encounter$en encounter = _Translations$encounter$en._(_root);
  @override
  late final _Translations$endings$en endings = _Translations$endings$en._(_root);
  @override
  late final _Translations$errors$en errors = _Translations$errors$en._(_root);
  @override
  late final _Translations$explore$en explore = _Translations$explore$en._(_root);
  @override
  late final _Translations$guide$en guide = _Translations$guide$en._(_root);
  @override
  late final _Translations$inquiry$en inquiry = _Translations$inquiry$en._(_root);
  @override
  late final _Translations$journal$en journal = _Translations$journal$en._(_root);
  @override
  late final _Translations$juggling$en juggling = _Translations$juggling$en._(_root);
  @override
  late final _Translations$menu$en menu = _Translations$menu$en._(_root);
  @override
  late final _Translations$prologue$en prologue = _Translations$prologue$en._(_root);
  @override
  late final _Translations$rails$en rails = _Translations$rails$en._(_root);
  @override
  late final _Translations$response$en response = _Translations$response$en._(_root);
  @override
  late final _Translations$settings$en settings = _Translations$settings$en._(_root);
  @override
  late final _Translations$staging$en staging = _Translations$staging$en._(_root);
  @override
  late final _Translations$stories$en stories = _Translations$stories$en._(_root);
  @override
  late final _Translations$title$en title = _Translations$title$en._(_root);
  @override
  late final _Translations$travel$en travel = _Translations$travel$en._(_root);
  @override
  late final _Translations$vigil$en vigil = _Translations$vigil$en._(_root);
}

// Path: bag
class _Translations$bag$en extends Translations$bag$fr {
  _Translations$bag$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get combine => 'Combine';
  @override
  String get emptyHand => 'EMPTY HAND';
  @override
  String get title => 'Field bag';
  @override
  String get returnToPlace => 'Back to the place';
  @override
  String get chooseFirst => 'Choose the first object.';
  @override
  String get equipped => 'You’re now holding this object.';
  @override
  String holding({required Object item}) => 'IN HAND · ${item}';
  @override
  String choosePartner({required Object item}) => 'Choose the piece to put together with “${item}”.';
  @override
  String get empty => 'The bag is empty. Examine the things around you.';
  @override
  String get cannotCombine => 'These two objects don’t fit together.';
}

// Path: broadcast
class _Translations$broadcast$en extends Translations$broadcast$fr {
  _Translations$broadcast$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Four knocks on wood';
  @override
  String get interruption => 'Do it again, Freddy.';
  @override
  String get askFreddy => 'Ask Freddy to do it again';
  @override
  String get askBilly => 'Ask Billy what he heard';
  @override
  String get freddy => 'Dad worked nights at the lighthouse. We’d knock on the mic to say goodnight. Hear that? I’ve never worn a ring.';
  @override
  String get billy => 'The first time, Adrian knocked along with us. With his ring. Listen to the last knock.';
  @override
  String get resume => 'Back to the cutting lathe';
  @override
  String get note => 'A ring chimes on the fourth knock. Freddy wears no ring. Adrian does.';
  @override
  String get listen => 'Play the four knocks again';
}

// Path: camp
class _Translations$camp$en extends Translations$camp$fr {
  _Translations$camp$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get epilogue => 'Epilogue';
  @override
  String get returnToFire => 'Back to the fire';
  @override
  String get morningRoad => 'The morning road';
  @override
  String get revisit => 'Revisit the tales';
  @override
  String get sixthStory => 'The sixth story';
  @override
  String get voiceOnLine => 'The voice on the line';
  @override
  String toldBy({required Object who}) => 'Told by ${who}';
  @override
  String taleEnding({required Object chapter}) => 'End of tale ${chapter}';
  @override
  String keptMemento({required Object memento}) => 'Keepsake kept: ${memento}';
  @override
  String get missedMemento => 'A keepsake was left behind in this tale.';
  @override
  String sixthTime({required Object time}) => 'The sixth story · ${time}';
  @override
  String listen({required Object who}) => 'Listen to ${who}';
  @override
  String taleTime({required Object chapter, required Object time}) => 'Tale ${chapter} · ${time}';
  @override
  String get byTheFire => 'Around the fire';
  @override
  String get speaking => 'Takes the floor';
  @override
  String get yourSeat => 'Your seat by the fire';
  @override
  String join({required Object who}) => 'Join ${who}';
  @override
  String speak({required Object who}) => 'Talk to ${who}';
  @override
  String storyProgress({required Object time, required Object chapter}) => '${time} · tale ${chapter}';
  @override
  List<String> get names => [
    'Freddy',
    'Billy',
    'Jason',
    'Michael',
    'Adrian',
    'You',
  ];
  @override
  List<List<String>> get asides => [
    [
      'First campfire? Everyone tells a killer story. You play the hero. If you don’t make it, we’ll save your log.',
      'Who put my seat in a draught?',
      'Keep your shoes on tonight. Chestnut burrs everywhere.',
      'Heads, Freddy cooks breakfast. Tails, we eat it cold.',
      'I’ll go last. That way I can listen to all of you.',
      'I can watch for the bus from here, through the pines.',
    ],
    [
      'Three weeks without a drop. So why’s my hat dripping?',
      'At twelve I could cry on cue. One night someone clapped before I’d even started.',
      'Give it a minute. Billy burnt his tongue last year.',
      'I like it when actors fluff their bow. You see the person for a second.',
      'Part the curtains here… Can you see the stage?',
      'Mosquitoes already.',
    ],
    [
      'My photo is still developing.',
      'See, right there? Freddy signed my cast with his detective name.',
      'When Mum was late she’d say she’d taken the long way home. There was no long way.',
      'How’s that leg, Billy? Still works?',
      'I remember the ferry.',
      'I can still see the shore. Where’s its reflection gone?',
    ],
    [
      'Funny. I could have sworn I heard a tram.',
      'Just warming my hands, Michael. You’ll have to earn the rest.',
      'Tomorrow I’m going back to the nursery. I need to know what grew there.',
      'A clown taught me this trick. He’d give change to people who hadn’t paid a penny.',
      'Hear that coin? Watch my hands.',
      'Those embers… I know those stones from the ford.',
    ],
    [
      'What if we left before his last story?',
      'Adrian, were you part of the troupe?',
      'Listen, behind the trees. Who left the radio on?',
      'Feels strange having nothing between my fingers.',
      'Which of you knows what your own voice sounds like when you sleep?',
      'My phone’s off. Why can I see the fire twice in it?',
    ],
  ];
  @override
  String get noted => 'Noted in the notebook.';
  @override
  Map<String, CampTalkText> get talks => {
    'noir_photo': _Translations$camp$talks$noir_photo$en._(_root),
    'noir_crockery': _Translations$camp$talks$noir_crockery$en._(_root),
    'noir_versions': _Translations$camp$talks$noir_versions$en._(_root),
    'noir_lake': _Translations$camp$talks$noir_lake$en._(_root),
    'noir_rain': _Translations$camp$talks$noir_rain$en._(_root),
    'noir_umbrella': _Translations$camp$talks$noir_umbrella$en._(_root),
    'noir_tram': _Translations$camp$talks$noir_tram$en._(_root),
    'noir_spool': _Translations$camp$talks$noir_spool$en._(_root),
    'stage_stairs': _Translations$camp$talks$stage_stairs$en._(_root),
    'stage_applause': _Translations$camp$talks$stage_applause$en._(_root),
    'stage_plaster': _Translations$camp$talks$stage_plaster$en._(_root),
    'stage_mask': _Translations$camp$talks$stage_mask$en._(_root),
    'stage_fall': _Translations$camp$talks$stage_fall$en._(_root),
    'stage_role': _Translations$camp$talks$stage_role$en._(_root),
    'stage_coat': _Translations$camp$talks$stage_coat$en._(_root),
    'forest_mother': _Translations$camp$talks$forest_mother$en._(_root),
    'forest_vest': _Translations$camp$talks$forest_vest$en._(_root),
    'forest_flood': _Translations$camp$talks$forest_flood$en._(_root),
    'forest_fish': _Translations$camp$talks$forest_fish$en._(_root),
    'forest_boat': _Translations$camp$talks$forest_boat$en._(_root),
    'forest_seedling': _Translations$camp$talks$forest_seedling$en._(_root),
    'circus_emile': _Translations$camp$talks$circus_emile$en._(_root),
    'circus_wagon': _Translations$camp$talks$circus_wagon$en._(_root),
    'circus_smile': _Translations$camp$talks$circus_smile$en._(_root),
    'circus_umbrella': _Translations$camp$talks$circus_umbrella$en._(_root),
    'circus_circus': _Translations$camp$talks$circus_circus$en._(_root),
    'circus_puppet': _Translations$camp$talks$circus_puppet$en._(_root),
    'circus_laugh': _Translations$camp$talks$circus_laugh$en._(_root),
  };
  @override
  String cluesFound({required Object found, required Object total}) => 'Unsettling details found: ${found} of ${total}';
  @override
  String get rejoinGroup => 'Rejoin the others';
  @override
  Map<String, String> get enterStory => {
    'noir': 'Search the alley',
    'stage': 'Answer the call',
    'forest': 'Follow the trail markers',
    'circus': 'Approach the box office',
    'radio': 'Take the night shift',
    'dawn': 'Go for help',
  };
  @override
  String get callFriends => 'Call out to the others';
  @override
  List<String> get goodbyes => [
    'Freddy, the bus is coming… Still going to tell me it hasn’t rained?',
    'You can get up now, Billy. The show’s over… Come on, open one eye.',
    'Jason… You drew me a map of the way back.',
    'Hold my hand, Michael. I’ll make breakfast tomorrow.',
  ];
  @override
  Map<String, String> get responses => {
    'room': 'Here, borrow my seat. You can see everything from here.',
    'breakfast': 'Same thing.',
    'cup': 'I did a whole act like that!',
    'leg': 'Better than your coin. Check your pocket!',
    'boat': 'Were you coming to the lake that far back?',
    'what': 'Is what still holding?',
    'thread': 'The red thread. Where the heart should beat.',
    'missing': 'Ah. I’m missing the coin.',
  };
}

// Path: chapters
class _Translations$chapters$en extends Translations$chapters$fr {
  _Translations$chapters$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String mementos({required Object count}) => '${count} / 5 KEEPSAKES FOUND';
  @override
  String clues({required Object time, required Object found, required Object total}) => '${time} · ${found} / ${total} unsettling details';
}

// Path: common
class _Translations$common$en extends Translations$common$fr {
  _Translations$common$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get app => 'Five Little Killer Stories';
  @override
  String get close => 'Close';
  @override
  String get cancel => 'Cancel';
  @override
  String get settings => 'Settings';
  @override
  String get credits => 'Credits';
  @override
  String get stories => 'Tales heard';
  @override
  String get titleScreen => 'Title screen';
  @override
  String get guide => 'How to play';
  @override
  String get locations => 'Places';
  @override
  String get journal => 'Notebook';
  @override
  String get back => 'Back';
  @override
  String get fieldNotes => 'Field notes';
  @override
  String countOf({required Object done, required Object total}) => '${done} of ${total}';
  @override
  String get progress => 'Tale progress';
  @override
  String get menu => 'Menu';
  @override
  String get proceed => 'Continue';
}

// Path: credits
class _Translations$credits$en extends Translations$credits$fr {
  _Translations$credits$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get author => 'Game design and story';
  @override
  String get artAndSound => 'Art and sound';
  @override
  String get artAndSoundCredits =>
      'The characters, sets and sound effects were made for the game. The six tale scores were written for the game using instruments from Frank Wen’s FluidR3 SoundFont. The lakeside clearing and the photograph of the tram depot were created with ImageGen.';
  @override
  String get fonts => 'Typefaces';
  @override
  String get fontCredits => 'Barlow Condensed by Jeremy Tribby\nSpectral by Production Type';
  @override
  String get fontLicense => 'SIL Open Font License 1.1';
  @override
  String get dedication => 'To everyone who ever waited their turn to tell a story.';
}

// Path: device
class _Translations$device$en extends Translations$device$fr {
  _Translations$device$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get emptyTrack => 'empty';
  @override
  String beat({required Object beat, required Object voice}) => 'Beat ${beat}, ${voice}';
  @override
  String wagonList({required Object caption, required Object wagons}) => '${caption}: ${wagons}';
  @override
  String rotateVane({required Object label, required Object heading}) => '${label}, facing ${heading}, turn a quarter';
  @override
  String get moon => 'Moon';
  @override
  String get rain => 'Rain';
  @override
  String get sun => 'Sun';
  @override
  String get terminus => 'TERMINUS';
  @override
  String get restart => 'Start over';
  @override
  String get referencePhoto => 'REFERENCE PHOTO';
  @override
  String fragment({required Object tile}) => 'Fragment ${tile}';
  @override
  String get readNotes => 'Read the notebook';
  @override
  String get opens => 'The mechanism gives way.';
  @override
  String get trainReady => 'The train is made up.';
  @override
  String get imageRestored => 'The picture comes back together.';
  @override
  String get routeComplete => 'The route is complete.';
  @override
  String get rollPlays => 'The roll plays straight through.';
  @override
  String get pathFound => 'You found the right way through.';
  @override
  String measureTitle({required Object vessel}) => 'MEASURE ${vessel}';
  @override
  String measureLabel({required Object vessel}) => 'Measure ${vessel}';
  @override
  String advanceDial({required Object label, required Object value}) => '${label}, ${value}, advance one notch';
  @override
  String checkpoints({required Object done, required Object total}) => 'MARKERS ${done} / ${total}';
  @override
  String get incoming => 'INCOMING · THE FIRST WAGON IS AT THE POINTS';
  @override
  String get siding => 'SIDING · THE LAST ONE IN COMES OUT FIRST';
  @override
  String get wrong => 'The mechanism resists. Check the clues, then try again.';
  @override
  String trail({required Object done, required Object total}) => 'Trail, ${done} markers of ${total}';
  @override
  String get wrongTrain => 'The train is made up, but not in order of arrival. Start over.';
  @override
  String get pathBlocked => 'The way is cut off.';
  @override
  String landmark({required Object mark}) => 'Marker ${mark} recognised.';
  @override
  String get emptySiding => 'The siding is empty.';
  @override
  String get emptyEntrance => 'No more wagons are waiting at the entrance.';
  @override
  String get missingLandmark => 'A marker is still missing before the exit.';
  @override
  String get tileBlocked => 'Only the pieces touching the empty square can slide.';
  @override
  String get falseTrail => 'That mark belongs to the false trail. You’re back at the start.';
  @override
  String get wrongRoute => 'The route arrives, but doesn’t pass the right points in the right order.';
  @override
  String get noReply => 'Just static. Try another preset.';
  @override
  String get heardCall => 'The signal holds. Someone answers.';
}

// Path: direction
class _Translations$direction$en extends Translations$direction$fr {
  _Translations$direction$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get east => 'East';
  @override
  String get south => 'South';
  @override
  String get north => 'North';
  @override
  String get west => 'West';
}

// Path: duel
class _Translations$duel$en extends Translations$duel$fr {
  _Translations$duel$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get stageRight => 'Right';
  @override
  String get holdFrequency => 'Hold';
  @override
  String get stageLeft => 'Left';
  @override
  String get bow => 'Bow';
  @override
  String get ring => 'Ring';
  @override
  String get left => 'Left';
  @override
  String get middle => 'Middle';
  @override
  String get right => 'Right';
  @override
  String get advance => 'Advance';
  @override
  String get freeze => 'Freeze';
  @override
  String get radioTitle => 'The jamming';
  @override
  String get stageTitle => 'The Mask’s step';
  @override
  String get circusTitle => 'Émile’s juggling act';
  @override
  String get noirTitle => 'Blanc’s flashes';
  @override
  String get forestTitle => 'The Shadow’s walk';
  @override
  String get stageRules =>
      'In the mirror, the Mask dances a phrase. Answer it move by move, swapping sides: stage left becomes stage right, and the other way round. The bow, in the centre, stays the same.';
  @override
  String get noirRules =>
      'Reach the seventh porch. Blanc winds his camera, aims, then fires twice in a row. Move while he reloads. When he aims, stand still: if you don’t move, you blend into the picture.';
  @override
  String get radioRules =>
      'A voice is jamming your bulletin. The ribbon shows how the signal will move: an arrow shifts it one notch up or down, a flat line leaves it where it is. Follow each arrow on the dial (after 3 comes 0). After six good settings, your bulletin gets through.';
  @override
  String get forestRules =>
      'Take the bell, then reach the exit. Every two steps, the Shadow moves one square towards you by the shortest way. When you ring the bell, the Shadow follows the echo for four moves instead of you.';
  @override
  String get circusRules =>
      'Three circles are drawn in the sawdust. Follow the trail of the ball coming down and stand in the circle where it will land. You have all the time you need to choose. Make nine catches in a row to finish the act.';
}

// Path: encounter
class _Translations$encounter$en extends Translations$encounter$fr {
  _Translations$encounter$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get stageRight => 'stage right';
  @override
  String get bow => 'bow';
  @override
  String get stageLeft => 'stage left';
  @override
  String get rulesTitle => 'Rules';
  @override
  String get cocking => 'Blanc winds';
  @override
  String get rearming => 'Blanc rewinds';
  @override
  String get watching => 'Blanc watches';
  @override
  String get aiming => 'Blanc aims · flash coming';
  @override
  String get listening => 'The Shadow is listening.';
  @override
  String echo({required Object steps}) => 'Echo · ${steps} steps';
  @override
  String get finish => 'See how the tale ends';
  @override
  String get caught => 'Missed · the confrontation starts over';
  @override
  String get doubleFlash => 'Two flashes in a row';
  @override
  String get clear => 'The way is clear.';
  @override
  String get retry => 'Retry the confrontation';
  @override
  String get rulesButton => 'Confrontation rules';
  @override
  String get approaching => 'The Shadow moves on your next step.';
  @override
  String chapter({required Object chapter}) => 'CONFRONTATION · ${chapter}';
  @override
  String get stageHint => 'Play the Mask’s phrase back, swapping stage left and stage right.';
  @override
  String get radioHint => 'Follow the first arrow on the transmission ribbon.';
  @override
  String get noirHint => 'Move between flashes. Freeze when Blanc aims.';
  @override
  String get forestHint => 'Bring the bell to the exit without letting the Shadow reach you.';
  @override
  String get circusHint => 'Follow the ball coming down. Pick the circle where it lands.';
  @override
  String reflection({required Object phrase, required Object step}) => 'Reflection: ${phrase}   ·   move ${step}';
  @override
  String channel({required Object channel, required Object ribbon}) => 'Channel ${channel}    ${ribbon}';
  @override
  String get forestSurvey =>
      'From here you can make out the little bell two steps to the east. The exit with the pennant is on the other side of the brambles, to the north-east. When you walk, the Shadow will move too.';
  @override
  String get start => 'Begin';
}

// Path: endings
class _Translations$endings$en extends Translations$endings$fr {
  _Translations$endings$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get returnToRadio => 'Go back to the radio';
  @override
  String get followHeadlights => 'Follow the headlights';
  @override
  String get answer => 'Tell the ending into the microphone';
  @override
  String get trapped =>
      'You close your mouth. That’s where Adrian’s voice came from. Yours is still calling for help inside the radio. Five friends wait for the rest of the story by the rekindled fire. The bus drives off empty.';
  @override
  String get radioCall => 'Can I borrow your place?';
  @override
  String get reflections => '\n\nIn the window, five reflections. Émile holds his photo by the corners. Rose has laid hers on her lap.';
  @override
  String get understood => 'His ring chimes on the fourth knock. You speak without pressing the button.';
  @override
  String get farewell => '\n\nOn the seat beside you, a yellow umbrella is held by a red thread. The driver’s radio speaks a single first name. Gently, you undo the knot.';
  @override
  String get leaveOn => 'Yes, leave it on, please.';
  @override
  String get last => 'I’ll go last.';
  @override
  String get echoVoice => 'Freddy, then Adrian';
  @override
  String get warning => 'You picture the boy sitting in your chair. If you lend him your voice, who’ll be left inside the radio in his place?';
  @override
  String get headlights => 'Through the open door the headlights of the bus light up the microphone on its hook.';
  @override
  String get answerAdrian => 'I heard you, Adrian.';
  @override
  String get silence => 'The static stops.';
}

// Path: errors
class _Translations$errors$en extends Translations$errors$fr {
  _Translations$errors$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get saveUnavailable => 'Saving is unavailable on this device.';
  @override
  String get soundtrack => 'Sound is unavailable on this device.';
  @override
  String get effects => 'Sound effects are unavailable on this device.';
  @override
  String get unreadableSave => 'The local save can’t be read. A new vigil is available.';
}

// Path: explore
class _Translations$explore$en extends Translations$explore$fr {
  _Translations$explore$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String passage({required Object destination}) => 'Way to ${destination}';
  @override
  String get witness => 'Witness';
  @override
  String get camp => 'Vigil';
  @override
  String quotation({required Object speech}) => '“${speech}”';
  @override
  String get speak => 'Talk';
  @override
  String get openNotebook => 'Open the notebook';
  @override
  String get openBag => 'Open the bag';
  @override
  String get observe => 'Look around';
  @override
  String get memento => 'Keepsake found';
  @override
  String get noted => 'Written in the notebook';
  @override
  String holding({required Object item}) => 'In hand · ${item}';
  @override
  String bag({required Object count}) => 'Bag · ${count}';
  @override
  String unlocked({required Object place}) => 'New place open: ${place}';
  @override
  String chapterTitle({required Object chapter, required Object title}) => '${chapter} · ${title}';
  @override
  String get returnToFire => 'Go back to the fire.';
  @override
  String get missingClue => 'A detail is still missing from the notebook.';
  @override
  String get getCloser => 'Get closer to examine this.';
  @override
  String get hide => 'Hide';
  @override
  String get leaveHiding => 'Come out of hiding';
  @override
  String get footsteps => 'Footsteps are coming. Hide or leave the room.';
  @override
  String get hidden => 'You hold your breath.';
  @override
  String get spotted => 'The figure saw where you’re hiding. It’s coming for you.';
  @override
  String get caught => 'The figure grabs you. You come to somewhere else.';
  @override
  String get passedBy => 'The figure has gone.';
  @override
  String get locked => 'This door won’t open yet.';
  @override
  String get sideKeyboardHint => 'Walk to the ticket in the gutter with ← or →.';
  @override
  String get sideTouchHint => 'Touch the ground near the ticket, in the gutter.';
  @override
  String get sideProwler => 'Someone has come in. Hide, or leave the room.';
  @override
  String get lanternOn => 'Light the lantern';
  @override
  String get lanternOff => 'Put out the lantern';
  @override
  String get lanternOut => 'The lantern goes out. Stand under a lamp to recharge it.';
  @override
  String get darkKeyboardHint => 'It’s dark. F puts out your lantern to hide you.';
  @override
  String get darkTouchHint => 'It’s dark. Put out your lantern to hide.';
  @override
  String lanternLeft({required Object percent}) => 'Lantern: ${percent}%';
  @override
  String get inTheDark => 'A shape, in the dark';
  @override
  String get nothingNearby => 'Nothing to examine nearby.';
  @override
  String get clue => 'Unsettling detail';
  @override
  String get cameo => 'The prompter’s page';
  @override
  String steps({required Object done, required Object total}) => 'Objectives done · ${done}/${total}';
  @override
  String get readKeyboard => 'The ticket is at your feet. Press E to read it.';
  @override
  String get readTouch => 'Touch the ticket at your feet to read it.';
  @override
  String get returnForTicket => 'Rose’s ticket is still in the gutter of the alley.';
  @override
  Map<String, String> get huntStart => {
    'noir': 'Blanc has noticed his badge is missing. He’s searching your office, Rose’s building and last night’s places.',
    'stage': 'In the back row, a seat folds up. The Mask is looking for its understudy on stage and in the wings.',
    'forest': 'When you turn around, the islet is empty. The Shadow has crossed the river: it prowls the woods and the ranger posts.',
    'circus': 'A laugh passes behind the canvas. The great clown has left his frame: he paces the ring, the workshops and the showmen’s yard.',
    'radio': 'The tubes are warming up. In the station corridors, someone walks in step with you and stops when you stop.',
  };
  @override
  Map<String, String> get huntEnd => {
    'noir': 'Blanc has stopped searching. He’s waiting for you in the alley, under his umbrella.',
    'stage': 'The wings fall silent. The Mask is waiting on stage, for the bow.',
    'forest': 'The Shadow’s footsteps fade toward the river. The trail is clear.',
    'circus': 'The laughter dies in the aisles. The great clown is waiting for you at the circle of the last laugh.',
    'radio': 'The hiss stops in the loudspeakers. The station corridors fall silent.',
  };
  @override
  String get footstepsFlee => 'Footsteps approaching. Nowhere to hide. Get out!';
  @override
  String get prowlerFlee => 'Someone’s here. Run for the exit!';
  @override
  String get keyInBag => 'The bedroom key is in your bag.';
  @override
  String get useKey => 'Use the key';
  @override
  String get trace => 'Find Rose’s ticket.';
  @override
  String get report => 'Talk to the lieutenant in the alley.';
  @override
  String get hail => 'Freddy! Is that Rose’s ticket?';
  @override
  String get missingOfficer => 'The lieutenant in the alley took the last call from the tram.';
  @override
  String get missingMap => 'The tram map is on the office wall.';
  @override
  String get combineHint => 'Choose “Combine” in the bag to put two items together.';
  @override
  String get turn => 'Turn ticket over';
  @override
  String get tram => 'TRAMWAY  ·  SINGLE';
  @override
  List<String> get stops => [
    'Elms',
    'Bridge',
    'Bells',
    'Depot',
  ];
  @override
  List<String> get landmarks => [
    'Theatre',
    'Market hall',
  ];
  @override
  String get hand => '“I get off at the last stop before the depot.”';
  @override
  String get replayScene => 'Replay scene';
  @override
  String get returnHint => 'Amber bubbles mark new questions by the fire.';
  @override
  String get checkFriend => 'Try to wake one of your friends.';
  @override
  List<String> get cast => [
    'Dawn wakes the Bird',
    'The Bird wakes the King',
    'The King calls the Night',
  ];
  @override
  List<String> get trees => [
    'A    Alder · water’s edge',
    'B    Birch · in the middle',
    'C    Cedar · far bank',
  ];
  @override
  List<String> get fares => [
    'Star   3 sous',
    'Moon   2 sous',
    'Sun   5 sous',
    'Performers   2 moons and 1 star',
  ];
  @override
  List<String> get channels => [
    '1   Weather    ·    Channel 2',
    '2   Harbour    ·    Channel 4',
    '3   Studio    ·    Channel 6',
  ];
  @override
  List<String> get lights => [
    'Billy’s bow',
    'Only the centre stays lit.',
    'Follow the chalk to the tent.',
  ];
}

// Path: guide
class _Translations$guide$en extends Translations$guide$fr {
  _Translations$guide$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get bagKey => 'bag';
  @override
  String get locationsKey => 'places';
  @override
  String get itemsTitle => 'Objects';
  @override
  String get journalKey => 'notebook';
  @override
  String get chaseTitle => 'The hunt';
  @override
  String get gesturesKey => 'moves';
  @override
  String get spaceKey => 'Space';
  @override
  String get walkKey => 'walk';
  @override
  String get inspectTitle => 'Examine';
  @override
  String get waitKey => 'wait';
  @override
  String get saveTitle => 'Saving';
  @override
  String get walkTitle => 'Moving around';
  @override
  String get duelsTitle => 'Confrontations';
  @override
  String get inspectKey => 'examine, talk';
  @override
  String get hideKey => 'hide';
  @override
  String get lanternKey => 'lantern';
  @override
  String get lanternTitle => 'Lantern';
  @override
  String get lantern =>
      'Some rooms are pitch dark. You can only see under the lamps and in the glow of your lantern. It fades as you walk and recharges under a lamp. Put out, it hides you from the monster, but you have to feel your way to objects.';
  @override
  String get reachKey => 'reach a numbered clue';
  @override
  String get lake => 'A vigil at Bluestock Lake';
  @override
  String get save => 'Your position and discoveries are saved as you go. After your first return to the fire, “Tales heard” lets you replay a story.';
  @override
  String get items => 'What you find goes into your bag. Tap an item in the bag to hold it, then tap what you want to use it on. “Combine” puts two items together.';
  @override
  String get duels => 'Each storyteller has their monster. Time only moves when you act: read the signs, then make your move. If the confrontation goes wrong, it starts again on the spot.';
  @override
  String get journal => 'The notebook keeps your observations and your objective. Every mechanism can be retried as often as you need. A personal keepsake is hidden in each tale.';
  @override
  String get inspect => 'Tap an object or a person to walk up to it. Tap the eye to look around you. In the settings, diamonds can mark the things to examine.';
  @override
  String get walk =>
      'Tap the ground to walk. At the fire, tap a friend to go over to them. In the tales, doors and the edges of the scene lead to the next places. When nothing is chasing you, the “Places” menu takes you back to somewhere you have been.';
  @override
  String get chase =>
      'At some point in each tale, the monster starts searching for you in the places with no witness. The notebook shows where it prowls. Footsteps behind a door warn you, then the edge of the screen turns red. Hide (hiding places are marked with pale corners) or leave the room. If it sees you hide, it will drag you out. You can turn the chase off in the settings.';
  @override
  String get walkKeys => 'A D';
  @override
  String get walkKeyboard =>
      'Walk with the arrow keys. At the fire, go up to a friend to talk. In the tales, doors connect the rooms. When nothing is chasing you, the “Places” menu takes you back to somewhere you have been.';
  @override
  String get inspectKeyboard => 'Walk up and press E to examine an object or talk to someone. The eye looks around you. In the settings, diamonds can mark objects and show their numbers.';
  @override
  String get principleTitle => 'The idea';
  @override
  String get principle =>
      'Around the fire, five friends each tell a killer story. Each storyteller lends you their part: you explore their tale, solve its puzzles and face its monster. Between tales, talk to the others. The unsettling details you notice in the stories open up new questions.';
  @override
  String get escapeKey => 'Esc';
}

// Path: inquiry
class _Translations$inquiry$en extends Translations$inquiry$fr {
  _Translations$inquiry$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  Map<String, ExchangeText> get cases => {
    'alibi': _Translations$inquiry$cases$alibi$en._(_root),
    'rose': _Translations$inquiry$cases$rose$en._(_root),
    'seam': _Translations$inquiry$cases$seam$en._(_root),
    'testimony': _Translations$inquiry$cases$testimony$en._(_root),
    'ferry': _Translations$inquiry$cases$ferry$en._(_root),
    'passenger': _Translations$inquiry$cases$passenger$en._(_root),
    'photographer': _Translations$inquiry$cases$photographer$en._(_root),
    'convoy': _Translations$inquiry$cases$convoy$en._(_root),
    'engineer': _Translations$inquiry$cases$engineer$en._(_root),
    'curfew': _Translations$inquiry$cases$curfew$en._(_root),
    'radio': _Translations$inquiry$cases$radio$en._(_root),
  };
  @override
  String get show => 'Present this detail';
  @override
  String get consider => 'That means…';
  @override
  String get back => 'Listen again';
  @override
  String get copy => 'Copy';
  @override
  String get wax => 'Wax';
  @override
  String get listen => 'Listen to all three sections';
  @override
  String get operatorName => 'Emergency line';
  @override
  String get pocket => 'Evidence';
  @override
  String get tape => 'Your voice on the radio';
  @override
  List<List<String>> get returns => [
    [
      'Billy, Jason, Michael and me. Who am I missing?',
      'Point here',
      'One, two, three, four… No. There were four of us. Why did Blanc cut this boy out?',
      'So people would say he was never there. Rose refused. That’s why he killed her.',
    ],
    [
      'Adrian, you saw me fall? Show me where.',
      'Mark step',
      'I saw you miss the ninth step from the back row. You laughed before you cried.',
      'Wait… The boy in the photo, in the back row… Was that you?',
    ],
    [
      'Mum saved me in the flood. I was alone in the boat.',
      'Bring the two marks together',
      'Jason, you just said his name. Adrian. He’s sitting right there.',
      'Adrian? I… Why can’t I see you on the quay any more?',
    ],
    [
      'My coin’s gone. Adrian, would you know the hand that hid you?',
      'Show',
      'Rose kept your picture. Émile hid you in his crate. They were both protecting you, Adrian.',
      'What about you, Michael? Can I keep your coin?',
    ],
    [
      'At midnight they cut me off before my name. Are you listening?',
      'Lift Adrian’s finger off the button',
      '… and tomorrow, clear skies over the lake…',
      'You lent me your seat. Now even when you go quiet, I can tell my story in your voice.',
    ],
  ];
  @override
  String get badge => 'Show the broken point';
  @override
  String get deny => 'A silhouette and a glint. Is that all you’ve got, Freddy?';
  @override
  String get order => 'The times, Freddy. Read the times.';
  @override
  String get point => 'One point missing, all right. Have you got the badge to compare it with, Freddy?';
  @override
  List<String> get sounds => [
    'The same hiss on both takes.',
    'One breath on the copy. Four on wax.',
    'The copy cuts out. Four knocks on wax. The last one rings.',
  ];
  @override
  Map<String, String> get after => {
    'blanc': 'Show me a broken point on a scrap of paper if you like. I’m going home.',
    'rose': 'You found his face… Don’t let him slip out of the picture again.',
    'usher': 'You’ve got her card. I’ll let you take her the flowers, Billy.',
    'ferry': 'Adrian. This time I’ll paint his name on the quay.',
    'tailor': 'Don’t shut the door. Let him breathe, just like Émile did.',
    'engineer': 'I never erased that last take. Even when they told me to.',
  };
  @override
  String get unfold => 'Unfold the page';
  @override
  String get fold => 'Fold back';
  @override
  Map<String, List<String>> get papers => {
    'noir_clock': [
      'Last departure  ·  6:10',
      'After the last stop, send the tram back to the depot. Otherwise I can’t get into the studio.\nRose',
    ],
    'noir_signals': [
      'Elms    •\nBridge    • •\nBells    ━',
      'Last trip     ━      •      • •',
    ],
    'stage_mirror': [
      'I raise my right hand. My reflection raises its left.',
      'In the centre we bow together.\nLise',
    ],
    'stage_lise': [
      'Don’t be ashamed to clap when you’re scared.',
      'I clap too, to check I still have hands.\nLise',
    ],
    'stage_lining': [
      'Silver    ·    linen\nCopper    ·    silk\nGold    ·    wool',
      'Hems, left to right\nKing   ·   Bird   ·   Moon',
    ],
    'forest_ledger': [
      'Footbridge under water. Cross by the stones.',
      'Alder first, then cedar. Never touch the birch on the island.',
    ],
    'forest_wind': [
      'Nursery weathervanes\nEach tree has a favourite wind.',
      'Birch   ↑   north\nAlder   ←   west\nCedar   →   east',
    ],
    'circus_diary': [
      'Let me keep one photo where I’m frowning.',
      'Just one.',
    ],
    'radio_manual': [
      'Night setting\n2   ·   0   ·   3',
      'Return from the archives\n○ ─────── ○',
    ],
    'radio_weather': [
      'Lake   −1\nWind   +2\nRain   −3',
      'For the night channel, ignore the signs.',
    ],
    'radio_calls': [
      'Small plug   ·   lake\nMedium   ·   switchboard\nLarge   ·   archives',
      'Last call\nSwitchboard → Archives → Lake',
    ],
    'dawn_label': [
      'Two lines are still replaying the midnight tests.',
      'Before sending anyone out on the road, ask the person on the line what they can see from their window.',
    ],
  };
  @override
  String get confession => 'I killed Rose to get rid of that print. And here you are making another one.';
  @override
  List<String> get stations => [
    'The jetty',
    'The lookout',
    'The studios',
  ];
  @override
  Map<String, String> get reactions => {
    'stage_lise': 'The next line… That’s my handwriting.',
    'circus_diary': 'Someone painted his smile back on. In every photo.',
  };
}

// Path: journal
class _Translations$journal$en extends Translations$journal$fr {
  _Translations$journal$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get current => 'IN PROGRESS';
  @override
  String get understood => 'WHAT YOU HAVE WORKED OUT';
  @override
  Map<String, String> get insights => {
    'tales': 'At the fire, each friend tells a story. You play the part they give you.',
    'photo': 'Five names on the back of the class photo. The last is almost rubbed away.',
    'rose': 'Blanc wanted the boy cut out. Rose refused and meant to report him.',
    'motive': 'Blanc killed Rose to destroy the print that proved the boy was there.',
    'four': 'Freddy remembers four children including himself. The photo shows five.',
    'missing': 'Did someone erase the boy from their memories too?',
    'fall': 'Billy thought he was alone. Adrian knows the exact step he fell on.',
    'witness': 'Could the boy in the picture have seen Billy fall?',
    'passenger': 'The ferrywoman brought two boys to the quay, Jason and Adrian.',
    'forgot': 'At the fire, Jason no longer remembers Adrian in the boat.',
    'hidden': 'Rose kept his face in the picture. Émile hid him in the organ crate.',
    'silence': 'At midnight the station cut out just before Adrian’s name. The wax kept turning.',
    'borrow': 'Adrian’s lips are shut. Your voice keeps going on the radio.',
    'seat': 'If you lend him your voice, who will be left on the radio?',
    'umbrella': 'Freddy’s yellow umbrella from the office turns up at the circus.',
    'thread': 'A spool of red thread at the depot and in coat no. 5.',
    'prompter': 'The Prompter changes jobs and always counts one extra person.',
  };
  @override
  String get keepsakes => 'KEEPSAKES FROM THE VIGIL';
  @override
  String get empty => 'Your first observations will be written down here.';
  @override
  String get remarks => 'WHAT DOESN’T ADD UP';
  @override
  String get hunt => 'SOMEONE’S LOOKING FOR YOU';
  @override
  String prompter({required Object met, required Object total}) => 'THE PROMPTER’S NOTEBOOK · ${met}/${total}';
  @override
  List<String> get groups => [
    'Facts',
    'Contradictions',
    'Theories',
  ];
}

// Path: juggling
class _Translations$juggling$en extends Translations$juggling$fr {
  _Translations$juggling$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get pink => 'pink';
  @override
  String get rising => 'rises';
  @override
  String get amber => 'amber';
  @override
  String get fromLeft => 'from the left';
  @override
  String get fromRight => 'from the right';
  @override
  String get fromCenter => 'from the centre';
  @override
  String get toLeft => 'the left';
  @override
  String get toCenter => 'the centre';
  @override
  String get toRight => 'the right';
  @override
  String get turquoise => 'turquoise';
  @override
  String get falling => 'comes down';
  @override
  String get apex => 'goes over the top';
  @override
  String flight({required Object origin, required Object ball, required Object motion, required Object destination}) => 'Thrown ${origin}, the ${ball} ball ${motion} toward ${destination}.';
}

// Path: menu
class _Translations$menu$en extends Translations$menu$fr {
  _Translations$menu$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get replayStory => 'Replay this tale';
  @override
  String get replayPrompt => 'Start the tale over?';
  @override
  String get replaceCheckpoint => 'Your current checkpoint will be replaced. The keepsakes you found and the tales you opened stay in your notebook.';
}

// Path: prologue
class _Translations$prologue$en extends Translations$prologue$fr {
  _Translations$prologue$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get skip => 'Skip the prologue';
  @override
  String get join => 'Join the fire';
  @override
  String get bus => 'Last stop! I’ll be back at dawn.';
  @override
  String get walk => 'Hold ↑ or → to walk to the fire.';
  @override
  String get touch => 'Tap the fire to join the others.';
  @override
  String get driver => 'The driver';
}

// Path: rails
class _Translations$rails$en extends Translations$rails$fr {
  _Translations$rails$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get departure => 'Departure';
  @override
  String get arrival => ' → arrival';
  @override
  String get interrupted => ' · interrupted';
  @override
  String get branchUp => 'upper branch';
  @override
  String get branchDown => 'lower branch';
  @override
  String plan({required Object trip}) => 'Track plan. Route: ${trip}';
  @override
  String station({required Object code, required Object name}) => '${code} · ${name}';
  @override
  String switchTrack({required Object label, required Object branch}) => '${label}, ${branch}, switch';
}

// Path: response
class _Translations$response$en extends Translations$response$fr {
  _Translations$response$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get haveBell => 'You’re carrying the bell.';
  @override
  String get bellSouth => 'The bell is to the south.';
  @override
  String get reflected => 'The reflection follows your move.';
  @override
  String get cameraWinds => 'Blanc winds his camera.';
  @override
  String get needBell => 'You have to bring back the bell.';
  @override
  String echoSteps({required Object steps}) => 'The echo lasts ${steps} more steps.';
  @override
  String get brambles => 'Brambles block the way.';
  @override
  String get aligned => 'Your silhouettes overlap.';
  @override
  String get nextPorch => 'You pass under the next porch.';
  @override
  String get intoShadow => 'You step into the shadow of the hood.';
  @override
  String get circusComplete => 'Émile takes off his hat. The ring is yours.';
  @override
  String get juggled => 'You throw the ball back up. Another one is already coming down.';
  @override
  String get transmitted => 'One word of your weather report gets through.';
  @override
  String get escapedFlash => 'The shutter snaps. Your silhouette stays invisible.';
  @override
  String get bellEcho => 'The bell’s echo goes off the other way.';
  @override
  String get maskCaught => 'The Mask takes your place. Stage left answers stage right, and stage right answers stage left.';
  @override
  String get shadowCaught => 'The Shadow catches up with you. Ring the bell to get ahead.';
  @override
  String get droppedBall => 'The ball bounces in the sawdust. Its trail shows which side it comes down on.';
  @override
  String get jammed => 'The voice drowns out your call. The first arrow on the ribbon shows the next shift.';
  @override
  String get exposed => 'The flash fixes you on the paper. Next time, keep still when Blanc aims or readies his second flash.';
}

// Path: settings
class _Translations$settings$en extends Translations$settings$fr {
  _Translations$settings$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get licenses => 'Licences';
  @override
  String get loadingLicenses => 'Reading licences';
  @override
  String get audio => 'Ambience and sound effects';
  @override
  String get markers => 'Diamonds over objects';
  @override
  String get chase => 'Hunt while exploring';
  @override
  String get chaseDescription => 'The monster looks for you at certain moments of the tale.';
  @override
  String get licensesFailed => 'The licences couldn’t be read. Close this panel to try again.';
  @override
  String get language => 'Language';
  @override
  String deviceLanguage({required Object language}) => 'Same as device (${language})';
}

// Path: staging
class _Translations$staging$en extends Translations$staging$fr {
  _Translations$staging$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get stop => 'Stop walking';
  @override
  String get turn => 'Turn the photo over';
  @override
  String get fit => 'Fit the portrait';
  @override
  String get lift => 'Lift the portrait';
  @override
  String get wind => 'Turn the disc';
  @override
  String get advance => 'Walk forward';
  @override
  String get retreat => 'Step back';
  @override
  String get cross => 'Cross over';
  @override
  String get enterPhoto => 'Step into the photograph';
  @override
  String get joinRose => 'Join Rose';
  @override
  String get walk => 'Walk to the microphone or the headlights.';
  @override
  String get recall => 'Read the scene';
  @override
  String get tryAgain => 'Try again. The first move is safe.';
  @override
  String get question => 'Was she alone?';
  @override
  String get denial => 'I didn’t see anyone.';
  @override
  String get rose => 'Rose…?';
  @override
  String get hero => 'You';
  @override
  Map<String, String> get lines => {
    'noir_phone': 'Bells market hall, copy that. No. 17 is open.',
    'noir_clip': 'The photo’s slipping…',
    'noir_key': 'Rose wrote “For the one who starts again”.',
    'noir_letter': 'A note from Rose: close the shutters before reading.',
    'noir_door': 'That smell of darkroom chemicals…',
    'noir_shutters': 'Four dots on the paper.',
    'noir_foot': 'The prints lead out onto the landing.',
    'noir_breaker': 'The lights are back.',
    'noir_latch': 'It slides!',
    'noir_badge': 'Blanc’s badge. One point’s broken off.',
    'noir_mirror': 'Blanc circled 6:11. “Before the whistle.”',
    'noir_jar': 'Rose wants four units in A.',
    'noir_bath': 'Another row of windows… I’ll keep the plate.',
    'noir_caption': 'A little hand on the back window. “Try again with the plate.”',
    'noir_dispatch': 'The tram’s back at the depot. The way to the studio is clear.',
    'noir_camera': 'The collar lines up perfectly.',
    'noir_chair': 'A child’s chair, with Adrian’s name on it.',
    'stage_bell': 'Curtain up!',
    'stage_moon': 'The moon… The other half of the ticket!',
    'stage_lift': 'Understudy? I’ll let the ladder down.',
    'stage_marks': 'Moon, row 2. Bird, row 5. King, row 3.',
    'stage_score': 'For the bow, only the centre stays lit.',
    'stage_diagram': 'They rehearse in total darkness.',
    'stage_practice': 'There! Steps down to the pit.',
    'stage_piano': 'Who’s coming up to take a bow?',
    'stage_tribute': 'The Mask stopped… He can’t steal Lise’s bow now.',
    'stage_model': 'A door between the shadows.',
    'stage_cast': 'Silver Moon. Gold Bird. Copper King.',
    'stage_coat': 'Lise’s steps, sewn into the lining!',
    'stage_cue': 'The studio door swings ajar.',
    'forest_boots': 'Mum’s soles are dry.',
    'forest_drawer': 'North, the path to the ford.',
    'forest_cross': 'On the island… That looks like Mum’s arm.',
    'forest_whistle': 'My echo answers before I finish.',
    'forest_call': 'The jays scatter above the lookout.',
    'forest_bearings': 'There’s the ladder, between the branches.',
    'forest_lure': 'The Shadow turns to the river.',
    'forest_depth': 'The flood came up to my chest.',
    'forest_level': 'The trail colours are still on the float.',
    'forest_seed': 'In order: alder, birch, cedar.',
    'forest_plant': 'The path to the shelter is dry.',
    'circus_till': 'Stay after the last show.',
    'circus_palette': 'Moon wears a tear, Sun a crown, Rain a spiral.',
    'circus_pendulum': 'The stools are turning!',
    'circus_rehearse': 'A trapdoor under the ring…',
    'circus_strip': 'Two tears, a spiral, a crown.',
    'circus_box': 'The hall of mirrors opens.',
    'circus_nose': 'A name inside the red nose. Émile.',
    'circus_name': 'I’m finishing my act.',
    'circus_ticket': 'Blue for costumes, yellow for stands, red for the organ.',
    'circus_pipes': 'On the departure music, “For the little one.”',
    'circus_song': 'A negative in the organ crate!',
    'circus_silks': 'Organ first, then costumes, then stands.',
    'circus_wagons': 'The train’s heading for the terminus.',
    'radio_buoy': 'Five notches. “One of the names never went out on air.”',
    'radio_switch': 'The last voice came from the archives.',
    'radio_headset': 'Red thread on the headset. The plug’s been cut off.',
    'radio_catalog': 'Lake, drawer 3. Rain, 1. Wind, 7.',
    'radio_cabinet': 'The night watch manual!',
    'radio_tune': 'The studio lights come on.',
    'radio_mic': 'This is Radio Bluestock… The mast hatch just opened.',
    'radio_patch': 'A light underwater.',
    'radio_pulse': 'Pulses at 1, 4, 6 and 10 seconds.',
    'radio_pulsecode': 'The mail drawers just sprang open.',
    'dawn_embers': 'A word drops out each time.',
    'dawn_play': 'The shadow points to Jason’s trail.',
    'dawn_cross': 'Michael’s caravan!',
    'dawn_wheel': 'Michael’s coin. Tails.',
  };
  @override
  Map<String, String> get voices => {
    'noir_phone': 'Dispatch',
    'stage_lift': 'The stagehand',
    'circus_till': 'The puppet',
    'circus_name': 'Émile',
  };
  @override
  String get grooves => '“Listen to the gaps, from the centre out.”';
  @override
  Map<String, String> get challenge => {
    'noir': 'Hand over that negative, Freddy!',
    'stage': 'Show me your reflection, Billy.',
    'forest': 'Mum’s bell… The Shadow’s coming back!',
    'circus': 'Help me, Michael. Keep a ball in the air and they’ll think I’m smiling.',
    'radio': 'My lips move. So do his.',
  };
  @override
  List<String> get times => [
    '6:11',
    '6:12',
    '6:13',
  ];
  @override
  List<String> get revelation => [
    'You can’t cut him out this time, Blanc.',
    'Lise… I know that step.',
    'Mum’s bell, behind the hollow yew.',
    'Nobody painted a smile on him in this print.',
    'Adrian? Are you still there?',
  ];
  @override
  String get compare => 'Line up the marks';
  @override
  String get separate => 'Separate the marks';
  @override
  String get nextStep => 'Take the next step';
  @override
  String get again => 'Start again';
  @override
  String get mirrorNote => 'Lise does the opposite of her reflection, except when she bows.';
  @override
  String get inscription => 'For Michael.';
  @override
  String get playTape => 'Play side B';
  @override
  String get invite => '“Adrian, you can speak too.”';
  @override
  String get unfold => 'Unfold the letter';
  @override
  String get fold => 'Fold the letter';
  @override
  String get address => 'For Freddy, Billy, Jason and Michael';
  @override
  String get unfinished => 'If I can’t tell stories, I’ll be the one who listens. If nobody listens to me, where do I go?';
  @override
  List<List<String>> get openingSpeakers => [
    [
      '',
      'The lieutenant',
    ],
    [
      'The stage manager',
    ],
    [
      '',
      'Mum',
    ],
    [
      'The ringmaster',
      'The puppet',
    ],
    [
      '',
      'Adrian',
    ],
    [
      '',
      'Young Adrian · on the radio',
    ],
  ];
  @override
  List<List<String>> get closingSpeakers => [
    [
      'The lieutenant',
      'Adrian',
    ],
    [
      'Billy',
      'Billy',
      'Adrian',
      'Billy',
    ],
    [
      'Mum',
      'Jason',
      'You',
    ],
    [
      'Émile',
      '',
    ],
    [
      'Adrian',
      'Adrian',
    ],
  ];
  @override
  String get heard => 'He heard me.';
  @override
  String get lighthouse => 'The lighthouse';
}

// Path: stories
class _Translations$stories$en extends Translations$stories$fr {
  _Translations$stories$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  late final _Translations$stories$circus$en circus = _Translations$stories$circus$en._(_root);
  @override
  late final _Translations$stories$dawn$en dawn = _Translations$stories$dawn$en._(_root);
  @override
  late final _Translations$stories$forest$en forest = _Translations$stories$forest$en._(_root);
  @override
  late final _Translations$stories$noir$en noir = _Translations$stories$noir$en._(_root);
  @override
  late final _Translations$stories$radio$en radio = _Translations$stories$radio$en._(_root);
  @override
  late final _Translations$stories$stage$en stage = _Translations$stories$stage$en._(_root);
}

// Path: title
class _Translations$title$en extends Translations$title$fr {
  _Translations$title$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get lake => 'BLUESTOCK LAKE';
  @override
  String get start => 'New game';
  @override
  String get resume => 'Return to the fire';
  @override
  String get restartPrompt => 'Start the vigil over?';
  @override
  String get restartMessage => 'You’ll start again from the first tale. Your progress and the keepsakes you found will be erased.';
  @override
  String get restartAction => 'Start over';
  @override
  String get cover => 'FIVE LITTLE\nKILLER STORIES';
  @override
  String checkpoint({required Object time, required Object who}) => '${time} · ${who}';
  @override
  String get tagline => 'There’s still a seat by the fire.';
}

// Path: travel
class _Translations$travel$en extends Translations$travel$fr {
  _Translations$travel$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get youAreHere => 'You are here';
  @override
  String get unlockHint => 'New passages will open as you make discoveries.';
  @override
  String get danger => 'The footsteps are very close. To get out, walk to a door or wait for them to fade.';
}

// Path: vigil
class _Translations$vigil$en extends Translations$vigil$fr {
  _Translations$vigil$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get previous => 'Previous choice';
  @override
  String get following => 'Next choice';
  @override
  String get seat => 'Place';
  @override
  String get stair => 'Step';
  @override
  String get playFor => 'Play it';
  @override
  List<String> get wrongFace => [
    'That’s Billy. We had to promise him the spot on the end.',
    'Jason, with his collar all crooked.',
    'Michael. He kept pulling faces between shots.',
    'That’s me. See the sleeve on my right?',
  ];
  @override
  List<String> get wrongStair => [
    'Higher up. I was past halfway.',
    'Lower down. There were four steps left to the stage.',
  ];
  @override
  List<String> get wrongGift => [
    'I saw that nose at the bottom of the crate. But who hid me there?',
    'That thread held the coin. Did you keep anything from the photographer?',
  ];
  @override
  List<String> get wrongTape => [
    'That’s the hiss on the line. Let me hear the end.',
    'Four breaths, yes. And when they stop?',
  ];
  @override
  String get hear => 'Play me the bit where it rings.';
  @override
  List<String> get watch => [
    'Since you asked about that photo, I’ve been watching Adrian. He watches me count.',
    'I used to get a laugh out of that fall. Hard to do tonight.',
    'I can see him sitting right there. When I picture the boat, he’s gone.',
    'Remember my trick? My pocket’s still empty.',
    'You can sit here. They’ve all moved away a bit.',
  ];
  @override
  String get skip => 'Skip scene';
  @override
  String get again => 'Replay ending';
  @override
  String get closeUp => 'Reconstruct';
  @override
  String get run => 'Run the film';
  @override
  List<String> get moment => [
    'Rose is standing at the whistle.',
    'Her umbrella falls.',
    'The flash catches a badge.',
  ];
  @override
  String get back => 'Previous frame';
  @override
  String get ahead => 'Next frame';
  @override
  String get pause => 'Freeze frame';
  @override
  List<String> get warm => [
    'Is that the log creaking or is it you, Billy?',
    'Here, borrow my seat and find out!',
  ];
}

// Path: camp.talks.noir_photo
class _Translations$camp$talks$noir_photo$en extends Translations$camp$talks$noir_photo$fr with CampTalkText {
  _Translations$camp$talks$noir_photo$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Do you recognise everyone in the photo?';
  @override
  String get reply => 'Left to right, Billy, Jason, Michael and me. I can even tell you who forgot to comb his hair.';
  @override
  String get note => 'Freddy says his class photo shows four children. In his tale, it bore five names.';
}

// Path: camp.talks.noir_crockery
class _Translations$camp$talks$noir_crockery$en extends Translations$camp$talks$noir_crockery$fr with CampTalkText {
  _Translations$camp$talks$noir_crockery$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Was Rose expecting a child for dinner?';
  @override
  String get reply => 'Every night at seven she’d set the table for two. I lived opposite. I never saw the little boy come.';
  @override
  String get note => 'Rose set a place for a boy Freddy never saw turn up.';
}

// Path: camp.talks.noir_versions
class _Translations$camp$talks$noir_versions$en extends Translations$camp$talks$noir_versions$fr with CampTalkText {
  _Translations$camp$talks$noir_versions$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Does Freddy always tell this story?';
  @override
  String get reply => 'Every summer. Usually there’s no boy on the tram. Blanc kills Rose, Freddy arrests him, and that’s it.';
  @override
  String get note => 'According to Jason, the boy on the tram doesn’t appear in any other version of Freddy’s story.';
}

// Path: camp.talks.noir_lake
class _Translations$camp$talks$noir_lake$en extends Translations$camp$talks$noir_lake$fr with CampTalkText {
  _Translations$camp$talks$noir_lake$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'What are you looking at, out on the lake?';
  @override
  String get reply => 'The waves. My mother used to say the seventh always brings something back.';
}

// Path: camp.talks.noir_rain
class _Translations$camp$talks$noir_rain$en extends Translations$camp$talks$noir_rain$fr with CampTalkText {
  _Translations$camp$talks$noir_rain$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Were you scared?';
  @override
  String get reply => 'I was mostly scared he’d do all the tram stops. Last summer we got the whole trip back as well.';
}

// Path: camp.talks.noir_umbrella
class _Translations$camp$talks$noir_umbrella$en extends Translations$camp$talks$noir_umbrella$fr with CampTalkText {
  _Translations$camp$talks$noir_umbrella$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Did anyone have a yellow umbrella, at school?';
  @override
  String get reply => 'Adrian. He used to open it in class so people would leave him alone. I thought nobody else remembered.';
  @override
  String get note => 'Michael remembers Adrian’s yellow umbrella, at school. The one in Freddy’s office had stayed dry.';
}

// Path: camp.talks.noir_tram
class _Translations$camp$talks$noir_tram$en extends Translations$camp$talks$noir_tram$fr with CampTalkText {
  _Translations$camp$talks$noir_tram$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Have you ever taken that tram?';
  @override
  String get reply => 'There hasn’t been a tram in Bluestock for a long time. But I like the idea of someone waiting for me in the last car.';
}

// Path: camp.talks.noir_spool
class _Translations$camp$talks$noir_spool$en extends Translations$camp$talks$noir_spool$fr with CampTalkText {
  _Translations$camp$talks$noir_spool$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Where did your spool of red thread come from?';
  @override
  String get reply => 'I found it in the grass tonight. It was already cut.';
  @override
  String get note => 'Adrian says he found his spool in the grass. At the depot, the thread had been cut with a knife, and the tag said “Return to A.”';
}

// Path: camp.talks.stage_stairs
class _Translations$camp$talks$stage_stairs$en extends Translations$camp$talks$stage_stairs$fr with CampTalkText {
  _Translations$camp$talks$stage_stairs$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'How did you break your leg?';
  @override
  String get reply => 'Dress rehearsal. My first time without a prompt. I was so proud I ran out to take my bow. I always thought it was the last step.';
  @override
  String get note => 'Billy thought he fell on the last step. Adrian remembers the ninth.';
}

// Path: camp.talks.stage_applause
class _Translations$camp$talks$stage_applause$en extends Translations$camp$talks$stage_applause$fr with CampTalkText {
  _Translations$camp$talks$stage_applause$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Who clapped before you started?';
  @override
  String get reply => 'A kid in the back row. The only audience at the dress rehearsal.';
  @override
  String get note => 'The only audience at Billy’s dress rehearsal was a kid in the back row, who clapped before it began.';
}

// Path: camp.talks.stage_plaster
class _Translations$camp$talks$stage_plaster$en extends Translations$camp$talks$stage_plaster$fr with CampTalkText {
  _Translations$camp$talks$stage_plaster$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Do you remember Billy’s cast?';
  @override
  String get reply => 'We all signed it. Three signatures, ours. I remember thinking there was room left for a fourth.';
}

// Path: camp.talks.stage_mask
class _Translations$camp$talks$stage_mask$en extends Translations$camp$talks$stage_mask$fr with CampTalkText {
  _Translations$camp$talks$stage_mask$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Who was the Mask?';
  @override
  String get reply => 'An actor who never got a part. Every theatre has one.';
}

// Path: camp.talks.stage_fall
class _Translations$camp$talks$stage_fall$en extends Translations$camp$talks$stage_fall$fr with CampTalkText {
  _Translations$camp$talks$stage_fall$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Did anyone see Billy fall?';
  @override
  String get reply => 'I was holding the curtain. Freddy and Jason were trying to make me laugh. Whoever yelled at him to watch out was out in the audience.';
  @override
  String get note => 'Michael heard someone in the audience shout a warning to Billy. On the sheet hidden under the piano stool, a witness drew the fall.';
}

// Path: camp.talks.stage_role
class _Translations$camp$talks$stage_role$en extends Translations$camp$talks$stage_role$fr with CampTalkText {
  _Translations$camp$talks$stage_role$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Did you act in the troupe?';
  @override
  String get reply => 'I never had a part. But I knew all the lines. Somebody has to listen.';
}

// Path: camp.talks.stage_coat
class _Translations$camp$talks$stage_coat$en extends Translations$camp$talks$stage_coat$fr with CampTalkText {
  _Translations$camp$talks$stage_coat$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Coat no. 5 in the cloakroom, was it yours?';
  @override
  String get reply => 'I never had a coat my size. You must be mixing things up.';
  @override
  String get note => 'Adrian denies leaving a coat in the cloakroom. Yet child’s coat no. 5 was hiding a spool of red thread.';
}

// Path: camp.talks.forest_mother
class _Translations$camp$talks$forest_mother$en extends Translations$camp$talks$forest_mother$fr with CampTalkText {
  _Translations$camp$talks$forest_mother$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Did your mother really disappear during the flood?';
  @override
  String get reply => 'Yes. Mum stayed on the bank, ringing her bell. The ferrywoman brought us back, the little boy and me. I still can’t remember his name.';
  @override
  String get note => 'Jason can’t remember the name of the other boy in the boat. When he mentioned him, Adrian turned round.';
}

// Path: camp.talks.forest_vest
class _Translations$camp$talks$forest_vest$en extends Translations$camp$talks$forest_vest$fr with CampTalkText {
  _Translations$camp$talks$forest_vest$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'The little vest on the jetty, whose was it?';
  @override
  String get reply => 'Mine was orange. Mum sewed a whistle on it. The yellow one fit the little boy. You had to pull the straps all the way in.';
  @override
  String get note => 'Jason remembers the straps on the yellow life jacket. Nothing about the name washed out of the collar.';
}

// Path: camp.talks.forest_flood
class _Translations$camp$talks$forest_flood$en extends Translations$camp$talks$forest_flood$fr with CampTalkText {
  _Translations$camp$talks$forest_flood$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Were you at the lake the year of the flood?';
  @override
  String get reply => 'I was at the lighthouse with Dad. At six he had me bring in the chairs. By ten past you couldn’t see the jetty.';
}

// Path: camp.talks.forest_fish
class _Translations$camp$talks$forest_fish$en extends Translations$camp$talks$forest_fish$fr with CampTalkText {
  _Translations$camp$talks$forest_fish$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Who carved fish on the trees?';
  @override
  String get reply => 'Adrian. He drew them everywhere, all over my scripts too. Said they were the only ones who could keep quiet through a play.';
  @override
  String get note => 'Billy attributes the carved fish to Adrian. The shavings under the one on the trail were fresh.';
}

// Path: camp.talks.forest_boat
class _Translations$camp$talks$forest_boat$en extends Translations$camp$talks$forest_boat$fr with CampTalkText {
  _Translations$camp$talks$forest_boat$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Have you ever ridden in the ferrywoman’s boat?';
  @override
  String get reply => 'I don’t like the water. She took me across once. After that, nobody came to fetch me.';
}

// Path: camp.talks.forest_seedling
class _Translations$camp$talks$forest_seedling$en extends Translations$camp$talks$forest_seedling$fr with CampTalkText {
  _Translations$camp$talks$forest_seedling$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Have you ever been to the nursery?';
  @override
  String get reply => 'Is it still holding?';
  @override
  String get note => 'Just the word “nursery” was enough for Adrian to ask if the red thread was still holding where the heart should be.';
}

// Path: camp.talks.circus_emile
class _Translations$camp$talks$circus_emile$en extends Translations$camp$talks$circus_emile$fr with CampTalkText {
  _Translations$camp$talks$circus_emile$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Did Émile really exist?';
  @override
  String get reply => 'Yes. He taught me this trick when the circus came to the lake. Watch.';
}

// Path: camp.talks.circus_wagon
class _Translations$camp$talks$circus_wagon$en extends Translations$camp$talks$circus_wagon$fr with CampTalkText {
  _Translations$camp$talks$circus_wagon$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Who slept in the last wagon?';
  @override
  String get reply => 'The kid Émile hid in the crate. Once they were on their way he made him a bed out of two clown jackets. He slept with his nose in a buttonhole as big as my hand.';
  @override
  String get note => 'Michael remembers the makeshift bed in the wagon. There was red thread on the blanket, still warm.';
}

// Path: camp.talks.circus_smile
class _Translations$camp$talks$circus_smile$en extends Translations$camp$talks$circus_smile$fr with CampTalkText {
  _Translations$camp$talks$circus_smile$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Is Michael smiling in every photo?';
  @override
  String get reply => 'In all the ones from camp. Except one, where he’s looking at someone out of frame.';
}

// Path: camp.talks.circus_umbrella
class _Translations$camp$talks$circus_umbrella$en extends Translations$camp$talks$circus_umbrella$fr with CampTalkText {
  _Translations$camp$talks$circus_umbrella$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Did you see the yellow umbrella under the big top?';
  @override
  String get reply => 'Under the big top? I left it in my office. Behind the door with the black ones.';
  @override
  String get note => 'Freddy recognises the umbrella from the circus. He even remembers where he put it in his office.';
}

// Path: camp.talks.circus_circus
class _Translations$camp$talks$circus_circus$en extends Translations$camp$talks$circus_circus$fr with CampTalkText {
  _Translations$camp$talks$circus_circus$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Did you go and see Émile’s circus?';
  @override
  String get reply => 'Once. I cried through the whole clown act. The only one who didn’t laugh at me was a boy sitting next to me.';
}

// Path: camp.talks.circus_puppet
class _Translations$camp$talks$circus_puppet$en extends Translations$camp$talks$circus_puppet$fr with CampTalkText {
  _Translations$camp$talks$circus_puppet$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'The puppet at the ticket booth talked on its own.';
  @override
  String get reply => 'Like the Mask. The one who never speaks always ends up borrowing someone’s voice.';
  @override
  String get note => 'To Billy, the ticket-booth puppet and the Mask both borrow other people’s voices.';
}

// Path: camp.talks.circus_laugh
class _Translations$camp$talks$circus_laugh$en extends Translations$camp$talks$circus_laugh$fr with CampTalkText {
  _Translations$camp$talks$circus_laugh$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Why was the clown still laughing at the end?';
  @override
  String get reply => 'Émile’s mouth was shut. It was the masks laughing. Can you still hear it too?';
}

// Path: inquiry.cases.alibi
class _Translations$inquiry$cases$alibi$en extends Translations$inquiry$cases$alibi$fr with ExchangeText {
  _Translations$inquiry$cases$alibi$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get opening => 'I told the lieutenant everything.';
  @override
  String get object => 'Take the negatives out of your bag';
  @override
  List<String> get details => [
    'Rose standing',
    'Her umbrella',
    'A badge in the flash',
  ];
  @override
  String get refusal => 'Rose, her umbrella… Where am I in that picture?';
  @override
  String get recognition => 'Just a reflection. Twenty of us wear that badge.';
  @override
  String get objection => 'Look again. What’s shining across from her?';
  @override
  String get closing => 'You’ll never prove that badge is mine.';
}

// Path: inquiry.cases.rose
class _Translations$inquiry$cases$rose$en extends Translations$inquiry$cases$rose$fr with ExchangeText {
  _Translations$inquiry$cases$rose$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get opening => 'Freddy! Do you still have my ticket?';
  @override
  String get object => 'Match your ticket to the stubs';
  @override
  List<String> get details => [
    'Stubs 16 and 17',
    'Two stubs no. 17',
    'Stubs 17 and 18',
  ];
  @override
  String get refusal => 'He never advanced the counter between them.';
  @override
  String get recognition => 'Same number. Two little hands asking me for their tickets.';
  @override
  String get objection => 'The fare was right. Look who’s missing.';
  @override
  String get closing => 'Blanc asked me to cut the little boy out of the picture. I refused. Tomorrow I’ll report him.';
}

// Path: inquiry.cases.seam
class _Translations$inquiry$cases$seam$en extends Translations$inquiry$cases$seam$fr with ExchangeText {
  _Translations$inquiry$cases$seam$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get opening => 'I was still holding the needle. I can hear it like it was yesterday.';
  @override
  String get object => 'Match the sounds on opening night';
  @override
  List<String> get details => [
    'Voice and applause',
    'Thunder and footsteps',
    'Needle and thread',
  ];
  @override
  String get refusal => 'What could we hear on both sides of that wall at once?';
  @override
  String get recognition => 'I was holding Lise’s hand as they called her name.';
  @override
  String get objection => 'Then who held out her sleeve to me?';
  @override
  String get closing => 'Two Moons… Her sound cues are still in the booth.';
}

// Path: inquiry.cases.testimony
class _Translations$inquiry$cases$testimony$en extends Translations$inquiry$cases$testimony$fr with ExchangeText {
  _Translations$inquiry$cases$testimony$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get opening => 'I’d know Lise’s coat anywhere.';
  @override
  String get object => 'Unfold the seamstress’s swatches';
  @override
  List<String> get details => [
    'Wool lined with gold',
    'Silk lined with copper',
    'Linen lined with silver',
  ];
  @override
  String get refusal => 'What about the Moon? I mean the silver coat.';
  @override
  String get recognition => 'Linen? But I saw that lining shine!';
  @override
  String get objection => 'The Moon was on time. I’d stake my life on it.';
  @override
  String get closing => 'Then it wasn’t Lise… Here’s the card from her bouquet.';
}

// Path: inquiry.cases.ferry
class _Translations$inquiry$cases$ferry$en extends Translations$inquiry$cases$ferry$fr with ExchangeText {
  _Translations$inquiry$cases$ferry$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get opening => 'The night of the flood? Are you sure you want to know?';
  @override
  String get object => 'Trace the bell';
  @override
  List<String> get details => [
    'On the bank',
    'In the boat',
    'Out on the lake',
  ];
  @override
  String get refusal => 'I saw her arm, on land. She was waving at us.';
  @override
  String get recognition => 'Yes. The Shadow dived towards that bell.';
  @override
  String get objection => 'The boys and I were huddled in the boat.';
  @override
  String get closing => 'Your mother saved us. I wish I could tell you she got aboard too.';
}

// Path: inquiry.cases.passenger
class _Translations$inquiry$cases$passenger$en extends Translations$inquiry$cases$passenger$fr with ExchangeText {
  _Translations$inquiry$cases$passenger$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get opening => 'The little one… I never asked his name.';
  @override
  String get object => 'Show the lookout height marks';
  @override
  List<String> get details => [
    'As tall as Jason',
    'A hand shorter',
    'A hand taller',
  ];
  @override
  String get refusal => 'Take off his boots. He barely reached your forehead.';
  @override
  String get recognition => 'There, below your mark. Is that the name she wrote?';
  @override
  String get objection => 'Read the name by the lower mark again.';
  @override
  String get closing => 'Adrian… I left him on the quay. I thought someone would come for him.';
}

// Path: inquiry.cases.photographer
class _Translations$inquiry$cases$photographer$en extends Translations$inquiry$cases$photographer$fr with ExchangeText {
  _Translations$inquiry$cases$photographer$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get opening => 'The posters? They never let me sign them.';
  @override
  String get object => 'Inspect the print under the glass';
  @override
  List<String> get details => [
    'The eyes',
    'The nose',
    'The mouth',
  ];
  @override
  String get refusal => 'Lower down, where the brush slipped.';
  @override
  String get recognition => 'See the red crescent over those closed lips?';
  @override
  String get objection => 'He sat still. The painter came the next day.';
  @override
  String get closing => 'Keep the lens. Émile’s negative is hidden in the organ crate.';
}

// Path: inquiry.cases.convoy
class _Translations$inquiry$cases$convoy$en extends Translations$inquiry$cases$convoy$fr with ExchangeText {
  _Translations$inquiry$cases$convoy$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get opening => 'I made the curtains for all three cars. Why?';
  @override
  String get object => 'Unfold the freight slips';
  @override
  List<String> get details => [
    'Blue wagon: costumes',
    'Yellow wagon: stands',
    'Red wagon: organ',
  ];
  @override
  String get refusal => 'Nothing in that one could play a lullaby.';
  @override
  String get recognition => 'The crate moved on its own. And those little fingers…';
  @override
  String get objection => 'Émile had the key. He let the air in.';
  @override
  String get closing => 'Five tickets, four children in the stands. He got the fifth one out under their noses.';
}

// Path: inquiry.cases.engineer
class _Translations$inquiry$cases$engineer$en extends Translations$inquiry$cases$engineer$fr with ExchangeText {
  _Translations$inquiry$cases$engineer$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get opening => 'You heard my copy. The wax is the original.';
  @override
  String get object => 'Compare the copy and the wax';
  @override
  List<String> get details => [
    'Before the voices',
    'During the voices',
    'After the cut',
  ];
  @override
  String get refusal => 'Listen to the boys breathing, just before the silence.';
  @override
  String get recognition => 'Four separate breaths on wax. Just one on the copy.';
  @override
  String get objection => 'Each time I used the tape, another voice stayed on it.';
  @override
  String get closing => 'And when it’s Adrian’s turn… Listen to the knocks.';
}

// Path: inquiry.cases.curfew
class _Translations$inquiry$cases$curfew$en extends Translations$inquiry$cases$curfew$fr with ExchangeText {
  _Translations$inquiry$cases$curfew$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get opening => 'I was at the desk that night. The clock was right.';
  @override
  String get object => 'Find the last call on the plate';
  @override
  List<String> get details => [
    'Weather, line 2',
    'Harbour, line 4',
    'Studio, line 6',
  ];
  @override
  String get refusal => 'There was still a call to make before we went off air.';
  @override
  String get recognition => 'The studio. The red light went out on the last word.';
  @override
  String get objection => 'He was holding the mic. What about the light?';
  @override
  String get closing => 'He’s kept the clock at a minute to midnight ever since. He still wants his turn.';
}

// Path: inquiry.cases.radio
class _Translations$inquiry$cases$radio$en extends Translations$inquiry$cases$radio$fr with ExchangeText {
  _Translations$inquiry$cases$radio$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get opening => 'Three lines. Who’s live this morning?';
  @override
  String get object => 'Isolate the sound of the road';
  @override
  List<String> get details => [
    'Midnight on repeat',
    'The bus rounding the bend',
    'A tape looping',
  ];
  @override
  String get refusal => '… Midnight sharp… Midnight sharp…';
  @override
  String get recognition => 'Those headlights just swept across my window!';
  @override
  String get objection => '… Night test… Test…';
  @override
  String get closing => 'I can see your light. I’m sending help to the lake. The bus driver will wait for you.';
}

// Path: stories.circus
class _Translations$stories$circus$en extends Translations$stories$circus$fr with StoryText {
  _Translations$stories$circus$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'The Clown’s Smile';
  @override
  String get who => 'Michael';
  @override
  String get time => 'Dead of night';
  @override
  String get opening => 'Michael! Into the ring, little clown!\n\nEven the performers pay to get in.';
  @override
  String get ending => 'Thanks, kid. You can stop smiling.\n\nIn Adrian’s palm, Michael’s coin casts no shadow.';
  @override
  String get memento => 'The photo without a smile';
  @override
  Map<String, RoomText> get rooms => {
    'boxOffice': _Translations$stories$circus$rooms$boxOffice$en._(_root),
    'caravan': _Translations$stories$circus$rooms$caravan$en._(_root),
    'ring': _Translations$stories$circus$rooms$ring$en._(_root),
    'workshop': _Translations$stories$circus$rooms$workshop$en._(_root),
    'mirrors': _Translations$stories$circus$rooms$mirrors$en._(_root),
    'lastLaugh': _Translations$stories$circus$rooms$lastLaugh$en._(_root),
    'photoTent': _Translations$stories$circus$rooms$photoTent$en._(_root),
    'organ': _Translations$stories$circus$rooms$organ$en._(_root),
    'tailor': _Translations$stories$circus$rooms$tailor$en._(_root),
    'railway': _Translations$stories$circus$rooms$railway$en._(_root),
  };
  @override
  Map<String, DiscoveryText> get discoveries => {
    'poster': _Translations$stories$circus$discoveries$poster$en._(_root),
    'coin': _Translations$stories$circus$discoveries$coin$en._(_root),
    'till': _Translations$stories$circus$discoveries$till$en._(_root),
    'puppet': _Translations$stories$circus$discoveries$puppet$en._(_root),
    'thread': _Translations$stories$circus$discoveries$thread$en._(_root),
    'diary': _Translations$stories$circus$discoveries$diary$en._(_root),
    'photo': _Translations$stories$circus$discoveries$photo$en._(_root),
    'palette': _Translations$stories$circus$discoveries$palette$en._(_root),
    'frame': _Translations$stories$circus$discoveries$frame$en._(_root),
    'pendulum': _Translations$stories$circus$discoveries$pendulum$en._(_root),
    'stools': _Translations$stories$circus$discoveries$stools$en._(_root),
    'rehearse': _Translations$stories$circus$discoveries$rehearse$en._(_root),
    'umbrella': _Translations$stories$circus$discoveries$umbrella$en._(_root),
    'strip': _Translations$stories$circus$discoveries$strip$en._(_root),
    'box': _Translations$stories$circus$discoveries$box$en._(_root),
    'nose': _Translations$stories$circus$discoveries$nose$en._(_root),
    'threshold': _Translations$stories$circus$discoveries$threshold$en._(_root),
    'glass': _Translations$stories$circus$discoveries$glass$en._(_root),
    'name': _Translations$stories$circus$discoveries$name$en._(_root),
    'final': _Translations$stories$circus$discoveries$final$en._(_root),
    'gift': _Translations$stories$circus$discoveries$gift$en._(_root),
    'photographer': _Translations$stories$circus$discoveries$photographer$en._(_root),
    'ticket': _Translations$stories$circus$discoveries$ticket$en._(_root),
    'pipes': _Translations$stories$circus$discoveries$pipes$en._(_root),
    'song': _Translations$stories$circus$discoveries$song$en._(_root),
    'silks': _Translations$stories$circus$discoveries$silks$en._(_root),
    'wagons': _Translations$stories$circus$discoveries$wagons$en._(_root),
    'tailor': _Translations$stories$circus$discoveries$tailor$en._(_root),
    'convoy': _Translations$stories$circus$discoveries$convoy$en._(_root),
    'restore': _Translations$stories$circus$discoveries$restore$en._(_root),
    'horse': _Translations$stories$circus$discoveries$horse$en._(_root),
    'wagon': _Translations$stories$circus$discoveries$wagon$en._(_root),
    'prompter': _Translations$stories$circus$discoveries$prompter$en._(_root),
  };
  @override
  Map<String, WitnessText> get witnesses => {
    'final': _Translations$stories$circus$witnesses$final$en._(_root),
    'photographer': _Translations$stories$circus$witnesses$photographer$en._(_root),
    'tailor': _Translations$stories$circus$witnesses$tailor$en._(_root),
    'prompter': _Translations$stories$circus$witnesses$prompter$en._(_root),
  };
  @override
  Map<String, PuzzleText> get puzzles => {
    'till': _Translations$stories$circus$puzzles$till$en._(_root),
    'rehearse': _Translations$stories$circus$puzzles$rehearse$en._(_root),
    'box': _Translations$stories$circus$puzzles$box$en._(_root),
    'final': _Translations$stories$circus$puzzles$final$en._(_root),
    'photographer': _Translations$stories$circus$puzzles$photographer$en._(_root),
    'convoy': _Translations$stories$circus$puzzles$convoy$en._(_root),
    'wagons': _Translations$stories$circus$puzzles$wagons$en._(_root),
    'restore': _Translations$stories$circus$puzzles$restore$en._(_root),
  };
  @override
  Map<String, String> get items => {
    'holedSou': 'Holed sou',
    'blueThread': 'Blue thread',
    'corkNose': 'Cork nose',
    'emileNegative': 'Émile’s negative',
    'hangingSou': 'Hanging sou',
    'cardboardSleeve': 'Cardboard sleeve',
    'glassLens': 'Glass lens',
    'viewer': 'Viewer',
    'loadedViewer': 'Loaded viewer',
    'emptyFrame': 'Empty frame',
    'emilePrint': 'Émile’s print',
    'emilePortrait': 'Émile’s portrait',
  };
  @override
  Map<String, String> get recipes => {
    'hangingSou': 'You thread the blue string through the sou. It hangs like the weight of a little pendulum.',
    'viewer': 'The lens fits into the cardboard sleeve. Through the eyepiece, your thumb looks huge in front of the slot.',
    'loadedViewer': 'The strip slides into the slot. Against the light, you can make out Émile’s hands in three frames in a row.',
    'emilePortrait': 'The print slides into the frame as if it had been made to fit.',
  };
  @override
  Map<String, String> get objectives => {
    'till': 'Pay the performers’ fare to reach the ring.',
    'rehearse': 'Place the artists for the rehearsal.',
    'box': 'Make the punched card play.',
    'name': 'Find the big clown’s real name.',
    'photographer': 'Find out who repainted the smiles.',
    'convoy': 'What did Émile hide in the organ? Ask the tailor.',
    'wagons': 'Rebuild the convoy’s journey.',
    'restore': 'Who was with Émile in the negative?',
    'gift': 'Give Émile back the photo he was asking for.',
    'final': 'Put the three masks back in the right order.',
  };
}

// Path: stories.dawn
class _Translations$stories$dawn$en extends Translations$stories$dawn$fr with StoryText {
  _Translations$stories$dawn$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'The Sixth Voice';
  @override
  String get who => 'You';
  @override
  String get time => 'Before dawn';
  @override
  String get opening =>
      'Around the dead fire, Freddy, Billy, Jason and Michael are no longer breathing. On the last page of the notebook by the ashes is your name. Adrian’s lips stay closed, but his childhood voice comes out of the radio.\n\nTell the ending into the mic. Then I can go home.';
  @override
  String get ending => 'The driver switches on the little light above the windscreen. On your sleeve, a raindrop stain is starting to dry.';
  @override
  String get memento => '';
  @override
  Map<String, RoomText> get rooms => {
    'ashes': _Translations$stories$dawn$rooms$ashes$en._(_root),
    'costumes': _Translations$stories$dawn$rooms$costumes$en._(_root),
    'trail': _Translations$stories$dawn$rooms$trail$en._(_root),
    'mirrors': _Translations$stories$dawn$rooms$mirrors$en._(_root),
    'rescue': _Translations$stories$dawn$rooms$rescue$en._(_root),
    'road': _Translations$stories$dawn$rooms$road$en._(_root),
  };
  @override
  Map<String, DiscoveryText> get discoveries => {
    'lamp': _Translations$stories$dawn$discoveries$lamp$en._(_root),
    'cell': _Translations$stories$dawn$discoveries$cell$en._(_root),
    'page': _Translations$stories$dawn$discoveries$page$en._(_root),
    'embers': _Translations$stories$dawn$discoveries$embers$en._(_root),
    'play': _Translations$stories$dawn$discoveries$play$en._(_root),
    'map': _Translations$stories$dawn$discoveries$map$en._(_root),
    'cross': _Translations$stories$dawn$discoveries$cross$en._(_root),
    'reflection': _Translations$stories$dawn$discoveries$reflection$en._(_root),
    'wheel': _Translations$stories$dawn$discoveries$wheel$en._(_root),
    'label': _Translations$stories$dawn$discoveries$label$en._(_root),
    'radio': _Translations$stories$dawn$discoveries$radio$en._(_root),
    'exit': _Translations$stories$dawn$discoveries$exit$en._(_root),
    'driver': _Translations$stories$dawn$discoveries$driver$en._(_root),
    'bus': _Translations$stories$dawn$discoveries$bus$en._(_root),
    'prompter': _Translations$stories$dawn$discoveries$prompter$en._(_root),
  };
  @override
  Map<String, WitnessText> get witnesses => {
    'driver': _Translations$stories$dawn$witnesses$driver$en._(_root),
    'prompter': _Translations$stories$dawn$witnesses$prompter$en._(_root),
  };
  @override
  Map<String, PuzzleText> get puzzles => {
    'play': _Translations$stories$dawn$puzzles$play$en._(_root),
    'cross': _Translations$stories$dawn$puzzles$cross$en._(_root),
    'wheel': _Translations$stories$dawn$puzzles$wheel$en._(_root),
    'radio': _Translations$stories$dawn$puzzles$radio$en._(_root),
  };
  @override
  Map<String, String> get items => {
    'emptyTorch': 'Empty torch',
    'battery': 'Battery',
    'litTorch': 'Lit torch',
  };
  @override
  Map<String, String> get recipes => {
    'litTorch': 'The battery holds. The beam shines through the paper, like Freddy’s torch.',
  };
  @override
  Map<String, String> get objectives => {
    'page': 'Decipher the page left by the ashes.',
    'play': 'Find the right lighting.',
    'cross': 'Cross the woods.',
    'wheel': 'Open Michael’s caravan.',
    'radio': 'Which line is still live?',
    'exit': 'Who’s asking you to take their place?',
    'bus': 'Reach the bus on the morning road.',
  };
}

// Path: stories.forest
class _Translations$stories$forest$en extends Translations$stories$forest$fr with StoryText {
  _Translations$stories$forest$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'A Shadow in the Bluestock Forest';
  @override
  String get who => 'Jason';
  @override
  String get time => 'Nightfall';
  @override
  String get opening =>
      'You are Jason. Your mother, the forest ranger, went missing the night of the flood. Tonight, her voice calls you from the far bank.\n\nJason? Remember the trail markers? The map’s in my cabin.';
  @override
  String get ending => 'Did you both get across?\n\nYes, Mum. Adrian and me.\n\nAdrian… Who drew Mum’s three trail markers on your bag?';
  @override
  String get memento => 'The map of the long way';
  @override
  Map<String, RoomText> get rooms => {
    'trailhead': _Translations$stories$forest$rooms$trailhead$en._(_root),
    'cabin': _Translations$stories$forest$rooms$cabin$en._(_root),
    'ford': _Translations$stories$forest$rooms$ford$en._(_root),
    'grove': _Translations$stories$forest$rooms$grove$en._(_root),
    'lookout': _Translations$stories$forest$rooms$lookout$en._(_root),
    'hollowYew': _Translations$stories$forest$rooms$hollowYew$en._(_root),
    'quay': _Translations$stories$forest$rooms$quay$en._(_root),
    'windStation': _Translations$stories$forest$rooms$windStation$en._(_root),
    'nursery': _Translations$stories$forest$rooms$nursery$en._(_root),
    'refuge': _Translations$stories$forest$rooms$refuge$en._(_root),
  };
  @override
  Map<String, DiscoveryText> get discoveries => {
    'sign': _Translations$stories$forest$discoveries$sign$en._(_root),
    'ribbon': _Translations$stories$forest$discoveries$ribbon$en._(_root),
    'boots': _Translations$stories$forest$discoveries$boots$en._(_root),
    'clapper': _Translations$stories$forest$discoveries$clapper$en._(_root),
    'fish': _Translations$stories$forest$discoveries$fish$en._(_root),
    'compass': _Translations$stories$forest$discoveries$compass$en._(_root),
    'ledger': _Translations$stories$forest$discoveries$ledger$en._(_root),
    'drawer': _Translations$stories$forest$discoveries$drawer$en._(_root),
    'keepsake': _Translations$stories$forest$discoveries$keepsake$en._(_root),
    'cross': _Translations$stories$forest$discoveries$cross$en._(_root),
    'whistle': _Translations$stories$forest$discoveries$whistle$en._(_root),
    'bark': _Translations$stories$forest$discoveries$bark$en._(_root),
    'call': _Translations$stories$forest$discoveries$call$en._(_root),
    'bearings': _Translations$stories$forest$discoveries$bearings$en._(_root),
    'threshold': _Translations$stories$forest$discoveries$threshold$en._(_root),
    'scope': _Translations$stories$forest$discoveries$scope$en._(_root),
    'tally': _Translations$stories$forest$discoveries$tally$en._(_root),
    'final': _Translations$stories$forest$discoveries$final$en._(_root),
    'lure': _Translations$stories$forest$discoveries$lure$en._(_root),
    'ferry': _Translations$stories$forest$discoveries$ferry$en._(_root),
    'passenger': _Translations$stories$forest$discoveries$passenger$en._(_root),
    'depth': _Translations$stories$forest$discoveries$depth$en._(_root),
    'vest': _Translations$stories$forest$discoveries$vest$en._(_root),
    'level': _Translations$stories$forest$discoveries$level$en._(_root),
    'wind': _Translations$stories$forest$discoveries$wind$en._(_root),
    'seed': _Translations$stories$forest$discoveries$seed$en._(_root),
    'seedling': _Translations$stories$forest$discoveries$seedling$en._(_root),
    'plant': _Translations$stories$forest$discoveries$plant$en._(_root),
    'restore': _Translations$stories$forest$discoveries$restore$en._(_root),
    'heights': _Translations$stories$forest$discoveries$heights$en._(_root),
    'strap': _Translations$stories$forest$discoveries$strap$en._(_root),
    'prompter': _Translations$stories$forest$discoveries$prompter$en._(_root),
  };
  @override
  Map<String, WitnessText> get witnesses => {
    'final': _Translations$stories$forest$witnesses$final$en._(_root),
    'ferry': _Translations$stories$forest$witnesses$ferry$en._(_root),
    'prompter': _Translations$stories$forest$witnesses$prompter$en._(_root),
  };
  @override
  Map<String, PuzzleText> get puzzles => {
    'cross': _Translations$stories$forest$puzzles$cross$en._(_root),
    'bearings': _Translations$stories$forest$puzzles$bearings$en._(_root),
    'final': _Translations$stories$forest$puzzles$final$en._(_root),
    'ferry': _Translations$stories$forest$puzzles$ferry$en._(_root),
    'passenger': _Translations$stories$forest$puzzles$passenger$en._(_root),
  };
  @override
  Map<String, String> get items => {
    'redRibbon': 'Red ribbon',
    'crackedCompass': 'Cracked compass',
    'whistle': 'Whistle',
    'carvedFloat': 'Carved float',
    'strappedCompass': 'Strapped compass',
    'bellClapper': 'Bell clapper',
    'leatherStrap': 'Leather strap',
    'strappedClapper': 'Clapper on a strap',
  };
  @override
  Map<String, String> get recipes => {
    'strappedCompass': 'You tie the ribbon round the case. The lid stays shut, and the needle stops trembling.',
    'strappedClapper': 'You thread the strap through the clapper’s ring and tighten your mother’s knot. The brass knocks against your palm. Somewhere in the woods, something turns its head.',
  };
  @override
  Map<String, String> get objectives => {
    'drawer': 'Pick up Mum’s trail on the cabin map.',
    'cross': 'Cross the ford in the ranger’s footsteps.',
    'call': 'Drive off the false voice.',
    'ferry': 'Who saved the children? Find the ferrywoman.',
    'passenger': 'Who was with you? Show the ferrywoman the height marks.',
    'level': 'Read the height of the water.',
    'restore': 'Follow your mother’s last survey.',
    'lure': 'Lead the Shadow away from the trail, as your mother did.',
    'final': 'Cross the clearing of the Yew.',
  };
}

// Path: stories.noir
class _Translations$stories$noir$en extends Translations$stories$noir$fr with StoryText {
  _Translations$stories$noir$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Screams from the Past';
  @override
  String get who => 'Freddy';
  @override
  String get time => 'Late afternoon';
  @override
  String get opening =>
      'You are Freddy, detective. Three weeks without a drop of rain, and yet your hat is dripping.\n\nFreddy! Someone’s killed Rose, the photographer. She always kept a tram ticket on her. Can you see it anywhere?';
  @override
  String get ending => 'You were right, Freddy. There really was a boy.\n\nStill got the class photo, Freddy?';
  @override
  String get memento => 'Rose’s photo';
  @override
  Map<String, RoomText> get rooms => {
    'alley': _Translations$stories$noir$rooms$alley$en._(_root),
    'office': _Translations$stories$noir$rooms$office$en._(_root),
    'kitchen': _Translations$stories$noir$rooms$kitchen$en._(_root),
    'bedroom': _Translations$stories$noir$rooms$bedroom$en._(_root),
    'landing': _Translations$stories$noir$rooms$landing$en._(_root),
    'bathroom': _Translations$stories$noir$rooms$bathroom$en._(_root),
    'depot': _Translations$stories$noir$rooms$depot$en._(_root),
    'darkroom': _Translations$stories$noir$rooms$darkroom$en._(_root),
    'junction': _Translations$stories$noir$rooms$junction$en._(_root),
    'studio': _Translations$stories$noir$rooms$studio$en._(_root),
  };
  @override
  Map<String, DiscoveryText> get discoveries => {
    'blanc': _Translations$stories$noir$discoveries$blanc$en._(_root),
    'lieutenant': _Translations$stories$noir$discoveries$lieutenant$en._(_root),
    'ticket': _Translations$stories$noir$discoveries$ticket$en._(_root),
    'show': _Translations$stories$noir$discoveries$show$en._(_root),
    'alibi': _Translations$stories$noir$discoveries$alibi$en._(_root),
    'map': _Translations$stories$noir$discoveries$map$en._(_root),
    'phone': _Translations$stories$noir$discoveries$phone$en._(_root),
    'torch': _Translations$stories$noir$discoveries$torch$en._(_root),
    'clip': _Translations$stories$noir$discoveries$clip$en._(_root),
    'class': _Translations$stories$noir$discoveries$class$en._(_root),
    'umbrella': _Translations$stories$noir$discoveries$umbrella$en._(_root),
    'cell': _Translations$stories$noir$discoveries$cell$en._(_root),
    'key': _Translations$stories$noir$discoveries$key$en._(_root),
    'letter': _Translations$stories$noir$discoveries$letter$en._(_root),
    'crockery': _Translations$stories$noir$discoveries$crockery$en._(_root),
    'door': _Translations$stories$noir$discoveries$door$en._(_root),
    'uv': _Translations$stories$noir$discoveries$uv$en._(_root),
    'shutters': _Translations$stories$noir$discoveries$shutters$en._(_root),
    'foot': _Translations$stories$noir$discoveries$foot$en._(_root),
    'keepsake': _Translations$stories$noir$discoveries$keepsake$en._(_root),
    'breaker': _Translations$stories$noir$discoveries$breaker$en._(_root),
    'negatives': _Translations$stories$noir$discoveries$negatives$en._(_root),
    'latch': _Translations$stories$noir$discoveries$latch$en._(_root),
    'threshold': _Translations$stories$noir$discoveries$threshold$en._(_root),
    'frames': _Translations$stories$noir$discoveries$frames$en._(_root),
    'badge': _Translations$stories$noir$discoveries$badge$en._(_root),
    'mirror': _Translations$stories$noir$discoveries$mirror$en._(_root),
    'rose': _Translations$stories$noir$discoveries$rose$en._(_root),
    'clock': _Translations$stories$noir$discoveries$clock$en._(_root),
    'spool': _Translations$stories$noir$discoveries$spool$en._(_root),
    'jar': _Translations$stories$noir$discoveries$jar$en._(_root),
    'bath': _Translations$stories$noir$discoveries$bath$en._(_root),
    'caption': _Translations$stories$noir$discoveries$caption$en._(_root),
    'signals': _Translations$stories$noir$discoveries$signals$en._(_root),
    'dispatch': _Translations$stories$noir$discoveries$dispatch$en._(_root),
    'camera': _Translations$stories$noir$discoveries$camera$en._(_root),
    'restore': _Translations$stories$noir$discoveries$restore$en._(_root),
    'chair': _Translations$stories$noir$discoveries$chair$en._(_root),
    'prompter': _Translations$stories$noir$discoveries$prompter$en._(_root),
  };
  @override
  Map<String, WitnessText> get witnesses => {
    'blanc': _Translations$stories$noir$witnesses$blanc$en._(_root),
    'lieutenant': _Translations$stories$noir$witnesses$lieutenant$en._(_root),
    'rose': _Translations$stories$noir$witnesses$rose$en._(_root),
    'prompter': _Translations$stories$noir$witnesses$prompter$en._(_root),
  };
  @override
  Map<String, PuzzleText> get puzzles => {
    'show': _Translations$stories$noir$puzzles$show$en._(_root),
    'alibi': _Translations$stories$noir$puzzles$alibi$en._(_root),
    'phone': _Translations$stories$noir$puzzles$phone$en._(_root),
    'rose': _Translations$stories$noir$puzzles$rose$en._(_root),
    'bath': _Translations$stories$noir$puzzles$bath$en._(_root),
    'dispatch': _Translations$stories$noir$puzzles$dispatch$en._(_root),
    'restore': _Translations$stories$noir$puzzles$restore$en._(_root),
  };
  @override
  Map<String, String> get items => {
    'emptyTorch': 'Empty torch',
    'redPaperClip': 'Red paper clip',
    'battery': 'Battery',
    'bedroomKey': 'Bedroom key',
    'uvLamp': 'UV lamp',
    'blancBadge': 'Blanc’s badge',
    'contactPlate': 'Contact plate',
    'litTorch': 'Lit torch',
    'holedClassPhoto': 'Class photo with a hole',
    'cutOutFace': 'Cut-out face',
    'wholeClassPhoto': 'Whole class photo',
  };
  @override
  Map<String, String> get recipes => {
    'litTorch': 'The battery holds. The beam cuts a sharp circle on the wall.',
    'wholeClassPhoto': 'The little face fits back in on the far right. Five children now. Only the last one is looking out of the frame.',
  };
  @override
  Map<String, String> get objectives => {
    'phone': 'Where did Rose get off? Tell dispatch.',
    'door': 'What was Rose hiding in her room?',
    'foot': 'Follow the trail that daylight erases.',
    'breaker': 'Get the power back on the landing.',
    'badge': 'Find out whose uniform it is.',
    'threshold': 'Who did Rose see at the depot? Check the photograph.',
    'bath': 'Develop Rose’s plate.',
    'dispatch': 'Send the last tram back to the depot.',
    'camera': 'Frame the boy in the view camera.',
    'restore': 'Bring the boy back into the photograph.',
    'alibi': 'When did Blanc arrive? Compare the negatives.',
    'show': 'Whose badge is in the last picture?',
  };
}

// Path: stories.radio
class _Translations$stories$radio$en extends Translations$stories$radio$fr with StoryText {
  _Translations$stories$radio$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'The Voice on Channel Six';
  @override
  String get who => 'Adrian';
  @override
  String get time => 'Last embers';
  @override
  String get opening =>
      'This time Adrian is telling, and you keep your own name. You’re on watch at Radio Bluestock, with three stations to call before midnight. But for an hour now, the clock has read 11:59.\n\nCan I tell my story this time?';
  @override
  String get ending => 'Thanks for lending me your seat.\n\nI silenced them. Just once, I wanted them to hear me out.';
  @override
  String get memento => 'The tape of first names';
  @override
  Map<String, RoomText> get rooms => {
    'pier': _Translations$stories$radio$rooms$pier$en._(_root),
    'booth': _Translations$stories$radio$rooms$booth$en._(_root),
    'archives': _Translations$stories$radio$rooms$archives$en._(_root),
    'transmitters': _Translations$stories$radio$rooms$transmitters$en._(_root),
    'studio': _Translations$stories$radio$rooms$studio$en._(_root),
    'mast': _Translations$stories$radio$rooms$mast$en._(_root),
    'cuttingRoom': _Translations$stories$radio$rooms$cuttingRoom$en._(_root),
    'switchboard': _Translations$stories$radio$rooms$switchboard$en._(_root),
    'hydrophone': _Translations$stories$radio$rooms$hydrophone$en._(_root),
    'messages': _Translations$stories$radio$rooms$messages$en._(_root),
  };
  @override
  Map<String, DiscoveryText> get discoveries => {
    'plate': _Translations$stories$radio$discoveries$plate$en._(_root),
    'spool': _Translations$stories$radio$discoveries$spool$en._(_root),
    'buoy': _Translations$stories$radio$discoveries$buoy$en._(_root),
    'window': _Translations$stories$radio$discoveries$window$en._(_root),
    'tape': _Translations$stories$radio$discoveries$tape$en._(_root),
    'headset': _Translations$stories$radio$discoveries$headset$en._(_root),
    'switch': _Translations$stories$radio$discoveries$switch$en._(_root),
    'deck': _Translations$stories$radio$discoveries$deck$en._(_root),
    'catalog': _Translations$stories$radio$discoveries$catalog$en._(_root),
    'cabinet': _Translations$stories$radio$discoveries$cabinet$en._(_root),
    'voices': _Translations$stories$radio$discoveries$voices$en._(_root),
    'threshold': _Translations$stories$radio$discoveries$threshold$en._(_root),
    'manual': _Translations$stories$radio$discoveries$manual$en._(_root),
    'tune': _Translations$stories$radio$discoveries$tune$en._(_root),
    'weather': _Translations$stories$radio$discoveries$weather$en._(_root),
    'mic': _Translations$stories$radio$discoveries$mic$en._(_root),
    'chair': _Translations$stories$radio$discoveries$chair$en._(_root),
    'final': _Translations$stories$radio$discoveries$final$en._(_root),
    'engineer': _Translations$stories$radio$discoveries$engineer$en._(_root),
    'curfew': _Translations$stories$radio$discoveries$curfew$en._(_root),
    'wax': _Translations$stories$radio$discoveries$wax$en._(_root),
    'calls': _Translations$stories$radio$discoveries$calls$en._(_root),
    'jack': _Translations$stories$radio$discoveries$jack$en._(_root),
    'patch': _Translations$stories$radio$discoveries$patch$en._(_root),
    'pulse': _Translations$stories$radio$discoveries$pulse$en._(_root),
    'pulsecode': _Translations$stories$radio$discoveries$pulsecode$en._(_root),
    'envelope': _Translations$stories$radio$discoveries$envelope$en._(_root),
    'letters': _Translations$stories$radio$discoveries$letters$en._(_root),
    'restore': _Translations$stories$radio$discoveries$restore$en._(_root),
    'prompter': _Translations$stories$radio$discoveries$prompter$en._(_root),
  };
  @override
  Map<String, WitnessText> get witnesses => {
    'engineer': _Translations$stories$radio$witnesses$engineer$en._(_root),
    'prompter': _Translations$stories$radio$witnesses$prompter$en._(_root),
  };
  @override
  Map<String, PuzzleText> get puzzles => {
    'switch': _Translations$stories$radio$puzzles$switch$en._(_root),
    'tune': _Translations$stories$radio$puzzles$tune$en._(_root),
    'final': _Translations$stories$radio$puzzles$final$en._(_root),
    'engineer': _Translations$stories$radio$puzzles$engineer$en._(_root),
    'curfew': _Translations$stories$radio$puzzles$curfew$en._(_root),
    'patch': _Translations$stories$radio$puzzles$patch$en._(_root),
    'pulsecode': _Translations$stories$radio$puzzles$pulsecode$en._(_root),
    'restore': _Translations$stories$radio$puzzles$restore$en._(_root),
  };
  @override
  Map<String, String> get items => {
    'emptyReel': 'Empty reel',
    'lakeTape': 'Lake tape',
    'waxDisc': 'Wax disc',
    'lakeReel': 'Lake reel',
    'shortCord': 'Short cord',
    'plugAdapter': 'Plug adapter',
    'patchCord': 'Patch cord',
    'mendedHeadset': 'Mended headset',
    'switchboardPlug': 'Switchboard plug',
    'watchHeadset': 'Watch headset',
  };
  @override
  Map<String, String> get recipes => {
    'lakeReel': 'You wind the leader onto the reel. The tape can go on a deck now.',
    'patchCord': 'The adapter snaps onto one of the plugs. You now have a small plug at one end of the cord and a big one at the other.',
    'watchHeadset': 'You strip the cord and clamp the plug onto it. In the ear pads, a hiss is already coming through, like a held breath.',
  };
  @override
  Map<String, String> get objectives => {
    'switch': 'Call all three stations before midnight.',
    'deck': 'Listen to the lake tape.',
    'tune': 'Tune the three watch knobs.',
    'engineer': 'Whose voice is on the copy?',
    'curfew': 'Why didn’t Adrian speak at midnight?',
    'patch': 'Restore the link with the lake.',
    'pulsecode': 'Measure the silences on the tape.',
    'restore': 'Find who the first broadcast was meant for.',
    'final': 'Switch the station to the night channel.',
  };
}

// Path: stories.stage
class _Translations$stories$stage$en extends Translations$stories$stage$fr with StoryText {
  _Translations$stories$stage$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'The Mask of Darkness';
  @override
  String get who => 'Billy';
  @override
  String get time => 'Dusk';
  @override
  String get opening =>
      'Billy! Lise vanished on opening night, and you’re her understudy. Knock three times and call the entrances so we can raise the curtain. And if the Mask bows to you… he wants your part.';
  @override
  String get ending => 'Go on, Lise. This bow is yours.\n\nSix weeks in plaster for one bow…\n\nYou slipped on the ninth step.\n\nThey told me nobody saw me fall.';
  @override
  String get memento => 'The paper flower';
  @override
  Map<String, RoomText> get rooms => {
    'foyer': _Translations$stories$stage$rooms$foyer$en._(_root),
    'dressingRoom': _Translations$stories$stage$rooms$dressingRoom$en._(_root),
    'stage': _Translations$stories$stage$rooms$stage$en._(_root),
    'flyLoft': _Translations$stories$stage$rooms$flyLoft$en._(_root),
    'pit': _Translations$stories$stage$rooms$pit$en._(_root),
    'curtainCall': _Translations$stories$stage$rooms$curtainCall$en._(_root),
    'modelShop': _Translations$stories$stage$rooms$modelShop$en._(_root),
    'seamstress': _Translations$stories$stage$rooms$seamstress$en._(_root),
    'soundBooth': _Translations$stories$stage$rooms$soundBooth$en._(_root),
    'rehearsal': _Translations$stories$stage$rooms$rehearsal$en._(_root),
  };
  @override
  Map<String, DiscoveryText> get discoveries => {
    'bill': _Translations$stories$stage$discoveries$bill$en._(_root),
    'bouquet': _Translations$stories$stage$discoveries$bouquet$en._(_root),
    'stub': _Translations$stories$stage$discoveries$stub$en._(_root),
    'cloak': _Translations$stories$stage$discoveries$cloak$en._(_root),
    'voice': _Translations$stories$stage$discoveries$voice$en._(_root),
    'testimony': _Translations$stories$stage$discoveries$testimony$en._(_root),
    'bell': _Translations$stories$stage$discoveries$bell$en._(_root),
    'moon': _Translations$stories$stage$discoveries$moon$en._(_root),
    'chalk': _Translations$stories$stage$discoveries$chalk$en._(_root),
    'hem': _Translations$stories$stage$discoveries$hem$en._(_root),
    'mirror': _Translations$stories$stage$discoveries$mirror$en._(_root),
    'lift': _Translations$stories$stage$discoveries$lift$en._(_root),
    'marks': _Translations$stories$stage$discoveries$marks$en._(_root),
    'score': _Translations$stories$stage$discoveries$score$en._(_root),
    'threshold': _Translations$stories$stage$discoveries$threshold$en._(_root),
    'diagram': _Translations$stories$stage$discoveries$diagram$en._(_root),
    'practice': _Translations$stories$stage$discoveries$practice$en._(_root),
    'reed': _Translations$stories$stage$discoveries$reed$en._(_root),
    'piano': _Translations$stories$stage$discoveries$piano$en._(_root),
    'lise': _Translations$stories$stage$discoveries$lise$en._(_root),
    'bench': _Translations$stories$stage$discoveries$bench$en._(_root),
    'final': _Translations$stories$stage$discoveries$final$en._(_root),
    'tribute': _Translations$stories$stage$discoveries$tribute$en._(_root),
    'model': _Translations$stories$stage$discoveries$model$en._(_root),
    'cast': _Translations$stories$stage$discoveries$cast$en._(_root),
    'audience': _Translations$stories$stage$discoveries$audience$en._(_root),
    'seam': _Translations$stories$stage$discoveries$seam$en._(_root),
    'lining': _Translations$stories$stage$discoveries$lining$en._(_root),
    'coat': _Translations$stories$stage$discoveries$coat$en._(_root),
    'foley': _Translations$stories$stage$discoveries$foley$en._(_root),
    'cue': _Translations$stories$stage$discoveries$cue$en._(_root),
    'steps': _Translations$stories$stage$discoveries$steps$en._(_root),
    'restore': _Translations$stories$stage$discoveries$restore$en._(_root),
    'prompter': _Translations$stories$stage$discoveries$prompter$en._(_root),
  };
  @override
  Map<String, WitnessText> get witnesses => {
    'voice': _Translations$stories$stage$witnesses$voice$en._(_root),
    'final': _Translations$stories$stage$witnesses$final$en._(_root),
    'seam': _Translations$stories$stage$witnesses$seam$en._(_root),
    'prompter': _Translations$stories$stage$witnesses$prompter$en._(_root),
  };
  @override
  Map<String, PuzzleText> get puzzles => {
    'bell': _Translations$stories$stage$puzzles$bell$en._(_root),
    'score': _Translations$stories$stage$puzzles$score$en._(_root),
    'practice': _Translations$stories$stage$puzzles$practice$en._(_root),
    'final': _Translations$stories$stage$puzzles$final$en._(_root),
    'seam': _Translations$stories$stage$puzzles$seam$en._(_root),
    'testimony': _Translations$stories$stage$puzzles$testimony$en._(_root),
    'coat': _Translations$stories$stage$puzzles$coat$en._(_root),
    'cue': _Translations$stories$stage$puzzles$cue$en._(_root),
    'restore': _Translations$stories$stage$puzzles$restore$en._(_root),
  };
  @override
  Map<String, String> get items => {
    'sunHalfTicket': 'Sun half-ticket',
    'moonHalfTicket': 'Moon half-ticket',
    'stageWhite': 'Stage white',
    'mute': 'Mute',
    'rehearsalCoat': 'Rehearsal coat',
    'wholeTicket': 'Whole ticket',
    'posterMagnet': 'Poster magnet',
    'bootLace': 'Boot lace',
    'magnetOnLace': 'Magnet on a lace',
    'bouquetWithoutCard': 'Bouquet without a card',
    'bouquetCard': 'Bouquet card',
    'liseBouquet': 'Lise’s bouquet',
  };
  @override
  Map<String, String> get recipes => {
    'wholeTicket': 'The two halves join up. Across the seam, the “understudy” stamp is complete.',
    'magnetOnLace': 'You tie the lace to the magnet’s ring. It hangs straight at the end of the cord.',
    'liseBouquet': 'You slip the card under the ribbon. “For Lise, who never had her bow.” Four signatures from the company, and a fifth, rubbed out.',
  };
  @override
  Map<String, String> get objectives => {
    'bell': 'Call the three entrances to raise the curtain.',
    'lift': 'Climb up to the flies.',
    'practice': 'Black out the stage.',
    'piano': 'Who steps onstage when the piano stops?',
    'model': 'Find the hidden door in the model.',
    'coat': 'Find the coat’s linings.',
    'testimony': 'Who wore Lise’s coat? Ask at the box office.',
    'cue': 'What did the audience hear when Lise vanished?',
    'restore': 'Give Lise back her entrance.',
    'tribute': 'Give Lise the bow that was stolen from her.',
    'final': 'Set the light for the bow.',
  };
}

// Path: stories.circus.rooms.boxOffice
class _Translations$stories$circus$rooms$boxOffice$en extends Translations$stories$circus$rooms$boxOffice$fr with RoomText {
  _Translations$stories$circus$rooms$boxOffice$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Caravan box office';
  @override
  String get description => 'Blue bulbs frame the ticket window. Behind the glass, a puppet moves its lips in time with yours.';
}

// Path: stories.circus.rooms.caravan
class _Translations$stories$circus$rooms$caravan$en extends Translations$stories$circus$rooms$caravan$fr with RoomText {
  _Translations$stories$circus$rooms$caravan$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Clown’s caravan';
  @override
  String get description => 'Painted smiles are drying on the mirror. The clown always did his make-up with his back to the door.';
}

// Path: stories.circus.rooms.ring
class _Translations$stories$circus$rooms$ring$en extends Translations$stories$circus$rooms$ring$fr with RoomText {
  _Translations$stories$circus$rooms$ring$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Ring of three stools';
  @override
  String get description => 'The sawdust turns slowly with the ring. Above three stools hangs a still pendulum.';
}

// Path: stories.circus.rooms.workshop
class _Translations$stories$circus$rooms$workshop$en extends Translations$stories$circus$rooms$workshop$fr with RoomText {
  _Translations$stories$circus$rooms$workshop$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Automaton workshop';
  @override
  String get description => 'A music box sits on the workbench, next to its punched card.';
}

// Path: stories.circus.rooms.mirrors
class _Translations$stories$circus$rooms$mirrors$en extends Translations$stories$circus$rooms$mirrors$fr with RoomText {
  _Translations$stories$circus$rooms$mirrors$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Hall of mirrors';
  @override
  String get description => 'Dozens of distorting mirrors. Only one is a real mirror, and it shows everything back to front.';
}

// Path: stories.circus.rooms.lastLaugh
class _Translations$stories$circus$rooms$lastLaugh$en extends Translations$stories$circus$rooms$lastLaugh$fr with RoomText {
  _Translations$stories$circus$rooms$lastLaugh$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Circle of the last laugh';
  @override
  String get description => 'In the middle of a small ring, the clown bows to three empty chairs in turn. They creak in reply.';
}

// Path: stories.circus.rooms.photoTent
class _Translations$stories$circus$rooms$photoTent$en extends Translations$stories$circus$rooms$photoTent$fr with RoomText {
  _Translations$stories$circus$rooms$photoTent$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Photographer’s tent · circus summer';
  @override
  String get description => 'It’s the summer the circus stopped at the lake. The photographer wears an empty box round his neck. On his stool, a clown’s jacket is waiting for its owner.';
}

// Path: stories.circus.rooms.organ
class _Translations$stories$circus$rooms$organ$en extends Translations$stories$circus$rooms$organ$fr with RoomText {
  _Translations$stories$circus$rooms$organ$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Parade organ · circus summer';
  @override
  String get description => 'The copper pipes reflect the unlit garlands. On the bellows, a cat has left paw prints.';
}

// Path: stories.circus.rooms.tailor
class _Translations$stories$circus$rooms$tailor$en extends Translations$stories$circus$rooms$tailor$fr with RoomText {
  _Translations$stories$circus$rooms$tailor$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Tailor’s stall · circus summer';
  @override
  String get description => 'Three lengths of cloth hang in the window. At the back, the model of the circus’s little train.';
}

// Path: stories.circus.rooms.railway
class _Translations$stories$circus$rooms$railway$en extends Translations$stories$circus$rooms$railway$fr with RoomText {
  _Translations$stories$circus$rooms$railway$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Terminus train · circus summer';
  @override
  String get description => 'Each wagon carries the set of one act. The last one has been left open, as if someone meant to rush back to it.';
}

// Path: stories.circus.discoveries.poster
class _Translations$stories$circus$discoveries$poster$en extends Translations$stories$circus$discoveries$poster$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$poster$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The faded programme';
  @override
  String get text => 'On the programme, seats are paid in symbols: a star is worth three sous, a moon two, a sun five. The artists’ entrance costs two moons and a star.';
}

// Path: stories.circus.discoveries.coin
class _Translations$stories$circus$discoveries$coin$en extends Translations$stories$circus$discoveries$coin$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$coin$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The holed coin';
  @override
  String get text => 'Under the till, an old sou with a hole through it. Children used to thread it on a string to make it dance.';
}

// Path: stories.circus.discoveries.till
class _Translations$stories$circus$discoveries$till$en extends Translations$stories$circus$discoveries$till$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$till$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The artists’ till';
  @override
  String get text => 'The till rings and unlocks the door to the ring. The puppet whispers: “Stay after the last show.”';
  @override
  String get hint => 'The till wants the price of the artists’ entrance, written on the programme.';
}

// Path: stories.circus.discoveries.puppet
class _Translations$stories$circus$discoveries$puppet$en extends Translations$stories$circus$discoveries$puppet$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$puppet$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The box-office puppet';
  @override
  String get text => 'When you fall silent, the puppet keeps moving its lips. It’s a boy’s voice, repeating “My turn, my turn”, and nobody ever lets him speak.';
}

// Path: stories.circus.discoveries.thread
class _Translations$stories$circus$discoveries$thread$en extends Translations$stories$circus$discoveries$thread$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$thread$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The puppet thread';
  @override
  String get text => 'A blue puppeteer’s thread has unwound across the rug.';
}

// Path: stories.circus.discoveries.diary
class _Translations$stories$circus$discoveries$diary$en extends Translations$stories$circus$discoveries$diary$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$diary$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The back of the mirror';
  @override
  String get target => 'The caravan mirror';
  @override
  String get text =>
      'Behind the mirror, a note from the clown: “Let me keep one photo where I’m frowning. Just one.” On every photo in the caravan, someone has painted his smile back on. You also take down a black cardboard sleeve with a slot in it.';
}

// Path: stories.circus.discoveries.photo
class _Translations$stories$circus$discoveries$photo$en extends Translations$stories$circus$discoveries$photo$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$photo$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The box on the floor';
  @override
  String get text => 'The sou slides through the slot and the false bottom opens. Inside, a single photo: the clown without make-up, frowning. On the back: “For Michael.”';
  @override
  String get hint => 'There’s a copper tab deep in the slot, just beyond the reach of your fingernail.';
}

// Path: stories.circus.discoveries.palette
class _Translations$stories$circus$discoveries$palette$en extends Translations$stories$circus$discoveries$palette$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$palette$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The greasepaint tins';
  @override
  String get text => 'Three make-up tins, one per character: Moon wears a tear, Sun a crown, Rain a spiral.';
}

// Path: stories.circus.discoveries.frame
class _Translations$stories$circus$discoveries$frame$en extends Translations$stories$circus$discoveries$frame$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$frame$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The gilt frame';
  @override
  String get text => 'By the mirror, a small gilt frame, empty. On the back, the clown has written: “For the real picture.”';
}

// Path: stories.circus.discoveries.pendulum
class _Translations$stories$circus$discoveries$pendulum$en extends Translations$stories$circus$discoveries$pendulum$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$pendulum$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The little pendulum';
  @override
  String get text => 'The hanging sou sets the pendulum swinging again. The stools start to turn.';
  @override
  String get hint => 'Only a hook is left at the bottom of the pendulum. A tug makes one of the stools turn a notch.';
}

// Path: stories.circus.discoveries.stools
class _Translations$stories$circus$discoveries$stools$en extends Translations$stories$circus$discoveries$stools$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$stools$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The seating refrain';
  @override
  String get text => 'On the drum, the act’s refrain: “The crown takes the first bow, the spiral the second, the tear the last.”';
}

// Path: stories.circus.discoveries.rehearse
class _Translations$stories$circus$discoveries$rehearse$en extends Translations$stories$circus$discoveries$rehearse$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$rehearse$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Carousel rehearsal';
  @override
  String get target => 'The carousel';
  @override
  String get text => 'The three artists are in place. A trapdoor opens under the ring, down to the workshop.';
  @override
  String get hint => 'The refrain on the drum gives the order of the bows. The greasepaint tins tell which artist wears which design.';
}

// Path: stories.circus.discoveries.umbrella
class _Translations$stories$circus$discoveries$umbrella$en extends Translations$stories$circus$discoveries$umbrella$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$umbrella$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Against the props trunk';
  @override
  String get text => 'Against the prop chest, a yellow umbrella sized for a child. It’s no clown’s prop. The handle is polished from being gripped.';
}

// Path: stories.circus.discoveries.strip
class _Translations$stories$circus$discoveries$strip$en extends Translations$stories$circus$discoveries$strip$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$strip$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The punched strip';
  @override
  String get text => 'The music box’s punched card. Instead of notes, four drawings: a tear, a tear, a spiral, a crown.';
}

// Path: stories.circus.discoveries.box
class _Translations$stories$circus$discoveries$box$en extends Translations$stories$circus$discoveries$box$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$box$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Wind the box';
  @override
  String get target => 'The music box';
  @override
  String get text => 'The box plays its lullaby. At the back of the workshop, a door opens onto the hall of mirrors.';
  @override
  String get hint => 'The make-up tins in the caravan say which artist wears each drawing.';
}

// Path: stories.circus.discoveries.nose
class _Translations$stories$circus$discoveries$nose$en extends Translations$stories$circus$discoveries$nose$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$nose$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The cork nose';
  @override
  String get text => 'A red cork nose with tooth marks in it. Inside, a label gives the clown’s real name: Émile.';
}

// Path: stories.circus.discoveries.threshold
class _Translations$stories$circus$discoveries$threshold$en extends Translations$stories$circus$discoveries$threshold$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$threshold$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The drawn tent';
  @override
  String get text => 'At the end of the punched card, a tent is drawn. You lean closer: it is the summer the circus came to the lake.';
  @override
  String get hint => 'Look at the punched card right to the end.';
}

// Path: stories.circus.discoveries.glass
class _Translations$stories$circus$discoveries$glass$en extends Translations$stories$circus$discoveries$glass$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$glass$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The three reflections';
  @override
  String get text => 'In the true mirror, from left to right: Sun, Moon, Rain. But this mirror shows everything the wrong way round.';
}

// Path: stories.circus.discoveries.name
class _Translations$stories$circus$discoveries$name$en extends Translations$stories$circus$discoveries$name$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$name$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Call Émile';
  @override
  String get target => 'The narrow mirror';
  @override
  String get text => 'You say the name written inside the nose. Behind the mirrors, a man’s voice answers: “I’m finishing my act.” A passage opens onto a small ring.';
  @override
  String get hint => 'Nobody knows the clown’s real name. He kept it on him, in one of his props.';
}

// Path: stories.circus.discoveries.final
class _Translations$stories$circus$discoveries$final$en extends Translations$stories$circus$discoveries$final$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$final$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Turn the ring';
  @override
  String get text => 'The masks turn. The laughter is coming from their painted mouths. Émile steps between them and the photograph. He tosses you the first ball.';
  @override
  String get hint => 'The real mirror in the hall shows the artists back to front.';
}

// Path: stories.circus.discoveries.gift
class _Translations$stories$circus$discoveries$gift$en extends Translations$stories$circus$discoveries$gift$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$gift$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Set down the portrait';
  @override
  String get target => 'The chair by the ring';
  @override
  String get text =>
      'You set the portrait on the first chair. Émile stops bowing. He looks at the picture for a long time: his hand, and a small hand in it. “That’s the real one,” he says. Then he picks up his balls again, without smiling.';
  @override
  String get hint => 'A rectangle of clean wood shows through the dust on the front chair. After every bow, Émile glances down at the empty spot.';
}

// Path: stories.circus.discoveries.photographer
class _Translations$stories$circus$discoveries$photographer$en extends Translations$stories$circus$discoveries$photographer$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$photographer$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Question the photographer';
  @override
  String get text =>
      'The director had the smiles repainted on every print. The photographer gives you a glass lens: Émile kept the rest of the viewer in his caravan. His negative travelled hidden in the organ crate.';
}

// Path: stories.circus.discoveries.ticket
class _Translations$stories$circus$discoveries$ticket$en extends Translations$stories$circus$discoveries$ticket$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$ticket$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The loading slips';
  @override
  String get text => 'The loading slips: the blue wagon for the costumes, the yellow for the wooden stands, the red for the organ.';
}

// Path: stories.circus.discoveries.pipes
class _Translations$stories$circus$discoveries$pipes$en extends Translations$stories$circus$discoveries$pipes$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$pipes$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The departure score';
  @override
  String get text => 'On the organ’s music desk, the score for the convoy’s departure, annotated by Émile: “For the little one.”';
}

// Path: stories.circus.discoveries.song
class _Translations$stories$circus$discoveries$song$en extends Translations$stories$circus$discoveries$song$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$song$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Play the convoy’s departure';
  @override
  String get target => 'The organ keyboard';
  @override
  String get text => 'You play the departure tune. The bellows fold and release a hinged box hidden in the crate. Inside, a strip of negative with tiny figures.';
  @override
  String get hint => 'The departure score is on the music desk.';
}

// Path: stories.circus.discoveries.silks
class _Translations$stories$circus$discoveries$silks$en extends Translations$stories$circus$discoveries$silks$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$silks$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The tailor’s notebook';
  @override
  String get text => 'The tailor’s notebook records the loading order that morning: the organ first, then the costumes, then the stands.';
}

// Path: stories.circus.discoveries.wagons
class _Translations$stories$circus$discoveries$wagons$en extends Translations$stories$circus$discoveries$wagons$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$wagons$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Rebuild the convoy';
  @override
  String get target => 'The model wagons';
  @override
  String get text => 'The little train sets off in the right order. The pennants rise, and the model heads for the terminus.';
  @override
  String get hint => 'The tailor’s notebook gives the loading order, the slips the colour of each wagon.';
}

// Path: stories.circus.discoveries.tailor
class _Translations$stories$circus$discoveries$tailor$en extends Translations$stories$circus$discoveries$tailor$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$tailor$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Talk to the tailor';
  @override
  String get text => '“Heaviest to lightest. Load the stands before the organ and you break the wheels.” The tailor winds his tape measure round his fingers.';
}

// Path: stories.circus.discoveries.convoy
class _Translations$stories$circus$discoveries$convoy$en extends Translations$stories$circus$discoveries$convoy$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$convoy$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The last morning’s loading';
  @override
  String get text =>
      '“So that’s where Émile hid a child, in the organ crate! Five seats sold, four kids in the stands…” The tailor lifts the barrier on the model. “Nobody ever came for that fifth one.”';
  @override
  String get hint => 'The tailor is watching over the model railway. The loading slips and the find inside the organ might jog his memory.';
}

// Path: stories.circus.discoveries.restore
class _Translations$stories$circus$discoveries$restore$en extends Translations$stories$circus$discoveries$restore$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$restore$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Choose a frame on the negative';
  @override
  String get target => 'The circus wagons';
  @override
  String get text =>
      'Under the lens, you make out a child’s fingers in Émile’s hand. His other hand is holding the caravan door. You make a print. On the drying paper, nobody has painted on his smile.';
  @override
  String get hint => 'The negative needs a close look. The photographer and Émile shared the viewer.';
}

// Path: stories.circus.discoveries.horse
class _Translations$stories$circus$discoveries$horse$en extends Translations$stories$circus$discoveries$horse$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$horse$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The folded horse';
  @override
  String get text => 'A paper horse has fallen off the train. The boy who picks it up looks like Adrian, but he’s laughing, his mouth full of sugar.';
}

// Path: stories.circus.discoveries.wagon
class _Translations$stories$circus$discoveries$wagon$en extends Translations$stories$circus$discoveries$wagon$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$wagon$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The open wagon';
  @override
  String get text => 'In the last wagon, a child’s blanket, still warm, and a half-used spool of red thread. Whoever slept here left without taking anything.';
}

// Path: stories.circus.discoveries.prompter
class _Translations$stories$circus$discoveries$prompter$en extends Translations$stories$circus$discoveries$prompter$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$prompter$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Talk to the prompter';
  @override
  String get text =>
      'By the box office, a small man in a bowler hat tears tickets without selling any. His notebook lies open on the counter. On the page: “Tonight, sold out. Front row: someone who didn’t pay.” He underlines the line and winks at you.';
}

// Path: stories.circus.witnesses.final
class _Translations$stories$circus$witnesses$final$en extends Translations$stories$circus$witnesses$final$fr with WitnessText {
  _Translations$stories$circus$witnesses$final$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Émile';
  @override
  String get aside => 'Listen to the sound of the wood. The stool keeps the time.';
  @override
  String get greeting => 'Watch my hands, Michael. As long as there’s a ball in the air, they think I’m smiling. Help me finish the act.';
}

// Path: stories.circus.witnesses.photographer
class _Translations$stories$circus$witnesses$photographer$en extends Translations$stories$circus$witnesses$photographer$fr with WitnessText {
  _Translations$stories$circus$witnesses$photographer$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The photographer';
  @override
  String get aside => 'On the full contact sheet, there’s one second between two smiles. That’s the one I’m looking for.';
  @override
  String get greeting => 'Hold the glass by the edge, Michael. Émile kept the viewer’s cardboard, I kept the lens. His negative is hidden in the organ crate.';
}

// Path: stories.circus.witnesses.tailor
class _Translations$stories$circus$witnesses$tailor$en extends Translations$stories$circus$witnesses$tailor$fr with WitnessText {
  _Translations$stories$circus$witnesses$tailor$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The tailor';
  @override
  String get aside => 'I’ve mended Émile’s costume so many times I could do it in the dark.';
  @override
  String get greeting => 'The organ first, then the costumes. Put the stands at the back and the drawbar lifts and nobody leaves.';
}

// Path: stories.circus.witnesses.prompter
class _Translations$stories$circus$witnesses$prompter$en extends Translations$stories$circus$witnesses$prompter$fr with WitnessText {
  _Translations$stories$circus$witnesses$prompter$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The prompter';
  @override
  String get aside => 'Michael’s going to laugh at his own joke before the punchline again. Act surprised.';
  @override
  String get greeting => 'You never pay, do you? You were at Freddy’s, at Billy’s, at Jason’s. Always in the front row, never a ticket.';
}

// Path: stories.circus.puzzles.till
class _Translations$stories$circus$puzzles$till$en extends Translations$stories$circus$puzzles$till$fr with PuzzleText {
  _Translations$stories$circus$puzzles$till$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Dial the price of one artists’ entrance.';
  @override
  List<String> get labels => [
    'Tens',
    'Units',
  ];
  @override
  List<String> get positions => [
    '0',
    '1',
    '2',
    '3',
    '4',
    '5',
    '6',
    '7',
    '8',
    '9',
  ];
}

// Path: stories.circus.puzzles.rehearse
class _Translations$stories$circus$puzzles$rehearse$en extends Translations$stories$circus$puzzles$rehearse$fr with PuzzleText {
  _Translations$stories$circus$puzzles$rehearse$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Put the artists in the order of the refrain. You can turn the three stools one notch, or swap the first two.';
  @override
  List<String> get labels => [
    'Turn the stools',
    'Swap the first two',
  ];
}

// Path: stories.circus.puzzles.box
class _Translations$stories$circus$puzzles$box$en extends Translations$stories$circus$puzzles$box$fr with PuzzleText {
  _Translations$stories$circus$puzzles$box$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Punch the card: one note per column, on the line of the artist who wears the drawing.';
  @override
  List<String> get labels => [
    'Rain',
    'Moon',
    'Sun',
  ];
}

// Path: stories.circus.puzzles.final
class _Translations$stories$circus$puzzles$final$en extends Translations$stories$circus$puzzles$final$fr with PuzzleText {
  _Translations$stories$circus$puzzles$final$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Put the artists back in their real order, not the mirror’s.';
  @override
  List<String> get labels => [
    'Turn the stools',
    'Swap the first two',
  ];
}

// Path: stories.circus.puzzles.photographer
class _Translations$stories$circus$puzzles$photographer$en extends Translations$stories$circus$puzzles$photographer$fr with PuzzleText {
  _Translations$stories$circus$puzzles$photographer$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'According to the photographer, what did the posters hide about Émile’s real face?';
  @override
  List<String> get labels => [
    'Why this empty box?',
    'Who painted the posters?',
    'What did Émile do when posing?',
  ];
  @override
  List<String> get positions => [
    'The smile was added after the sitting',
    'Émile painted his smile himself',
    'The picture was taken during a fall',
  ];
  @override
  List<String> get replies => [
    'I kept the scraps of rejected prints in it. Émile took them back to make little paper horses. One morning he gave them all away to the children.',
    'A painter paid by the ringmaster. He drew red crescents over the lips, even when the lips were closed. We lost faces that way.',
    'He waited for permission to get up. It’s hard to keep still when you’re used to falling on purpose. He only laughed once it was over.',
  ];
}

// Path: stories.circus.puzzles.convoy
class _Translations$stories$circus$puzzles$convoy$en extends Translations$stories$circus$puzzles$convoy$fr with PuzzleText {
  _Translations$stories$circus$puzzles$convoy$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'The tailor saw the convoy leave. Compare his account with the loading slips and what the photographer told you. What happened?';
  @override
  List<String> get labels => [
    'Who loaded the organ?',
    'Why did the wagon stay open?',
    'Did the ringmaster count the children?',
  ];
  @override
  List<String> get positions => [
    'Émile hid a child in the organ crate.',
    'The ringmaster locked Émile in the wagon.',
    'A child stole the takings.',
  ];
  @override
  List<String> get replies => [
    'Émile, all on his own. I offered to help. He put a finger to his lips and started singing a lullaby.',
    'I saw four little fingers under the lid of the crate. Émile wedged the wagon door open to let the air in.',
    'He counted the takings, not the children. Five seats sold, four kids in the stands.',
  ];
}

// Path: stories.circus.puzzles.wagons
class _Translations$stories$circus$puzzles$wagons$en extends Translations$stories$circus$puzzles$wagons$fr with PuzzleText {
  _Translations$stories$circus$puzzles$wagons$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'At the terminus, the wagons arrive in the reverse of their loading order. Make up the train in that arrival order, using the siding.';
  @override
  List<String> get labels => [
    'Shunt into siding',
    'Send to the terminus',
    'Pull out of the siding',
  ];
  @override
  List<String> get positions => [
    'Blue',
    'Yellow',
    'Red',
  ];
}

// Path: stories.circus.puzzles.restore
class _Translations$stories$circus$puzzles$restore$en extends Translations$stories$circus$puzzles$restore$fr with PuzzleText {
  _Translations$stories$circus$puzzles$restore$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt =>
      'Three frames follow one another on the negative. The ringmaster wants the bow photo for his poster. Émile wanted to keep the one where a child comes through the door. Which one do you print for him?';
  @override
  List<String> get labels => [
    'Émile in front of the closed door',
    'A hand in the gap',
    'The bow on the step',
  ];
  @override
  List<String> get replies => [
    'In this frame, the bolt is still drawn.',
    'Two hands meet in the gap of the door.',
    'That’s the bow the ringmaster had printed by the hundred.',
  ];
}

// Path: stories.dawn.rooms.ashes
class _Translations$stories$dawn$rooms$ashes$en extends Translations$stories$dawn$rooms$ashes$fr with RoomText {
  _Translations$stories$dawn$rooms$ashes$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Circle of ashes';
  @override
  String get description => 'The fire is out. Freddy’s hat smells of wet wool. The sets of all five tales stand among the pines.';
}

// Path: stories.dawn.rooms.costumes
class _Translations$stories$dawn$rooms$costumes$en extends Translations$stories$dawn$rooms$costumes$fr with RoomText {
  _Translations$stories$dawn$rooms$costumes$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Costume tent';
  @override
  String get description => 'A theatre tent has sprung up among the pines, full of Billy’s props. Three small follow spots hang from the roof.';
}

// Path: stories.dawn.rooms.trail
class _Translations$stories$dawn$rooms$trail$en extends Translations$stories$dawn$rooms$trail$fr with RoomText {
  _Translations$stories$dawn$rooms$trail$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Rangers’ trail';
  @override
  String get description => 'Behind you, the tent sags. The trees bear the markers of Jason’s mother.';
}

// Path: stories.dawn.rooms.mirrors
class _Translations$stories$dawn$rooms$mirrors$en extends Translations$stories$dawn$rooms$mirrors$fr with RoomText {
  _Translations$stories$dawn$rooms$mirrors$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Caravan of mirrors';
  @override
  String get description => 'Michael’s circus caravan has stopped at the end of the path. On the steps, his coin is still spinning. Three masks guard the little door at the back.';
}

// Path: stories.dawn.rooms.rescue
class _Translations$stories$dawn$rooms$rescue$en extends Translations$stories$dawn$rooms$rescue$fr with RoomText {
  _Translations$stories$dawn$rooms$rescue$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Rescue post';
  @override
  String get description => 'A roadside rescue post. The aerial bears the number six. Adrian is speaking through every loudspeaker. Behind his voice, you can hear the day breaking.';
}

// Path: stories.dawn.rooms.road
class _Translations$stories$dawn$rooms$road$en extends Translations$stories$dawn$rooms$road$fr with RoomText {
  _Translations$stories$dawn$rooms$road$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Morning road';
  @override
  String get description => 'The morning road. The first bus is coming down towards the valley.';
}

// Path: stories.dawn.discoveries.lamp
class _Translations$stories$dawn$discoveries$lamp$en extends Translations$stories$dawn$discoveries$lamp$fr with DiscoveryText {
  _Translations$stories$dawn$discoveries$lamp$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Freddy’s torch';
  @override
  String get text => 'Freddy’s torch, dropped in the grass. Its battery is gone.';
}

// Path: stories.dawn.discoveries.cell
class _Translations$stories$dawn$discoveries$cell$en extends Translations$stories$dawn$discoveries$cell$fr with DiscoveryText {
  _Translations$stories$dawn$discoveries$cell$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The pocket radio';
  @override
  String get text => 'Under the receiver’s lid, a spare battery.';
}

// Path: stories.dawn.discoveries.page
class _Translations$stories$dawn$discoveries$page$en extends Translations$stories$dawn$discoveries$page$fr with DiscoveryText {
  _Translations$stories$dawn$discoveries$page$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Read the last page';
  @override
  String get target => 'The pinned page';
  @override
  String get text => 'You shine the light through the last page. On the back, someone has copied out Billy’s instruction for the bow: “Only the centre stays lit.” A chalk line leads to a tent.';
  @override
  String get hint => 'There’s writing on the other side. The embers shine through the paper just enough to make out a letter or two.';
}

// Path: stories.dawn.discoveries.embers
class _Translations$stories$dawn$discoveries$embers$en extends Translations$stories$dawn$discoveries$embers$fr with DiscoveryText {
  _Translations$stories$dawn$discoveries$embers$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Listen to the embers';
  @override
  String get target => 'The embers';
  @override
  String get text => 'Between two crackles, the embers repeat Adrian’s sentence. Each time, a word is missing.';
}

// Path: stories.dawn.discoveries.play
class _Translations$stories$dawn$discoveries$play$en extends Translations$stories$dawn$discoveries$play$fr with DiscoveryText {
  _Translations$stories$dawn$discoveries$play$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Give the light';
  @override
  String get target => 'The stage lights';
  @override
  String get text => 'Only one shadow is left on the canvas. It points to Jason’s trail.';
  @override
  String get hint => 'The last page of the notebook says which lamp to leave on.';
}

// Path: stories.dawn.discoveries.map
class _Translations$stories$dawn$discoveries$map$en extends Translations$stories$dawn$discoveries$map$fr with DiscoveryText {
  _Translations$stories$dawn$discoveries$map$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The coat lining';
  @override
  String get text => 'Inside a coat, Jason has embroidered a route: first the alder, A, then the birch, B. The cedar, C, fell in the night.';
}

// Path: stories.dawn.discoveries.cross
class _Translations$stories$dawn$discoveries$cross$en extends Translations$stories$dawn$discoveries$cross$fr with DiscoveryText {
  _Translations$stories$dawn$discoveries$cross$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Follow the markers';
  @override
  String get target => 'The trail markers';
  @override
  String get text => 'You come out of the circle of trees. At the end of the path, a caravan is waiting.';
  @override
  String get hint => 'The route is embroidered in a coat in the tent.';
}

// Path: stories.dawn.discoveries.reflection
class _Translations$stories$dawn$discoveries$reflection$en extends Translations$stories$dawn$discoveries$reflection$fr with DiscoveryText {
  _Translations$stories$dawn$discoveries$reflection$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The masks in the window';
  @override
  String get text => 'In the caravan’s window, the masks are reflected in the order Moon, Rain, Sun. The reflection reverses everything, as under the big top.';
}

// Path: stories.dawn.discoveries.wheel
class _Translations$stories$dawn$discoveries$wheel$en extends Translations$stories$dawn$discoveries$wheel$fr with DiscoveryText {
  _Translations$stories$dawn$discoveries$wheel$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Turn the three masks';
  @override
  String get target => 'The wheel of masks';
  @override
  String get text => 'The little door opens onto a path to the road. On the steps, Michael’s coin finally falls, tails up.';
  @override
  String get hint => 'The masks in the window are back to front.';
}

// Path: stories.dawn.discoveries.label
class _Translations$stories$dawn$discoveries$label$en extends Translations$stories$dawn$discoveries$label$fr with DiscoveryText {
  _Translations$stories$dawn$discoveries$label$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The dawn calls';
  @override
  String get text =>
      'A notice is pinned to the wall: “Two lines are still replaying the tests recorded at midnight. Before you send anyone out on the road, ask the person on the line what they can see from their window.”';
}

// Path: stories.dawn.discoveries.radio
class _Translations$stories$dawn$discoveries$radio$en extends Translations$stories$dawn$discoveries$radio$fr with DiscoveryText {
  _Translations$stories$dawn$discoveries$radio$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Call the ranger post';
  @override
  String get target => 'The emergency radio';
  @override
  String get text =>
      '“I can see your light through the trees,” says the operator. You tell her about the four by the lake. “I’m sending help. Can you see the headlights of the bus? The driver will wait for you.”';
  @override
  String get hint => 'The notice on the wall says how to tell which line is answering live.';
}

// Path: stories.dawn.discoveries.exit
class _Translations$stories$dawn$discoveries$exit$en extends Translations$stories$dawn$discoveries$exit$fr with DiscoveryText {
  _Translations$stories$dawn$discoveries$exit$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Take down the headset';
  @override
  String get target => 'The headset';
  @override
  String get text => 'Stay. Tell us how it ends.';
  @override
  String get hint => 'First find the line that answers live.';
}

// Path: stories.dawn.discoveries.driver
class _Translations$stories$dawn$discoveries$driver$en extends Translations$stories$dawn$discoveries$driver$fr with DiscoveryText {
  _Translations$stories$dawn$discoveries$driver$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Talk to the driver';
  @override
  String get text => 'The driver keeps his foot on the brake and opens the door for you.';
}

// Path: stories.dawn.discoveries.bus
class _Translations$stories$dawn$discoveries$bus$en extends Translations$stories$dawn$discoveries$bus$fr with DiscoveryText {
  _Translations$stories$dawn$discoveries$bus$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Get on the bus';
  @override
  String get target => 'The bus door';
  @override
  String get text => 'The door closes behind you. The bus leaves Bluestock.';
  @override
  String get hint => 'The driver is waiting at the stop.';
}

// Path: stories.dawn.discoveries.prompter
class _Translations$stories$dawn$discoveries$prompter$en extends Translations$stories$dawn$discoveries$prompter$fr with DiscoveryText {
  _Translations$stories$dawn$discoveries$prompter$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Talk to the prompter';
  @override
  String get text =>
      'At the side of the road, the small man in the bowler hat closes his notebook for the first time all night. He tears out the last page and hands it to you: six seats drawn around a fire. Five have a name. On the sixth he has written “present”, underlined twice.';
}

// Path: stories.dawn.witnesses.driver
class _Translations$stories$dawn$witnesses$driver$en extends Translations$stories$dawn$witnesses$driver$fr with WitnessText {
  _Translations$stories$dawn$witnesses$driver$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The driver';
  @override
  String get aside => 'The lake is behind us. You can sit by the window.';
  @override
  String get greeting => 'The lookout called me. Help’s on the way. Hop in, I’ve kept the front seat for you. Shall I leave the light on?';
}

// Path: stories.dawn.witnesses.prompter
class _Translations$stories$dawn$witnesses$prompter$en extends Translations$stories$dawn$witnesses$prompter$fr with WitnessText {
  _Translations$stories$dawn$witnesses$prompter$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The prompter';
  @override
  String get aside => 'Sit up front. The back of the bus is for the ones people forget to count.';
  @override
  String get greeting => 'That’s the last page. I counted you in all five stories, you know. One more than expected, every time. The others can’t count to six.';
}

// Path: stories.dawn.puzzles.play
class _Translations$stories$dawn$puzzles$play$en extends Translations$stories$dawn$puzzles$play$fr with PuzzleText {
  _Translations$stories$dawn$puzzles$play$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Bring back the lighting for the bow. Each switch turns its own lamp and the ones beside it on or off.';
  @override
  List<String> get labels => [
    'Stage left',
    'Centre',
    'Stage right',
  ];
}

// Path: stories.dawn.puzzles.cross
class _Translations$stories$dawn$puzzles$cross$en extends Translations$stories$dawn$puzzles$cross$fr with PuzzleText {
  _Translations$stories$dawn$puzzles$cross$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Go by the two trees from the coat, in order, and reach the way out.';
  @override
  List<String> get labels => [
    'North',
    'East',
    'South',
    'West',
  ];
}

// Path: stories.dawn.puzzles.wheel
class _Translations$stories$dawn$puzzles$wheel$en extends Translations$stories$dawn$puzzles$wheel$fr with PuzzleText {
  _Translations$stories$dawn$puzzles$wheel$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Put the masks back in their real order to open the door.';
  @override
  List<String> get labels => [
    'Turn the masks',
    'Swap the first two',
  ];
}

// Path: stories.dawn.puzzles.radio
class _Translations$stories$dawn$puzzles$radio$en extends Translations$stories$dawn$puzzles$radio$fr with PuzzleText {
  _Translations$stories$dawn$puzzles$radio$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Two of the three lines are replaying midnight tests. Question each station, then keep the one that can see the road this morning.';
  @override
  List<String> get labels => [
    'Call the jetty',
    'Call the lookout',
    'Call the studios',
  ];
  @override
  List<String> get positions => [
    'Keep the jetty',
    'Keep the lookout',
    'Keep the studios',
  ];
  @override
  List<String> get replies => [
    'Midnight sharp. Pier test… Midnight sharp. Pier test…',
    'Wait, those headlights are blinding me… The bus just came round the bend below my window.',
    'Night test, studio two… Night test, studio two…',
  ];
}

// Path: stories.forest.rooms.trailhead
class _Translations$stories$forest$rooms$trailhead$en extends Translations$stories$forest$rooms$trailhead$fr with RoomText {
  _Translations$stories$forest$rooms$trailhead$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Trailhead';
  @override
  String get description => 'The marker sign leans towards the river. The rain has washed the chalk off the arrows.';
}

// Path: stories.forest.rooms.cabin
class _Translations$stories$forest$rooms$cabin$en extends Translations$stories$forest$rooms$cabin$fr with RoomText {
  _Translations$stories$forest$rooms$cabin$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Ranger’s cabin';
  @override
  String get description => 'The stove is cold. A sweater, still damp, hangs from a hook above the logbook.';
}

// Path: stories.forest.rooms.ford
class _Translations$stories$forest$rooms$ford$en extends Translations$stories$forest$rooms$ford$fr with RoomText {
  _Translations$stories$forest$rooms$ford$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Alder ford';
  @override
  String get description => 'The footbridge hangs broken over the water. Under the surface, stones mark out a way across.';
}

// Path: stories.forest.rooms.grove
class _Translations$stories$forest$rooms$grove$en extends Translations$stories$forest$rooms$grove$fr with RoomText {
  _Translations$stories$forest$rooms$grove$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Birch circle';
  @override
  String get description => 'The birches bear notches at three heights. Above the branches you can see the roof of the lookout.';
}

// Path: stories.forest.rooms.lookout
class _Translations$stories$forest$rooms$lookout$en extends Translations$stories$forest$rooms$lookout$fr with RoomText {
  _Translations$stories$forest$rooms$lookout$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Ranger lookout';
  @override
  String get description => 'A telescope is trained on the yew clearing below. A rope ladder leads down to it.';
}

// Path: stories.forest.rooms.hollowYew
class _Translations$stories$forest$rooms$hollowYew$en extends Translations$stories$forest$rooms$hollowYew$fr with RoomText {
  _Translations$stories$forest$rooms$hollowYew$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Hollow yew';
  @override
  String get description => 'A huge yew has grown around a ranger’s bell. Around it, the clearing where the Shadow stands.';
}

// Path: stories.forest.rooms.quay
class _Translations$stories$forest$rooms$quay$en extends Translations$stories$forest$rooms$quay$fr with RoomText {
  _Translations$stories$forest$rooms$quay$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'High-water quay · the flood';
  @override
  String get description => 'It’s the night of the flood. A boat rubs against the quay. The ferrywoman holds the rope in one hand and a small folded life jacket in the other.';
}

// Path: stories.forest.rooms.windStation
class _Translations$stories$forest$rooms$windStation$en extends Translations$stories$forest$rooms$windStation$fr with RoomText {
  _Translations$stories$forest$rooms$windStation$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Wind station · the flood';
  @override
  String get description => 'The anemometer spins in the flood wind. Against the wall stands the big water gauge your mother read every day.';
}

// Path: stories.forest.rooms.nursery
class _Translations$stories$forest$rooms$nursery$en extends Translations$stories$forest$rooms$nursery$fr with RoomText {
  _Translations$stories$forest$rooms$nursery$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Ranger nursery · the flood';
  @override
  String get description => 'Under the glass, three rows of seedlings are waiting for their labels. Above each row, a weathervane.';
}

// Path: stories.forest.rooms.refuge
class _Translations$stories$forest$rooms$refuge$en extends Translations$stories$forest$rooms$refuge$fr with RoomText {
  _Translations$stories$forest$rooms$refuge$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Flood shelter · the flood';
  @override
  String get description => 'The shelter where the rangers waited for the water to go down. Behind a pane of glass, the last map of the basin.';
}

// Path: stories.forest.discoveries.sign
class _Translations$stories$forest$discoveries$sign$en extends Translations$stories$forest$discoveries$sign$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$sign$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The marker sign';
  @override
  String get text => 'The marker initials your mother drew for you: A for the alder by the water, B for the birch in the middle, C for the cedar on the far bank.';
}

// Path: stories.forest.discoveries.ribbon
class _Translations$stories$forest$discoveries$ribbon$en extends Translations$stories$forest$discoveries$ribbon$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$ribbon$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The marker ribbon';
  @override
  String get text => 'A red trail ribbon, sewn by hand. As a child, you could spot it from a long way off.';
}

// Path: stories.forest.discoveries.boots
class _Translations$stories$forest$discoveries$boots$en extends Translations$stories$forest$discoveries$boots$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$boots$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The pair of shoes';
  @override
  String get text => 'Your mother’s shoes, side by side. The soles are dry, as if nobody had ever worn them.';
}

// Path: stories.forest.discoveries.clapper
class _Translations$stories$forest$discoveries$clapper$en extends Translations$stories$forest$discoveries$clapper$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$clapper$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The clapper on the stump';
  @override
  String get text => 'On the stump, a brass bell clapper. Your mother took it out to walk quietly and only put it back to call.';
}

// Path: stories.forest.discoveries.fish
class _Translations$stories$forest$discoveries$fish$en extends Translations$stories$forest$discoveries$fish$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$fish$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The fish on the birch';
  @override
  String get text =>
      'At a child’s height, someone has carved a fish into the bark. Underneath, tally marks counted in fives. The last stroke stands alone, deeper than the others. The shavings are still fresh.';
}

// Path: stories.forest.discoveries.compass
class _Translations$stories$forest$discoveries$compass$en extends Translations$stories$forest$discoveries$compass$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$compass$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The cracked case';
  @override
  String get text => 'A compass with a cracked case. It still works, but the lid falls open as soon as you turn it over.';
}

// Path: stories.forest.discoveries.ledger
class _Translations$stories$forest$discoveries$ledger$en extends Translations$stories$forest$discoveries$ledger$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$ledger$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The flood logbook';
  @override
  String get text => 'The flood logbook, in your mother’s hand: “Footbridge under water: cross by the stones. Alder first, then cedar. Never touch the birch on the island.”';
}

// Path: stories.forest.discoveries.drawer
class _Translations$stories$forest$discoveries$drawer$en extends Translations$stories$forest$discoveries$drawer$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$drawer$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The map under glass';
  @override
  String get text => 'The ribbon keeps the compass shut. You use it to turn the map under the glass to the north, and the way across the ford appears.';
  @override
  String get hint => 'The map turns under the glass. An arrow marks north on the paper, but there’s no mark on the frame.';
}

// Path: stories.forest.discoveries.keepsake
class _Translations$stories$forest$discoveries$keepsake$en extends Translations$stories$forest$discoveries$keepsake$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$keepsake$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The sweater pocket';
  @override
  String get text => 'In the sweater pocket, a coloured-in map called “the long way”. Your mother drew it so you wouldn’t count the days she was gone.';
}

// Path: stories.forest.discoveries.cross
class _Translations$stories$forest$discoveries$cross$en extends Translations$stories$forest$discoveries$cross$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$cross$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Cross the stones';
  @override
  String get target => 'The stepping stones';
  @override
  String get text => 'You go from stone to stone to the bank. Behind you, on the island, the Shadow waves an arm that looks like your mother’s.';
  @override
  String get hint => 'The logbook names the trees to follow, the sign at the trailhead their initials.';
}

// Path: stories.forest.discoveries.whistle
class _Translations$stories$forest$discoveries$whistle$en extends Translations$stories$forest$discoveries$whistle$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$whistle$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The ranger’s whistle';
  @override
  String get text => 'Your mother’s whistle, fallen between two stones. When you blow it, the sound comes back from the far bank before you’ve finished.';
}

// Path: stories.forest.discoveries.bark
class _Translations$stories$forest$discoveries$bark$en extends Translations$stories$forest$discoveries$bark$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$bark$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Read the notches';
  @override
  String get target => 'The notches in the birch';
  @override
  String get text => 'As a child, you always made the lowest notch. On the first tree it faces east, on the second north, on the third west. The higher notches are fresh.';
}

// Path: stories.forest.discoveries.call
class _Translations$stories$forest$discoveries$call$en extends Translations$stories$forest$discoveries$call$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$call$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Answer the woods';
  @override
  String get target => 'The stump';
  @override
  String get text => 'Your whistle drowns out the false voice. A flock of jays rises above the lookout.';
  @override
  String get hint => 'The voice is imitating your mother. You’d need a sound louder than hers.';
}

// Path: stories.forest.discoveries.bearings
class _Translations$stories$forest$discoveries$bearings$en extends Translations$stories$forest$discoveries$bearings$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$bearings$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Point the stakes';
  @override
  String get target => 'The trail markers';
  @override
  String get text => 'The three stakes line up with your childhood notches. They point at the lookout’s ladder in the branches.';
  @override
  String get hint => 'Trust the lowest notches, the ones you made as a child.';
}

// Path: stories.forest.discoveries.threshold
class _Translations$stories$forest$discoveries$threshold$en extends Translations$stories$forest$discoveries$threshold$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$threshold$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The ferry bell';
  @override
  String get text => 'In the distance, the ferry bell answers your whistle. You follow the sound: it is the night of the flood.';
  @override
  String get hint => 'The false voice drowns everything out. Silence it first.';
}

// Path: stories.forest.discoveries.scope
class _Translations$stories$forest$discoveries$scope$en extends Translations$stories$forest$discoveries$scope$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$scope$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The telescope';
  @override
  String get text =>
      'Through the telescope, the Shadow stands at the foot of the birch in the middle of the clearing. To get back, you have to go by the cedar, then the alder, keeping clear of the birch.';
}

// Path: stories.forest.discoveries.tally
class _Translations$stories$forest$discoveries$tally$en extends Translations$stories$forest$discoveries$tally$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$tally$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The notches on the door frame';
  @override
  String get text => 'On the door frame, children’s heights. Two stop on the same day: yours, and a boy called Adrian’s, a hand shorter. Your mother’s writing shakes on his name.';
}

// Path: stories.forest.discoveries.final
class _Translations$stories$forest$discoveries$final$en extends Translations$stories$forest$discoveries$final$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$final$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Reach the voice';
  @override
  String get text => 'You skirt the birch. Your mother’s bell is still swinging on the far side of the trail. The Shadow doubles back.';
  @override
  String get hint => 'The path you saw through the telescope, and the compass to keep to it.';
}

// Path: stories.forest.discoveries.lure
class _Translations$stories$forest$discoveries$lure$en extends Translations$stories$forest$discoveries$lure$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$lure$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Ring the bell';
  @override
  String get target => 'The bell in the yew tree';
  @override
  String get text =>
      'You put the clapper back in the yew’s bell and pull the strap. The sound carries towards the river. The Shadow turns its head to the water, as on the night of the flood, and moves away from the path.';
  @override
  String get hint => 'The bell swings without a sound. Inside, an iron ring has been rubbed smooth.';
}

// Path: stories.forest.discoveries.ferry
class _Translations$stories$forest$discoveries$ferry$en extends Translations$stories$forest$discoveries$ferry$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$ferry$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Question the ferrywoman';
  @override
  String get text => 'The ferrywoman brought two children back. The Shadow was in her boat: your mother lured it onto the bank by ringing her bell.';
}

// Path: stories.forest.discoveries.passenger
class _Translations$stories$forest$discoveries$passenger$en extends Translations$stories$forest$discoveries$passenger$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$passenger$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The second child';
  @override
  String get text => '“Adrian.” The ferrywoman says his name again, then frees the rope holding the gauge in place. “I left him on the quay. I thought someone would come for him.”';
  @override
  String get hint => 'The ferrywoman is trying to remember the second child’s name. At the lookout, your mother marked your heights.';
}

// Path: stories.forest.discoveries.depth
class _Translations$stories$forest$discoveries$depth$en extends Translations$stories$forest$discoveries$depth$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$depth$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The level markers';
  @override
  String get text => 'On a post of the quay, your mother has painted that night’s level: a line at a child’s chest height.';
}

// Path: stories.forest.discoveries.vest
class _Translations$stories$forest$discoveries$vest$en extends Translations$stories$forest$discoveries$vest$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$vest$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The vest on the post';
  @override
  String get text => 'A small yellow life jacket is drying on a mooring post. Inside the collar, a name was written in marker, then bleached out. Only the end is left: “…rian”.';
}

// Path: stories.forest.discoveries.level
class _Translations$stories$forest$discoveries$level$en extends Translations$stories$forest$discoveries$level$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$level$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Rebuild the level';
  @override
  String get target => 'The water gauge';
  @override
  String get text => 'You raise the gauge to the level painted on the quay. In its groove, an old float comes free. On the wood, three marker colours have survived the water.';
  @override
  String get hint => 'The gauge needs that night’s level. It’s painted somewhere on the quay.';
}

// Path: stories.forest.discoveries.wind
class _Translations$stories$forest$discoveries$wind$en extends Translations$stories$forest$discoveries$wind$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$wind$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The wind notebook';
  @override
  String get text => 'Your mother’s notebook: each weathervane in the nursery turns to the wind its tree likes best. The birch likes the north, the alder the west, the cedar the east.';
}

// Path: stories.forest.discoveries.seed
class _Translations$stories$forest$discoveries$seed$en extends Translations$stories$forest$discoveries$seed$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$seed$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The seedling labels';
  @override
  String get text => 'The labels of the three rows of seedlings: alder, birch, cedar.';
}

// Path: stories.forest.discoveries.seedling
class _Translations$stories$forest$discoveries$seedling$en extends Translations$stories$forest$discoveries$seedling$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$seedling$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The seedling silhouette';
  @override
  String get text =>
      'Someone has planted seedlings in the shape of a child, arms by its sides. Where the heart would be, a red thread is tied to a cane. The soil has been pressed down by small hands.';
}

// Path: stories.forest.discoveries.plant
class _Translations$stories$forest$discoveries$plant$en extends Translations$stories$forest$discoveries$plant$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$plant$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Set the vanes back';
  @override
  String get target => 'The weather vanes';
  @override
  String get text => 'You turn each weathervane to its tree’s wind. Behind the nursery, a path that stayed above the water leads to the shelter.';
  @override
  String get hint => 'The notebook in the wind station says which way each weathervane faces.';
}

// Path: stories.forest.discoveries.restore
class _Translations$stories$forest$discoveries$restore$en extends Translations$stories$forest$discoveries$restore$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$restore$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Hold the float against the pane';
  @override
  String get target => 'The map behind cracked glass';
  @override
  String get text =>
      'The bottom of the float settles on the waterline. At that height, the wave carved in the wood meets a pencil line on the map: your mother went round the basin by the hollow yew. At the end of the line, she drew her little bell.';
  @override
  String get hint => 'The float from the wind station bears the same wave as the map.';
}

// Path: stories.forest.discoveries.heights
class _Translations$stories$forest$discoveries$heights$en extends Translations$stories$forest$discoveries$heights$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$heights$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The heights on the door';
  @override
  String get text => 'When you finally grew past the first line on the door, your mother drew a tiny wave above it. “You grow even when nobody’s looking.”';
}

// Path: stories.forest.discoveries.strap
class _Translations$stories$forest$discoveries$strap$en extends Translations$stories$forest$discoveries$strap$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$strap$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The strap on the nail';
  @override
  String get text => 'A leather strap hangs from a nail, tied in a loop. It’s as wide as a bell clapper. The leather is worn where a hand used to pull.';
}

// Path: stories.forest.discoveries.prompter
class _Translations$stories$forest$discoveries$prompter$en extends Translations$stories$forest$discoveries$prompter$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$prompter$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Talk to the prompter';
  @override
  String get text =>
      'At the edge of the ford, a small man in a bowler hat stands with his feet in the water and his shoes dry. He says he’s the fishing warden, but he has no rod and no net, only a notebook. On the page he has drawn a fish and a row of tally marks: four, then a thinner fifth. When he sees you, he adds a sixth.';
}

// Path: stories.forest.witnesses.final
class _Translations$stories$forest$witnesses$final$en extends Translations$stories$forest$witnesses$final$fr with WitnessText {
  _Translations$stories$forest$witnesses$final$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The Shadow';
  @override
  String get aside => 'Something turns its head in the hollow of the yew.';
  @override
  String get greeting => 'Jason… If you want to find me, bring me my bell.';
}

// Path: stories.forest.witnesses.ferry
class _Translations$stories$forest$witnesses$ferry$en extends Translations$stories$forest$witnesses$ferry$fr with WitnessText {
  _Translations$stories$forest$witnesses$ferry$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The ferrywoman';
  @override
  String get aside => 'Your mother used to measure the two of you up at the lookout. Said one day you’d be too tall to fit through the door.';
  @override
  String get greeting => 'I brought both boys back in my boat. That thing had climbed in with them. The ranger rang her bell on the bank to draw it away from us.';
}

// Path: stories.forest.witnesses.prompter
class _Translations$stories$forest$witnesses$prompter$en extends Translations$stories$forest$witnesses$prompter$fr with WitnessText {
  _Translations$stories$forest$witnesses$prompter$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The prompter';
  @override
  String get aside => 'Nothing’s biting tonight. Except the story.';
  @override
  String get greeting =>
      'Fishing warden. Yes, yes, look at the hat. Jason always tells this bit too fast, so I stand at the ford to slow people down. Crossing? Go on, I’ll count you. Counting’s all I do.';
}

// Path: stories.forest.puzzles.cross
class _Translations$stories$forest$puzzles$cross$en extends Translations$stories$forest$puzzles$cross$fr with PuzzleText {
  _Translations$stories$forest$puzzles$cross$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Cross by the two trees in the logbook, in order. Don’t go by the third.';
  @override
  List<String> get labels => [
    'North',
    'East',
    'South',
    'West',
  ];
}

// Path: stories.forest.puzzles.bearings
class _Translations$stories$forest$puzzles$bearings$en extends Translations$stories$forest$puzzles$bearings$fr with PuzzleText {
  _Translations$stories$forest$puzzles$bearings$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Turn each stake towards the notch you made as a child on its tree. A rope links them: when one turns a quarter, its neighbours turn back as much.';
  @override
  List<String> get labels => [
    'Tree 1',
    'Tree 2',
    'Tree 3',
  ];
}

// Path: stories.forest.puzzles.final
class _Translations$stories$forest$puzzles$final$en extends Translations$stories$forest$puzzles$final$fr with PuzzleText {
  _Translations$stories$forest$puzzles$final$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Go back by the path you saw through the telescope, without passing the Shadow’s tree.';
  @override
  List<String> get labels => [
    'North',
    'East',
    'South',
    'West',
  ];
}

// Path: stories.forest.puzzles.ferry
class _Translations$stories$forest$puzzles$ferry$en extends Translations$stories$forest$puzzles$ferry$fr with PuzzleText {
  _Translations$stories$forest$puzzles$ferry$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'The ferrywoman made the crossing during the flood. Who drew the Shadow away from the children?';
  @override
  List<String> get labels => [
    'How many vests?',
    'Where did the bell come from?',
    'Who was minding the boat?',
  ];
  @override
  List<String> get positions => [
    'The youngest boy',
    'The ranger, from the bank',
    'The ferrywoman, in the boat',
  ];
  @override
  List<String> get replies => [
    'Two vests for two kids, you and the little one who didn’t talk much. I counted them when we left and when we arrived. And yet the boat wouldn’t ride up in the water.',
    'From the bank. The ranger was waving her arm at the end of the quay. I saw the thing at the bottom of my boat turn its head, then dive toward her.',
    'Me. I was still holding the rope when the boys could touch the bottom. The bottom of the boat already smelled of wet earth.',
  ];
}

// Path: stories.forest.puzzles.passenger
class _Translations$stories$forest$puzzles$passenger$en extends Translations$stories$forest$puzzles$passenger$fr with PuzzleText {
  _Translations$stories$forest$puzzles$passenger$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'The ferrywoman never knew the second child’s name. Compare her memory with the heights recorded at the lookout.';
  @override
  List<String> get labels => [
    'What did the little one look like?',
    'What was he holding?',
    'Who was waiting for him on the quay?',
  ];
  @override
  List<String> get positions => [
    'The little boy was the ferrywoman’s son.',
    'The little boy was Adrian.',
    'The little boy was you.',
  ];
  @override
  List<String> get replies => [
    'A hand smaller than you. He didn’t talk, he listened to the water.',
    'A spool of red thread. He’d tied one end round your wrist so he wouldn’t lose you.',
    'No one. I helped him out of the boat. Even in his boots he was a hand shorter than you.',
  ];
}

// Path: stories.noir.rooms.alley
class _Translations$stories$noir$rooms$alley$en extends Translations$stories$noir$rooms$alley$fr with RoomText {
  _Translations$stories$noir$rooms$alley$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Elm Alley';
  @override
  String get description => 'The rain is slowly washing away the chalk outline where Rose fell. Two policemen wait under the streetlight, outside number 17, Rose’s building.';
}

// Path: stories.noir.rooms.office
class _Translations$stories$noir$rooms$office$en extends Translations$stories$noir$rooms$office$fr with RoomText {
  _Translations$stories$noir$rooms$office$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Detective’s office';
  @override
  String get description => 'Water from the hat drips onto the blotter. Through the window, you can hear the tram wheels squeal.';
}

// Path: stories.noir.rooms.kitchen
class _Translations$stories$noir$rooms$kitchen$en extends Translations$stories$noir$rooms$kitchen$fr with RoomText {
  _Translations$stories$noir$rooms$kitchen$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Rose’s kitchen';
  @override
  String get description => 'The table is laid for two. A slice of toast is burnt on one side only. A door leads to the bedroom.';
}

// Path: stories.noir.rooms.bedroom
class _Translations$stories$noir$rooms$bedroom$en extends Translations$stories$noir$rooms$bedroom$fr with RoomText {
  _Translations$stories$noir$rooms$bedroom$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Rose’s bedroom';
  @override
  String get description => 'Prints are drying on a line. At the back, a service door opens onto the building’s landing.';
}

// Path: stories.noir.rooms.landing
class _Translations$stories$noir$rooms$landing$en extends Translations$stories$noir$rooms$landing$fr with RoomText {
  _Translations$stories$noir$rooms$landing$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Landing at number 17';
  @override
  String get description => 'Across from Rose’s service door is her neighbour’s. Lightning bleaches the stairs, and the fuses blow.';
}

// Path: stories.noir.rooms.bathroom
class _Translations$stories$noir$rooms$bathroom$en extends Translations$stories$noir$rooms$bathroom$fr with RoomText {
  _Translations$stories$noir$rooms$bathroom$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The neighbour’s bathroom';
  @override
  String get description => 'The tap drips into the tub. Above it, a police uniform is drying on a hanger.';
}

// Path: stories.noir.rooms.depot
class _Translations$stories$noir$rooms$depot$en extends Translations$stories$noir$rooms$depot$fr with RoomText {
  _Translations$stories$noir$rooms$depot$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Depot · the day before';
  @override
  String get description =>
      'It is the day before the murder, and still light. The last tram waits on its chocks. At the back of the depot, Rose has set up her studio and darkroom. She is alive, writing times in a notebook.';
}

// Path: stories.noir.rooms.darkroom
class _Translations$stories$noir$rooms$darkroom$en extends Translations$stories$noir$rooms$darkroom$fr with RoomText {
  _Translations$stories$noir$rooms$darkroom$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Darkroom · the day before';
  @override
  String get description => 'The trays have raised marks so they can be used in the dark. A half-developed print floats in the last bath.';
}

// Path: stories.noir.rooms.junction
class _Translations$stories$noir$rooms$junction$en extends Translations$stories$noir$rooms$junction$fr with RoomText {
  _Translations$stories$noir$rooms$junction$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Junction · the day before';
  @override
  String get description => 'The last tram is waiting for the signal, parked across the way to Rose’s studio. Each lever rings a little bell.';
}

// Path: stories.noir.rooms.studio
class _Translations$stories$noir$rooms$studio$en extends Translations$stories$noir$rooms$studio$fr with RoomText {
  _Translations$stories$noir$rooms$studio$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Rose’s studio · the day before';
  @override
  String get description => 'You stand behind the big plate camera, where Rose would stand. In front of the lens, a painted backdrop and a child’s chair.';
}

// Path: stories.noir.discoveries.blanc
class _Translations$stories$noir$discoveries$blanc$en extends Translations$stories$noir$discoveries$blanc$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$blanc$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Talk to Blanc';
  @override
  String get text => 'While he talks to you, Blanc slips a small portrait into his pocket. He thinks you didn’t see.';
}

// Path: stories.noir.discoveries.lieutenant
class _Translations$stories$noir$discoveries$lieutenant$en extends Translations$stories$noir$discoveries$lieutenant$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$lieutenant$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Talk to the lieutenant';
  @override
  String get text =>
      'Before it died, the lieutenant’s radio picked up a message from the tram driver: “I came off the rails at the stop where the photographer gets off.” Dispatch needs to know which stop that is before sending a team.';
}

// Path: stories.noir.discoveries.ticket
class _Translations$stories$noir$discoveries$ticket$en extends Translations$stories$noir$discoveries$ticket$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$ticket$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The wet ticket';
  @override
  String get text => 'Three shapes punched out of the card. An elm, a bridge, a bell. On the back, in Rose’s neat hand, “I get off at the last stop before the depot.”';
}

// Path: stories.noir.discoveries.show
class _Translations$stories$noir$discoveries$show$en extends Translations$stories$noir$discoveries$show$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$show$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Present the evidence';
  @override
  String get text =>
      'In the last picture, the man facing Rose wears a badge with a broken point. The same as Blanc’s. Blanc goes pale. “I killed Rose to get rid of that print. And here you are making another one.” A drop of rain hangs in midair at the edge of his umbrella.\n\nAt the end of the alley, the police station lamp shines under the seventh porch.';
  @override
  String get hint => 'You need Blanc’s badge and the real order of the three negatives.';
}

// Path: stories.noir.discoveries.alibi
class _Translations$stories$noir$discoveries$alibi$en extends Translations$stories$noir$discoveries$alibi$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$alibi$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Challenge Blanc’s version';
  @override
  String get text => '“Rose was still on her feet when the whistle blew, Blanc.” He feels for the badge on his chest. “There are twenty just like it at the station.”';
  @override
  String get hint => 'Before you contradict Blanc, read the clocks on the negatives on the landing.';
}

// Path: stories.noir.discoveries.map
class _Translations$stories$noir$discoveries$map$en extends Translations$stories$noir$discoveries$map$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$map$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Check the map';
  @override
  String get target => 'The tram map';
  @override
  String get text => 'The line runs Elms, Bridge, Bells, then Depot. The theatre is at Bridge, the market hall at Bells.';
}

// Path: stories.noir.discoveries.phone
class _Translations$stories$noir$discoveries$phone$en extends Translations$stories$noir$discoveries$phone$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$phone$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Call dispatch';
  @override
  String get target => 'The telephone';
  @override
  String get text => '“Bells market hall, got it.” Through the window, you watch the lieutenant head off down the line. He’s left the door of number 17 open.';
  @override
  String get hint => 'Rose wrote her stop on the back of the ticket. The tram map hangs on the office wall.';
}

// Path: stories.noir.discoveries.torch
class _Translations$stories$noir$discoveries$torch$en extends Translations$stories$noir$discoveries$torch$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$torch$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The empty torch';
  @override
  String get text => 'In your drawer, a torch. It clicks, but the battery is dead.';
}

// Path: stories.noir.discoveries.clip
class _Translations$stories$noir$discoveries$clip$en extends Translations$stories$noir$discoveries$clip$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$clip$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The paper clip';
  @override
  String get text => 'A class photo sits in the frame above the filing cabinet, held by a red paper clip. The face of the child on the far right has been cut out. You keep the paper clip.';
}

// Path: stories.noir.discoveries.class
class _Translations$stories$noir$discoveries$class$en extends Translations$stories$noir$discoveries$class$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$class$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The frame above the filing cabinet';
  @override
  String get text =>
      'Without the clip, the photo slides out of the frame. Four children smile around a hole cut level with the collar. On the back, five names in pencil. The last one has been rubbed out until the paper tore.';
  @override
  String get hint => 'A paper clip holds the photo in the frame.';
}

// Path: stories.noir.discoveries.umbrella
class _Translations$stories$noir$discoveries$umbrella$en extends Translations$stories$noir$discoveries$umbrella$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$umbrella$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The umbrella stand';
  @override
  String get text => 'Among your black umbrellas, a child’s yellow one, perfectly dry. A label sewn onto the handle reads A. You don’t remember putting it there.';
}

// Path: stories.noir.discoveries.cell
class _Translations$stories$noir$discoveries$cell$en extends Translations$stories$noir$discoveries$cell$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$cell$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The timer battery';
  @override
  String get text => 'The kitchen timer stopped at 6:12. You take out its battery.';
}

// Path: stories.noir.discoveries.key
class _Translations$stories$noir$discoveries$key$en extends Translations$stories$noir$discoveries$key$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$key$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Open the drawer';
  @override
  String get target => 'The drawer';
  @override
  String get text => 'In the drawer, a small brass key, slipped into an envelope. Rose has written on it: “For whoever starts again”.';
}

// Path: stories.noir.discoveries.letter
class _Translations$stories$noir$discoveries$letter$en extends Translations$stories$noir$discoveries$letter$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$letter$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The back of the calendar';
  @override
  String get target => 'The calendar';
  @override
  String get text => 'On the back of the calendar, a note from Rose: “Close the shutters before reading. Daylight eats my ink.”';
}

// Path: stories.noir.discoveries.crockery
class _Translations$stories$noir$discoveries$crockery$en extends Translations$stories$noir$discoveries$crockery$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$crockery$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The sideboard';
  @override
  String get text =>
      'Behind the glass of the dresser, a child’s crockery: a bowl, a short spoon, an egg cup shaped like a tram. None of it has been used in years. Someone has scratched a name into the bowl with the tip of a knife.';
}

// Path: stories.noir.discoveries.door
class _Translations$stories$noir$discoveries$door$en extends Translations$stories$noir$discoveries$door$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$door$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The inner door';
  @override
  String get text => 'The key turns. A smell of developer seeps under the door.';
  @override
  String get hint => 'Rose never locked her bedroom without leaving the key somewhere in the kitchen.';
}

// Path: stories.noir.discoveries.uv
class _Translations$stories$noir$discoveries$uv$en extends Translations$stories$noir$discoveries$uv$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$uv$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The violet lamp';
  @override
  String get text => 'A small ultraviolet lamp, the kind used to check prints. It still lights up.';
}

// Path: stories.noir.discoveries.shutters
class _Translations$stories$noir$discoveries$shutters$en extends Translations$stories$noir$discoveries$shutters$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$shutters$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Close the shutters';
  @override
  String get target => 'The shutters';
  @override
  String get text => 'You close the shutters. In the half-light, four pale dots appear on a sheet of paper on the floor.';
}

// Path: stories.noir.discoveries.foot
class _Translations$stories$noir$discoveries$foot$en extends Translations$stories$noir$discoveries$foot$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$foot$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Light up the paper';
  @override
  String get target => 'The sheet of paper on the floor';
  @override
  String get text => 'Under the lamp, a shoeprint glows on the sheet, then another on the floorboards. They lead to the service door, and across the landing.';
  @override
  String get hint => 'Daylight erases Rose’s ink. Read the note on the calendar again.';
}

// Path: stories.noir.discoveries.keepsake
class _Translations$stories$noir$discoveries$keepsake$en extends Translations$stories$noir$discoveries$keepsake$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$keepsake$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The little portrait';
  @override
  String get text => 'Under the violet light, the little portrait of children on the wall shows one more, drawn in invisible ink. Under the five faces, a single word: “Together”.';
  @override
  String get hint => 'On the small portrait, one patch of paper is a slightly different white. To the naked eye, there is nothing there.';
}

// Path: stories.noir.discoveries.breaker
class _Translations$stories$noir$discoveries$breaker$en extends Translations$stories$noir$discoveries$breaker$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$breaker$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The fuse box';
  @override
  String get text => 'The torch beam reaches the fuse box. You flip the switch and the light comes back on the landing.';
  @override
  String get hint => 'Your lantern lights the foot of the wall. Higher up, the labels on the panel are still in shadow.';
}

// Path: stories.noir.discoveries.negatives
class _Translations$stories$noir$discoveries$negatives$en extends Translations$stories$noir$discoveries$negatives$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$negatives$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The negative strip';
  @override
  String get text =>
      'You can read the alley clock in all three negatives. At 6:11, as the whistle blows, Rose is still standing. At 6:12 she drops her umbrella. At 6:13 the flash catches a man facing her. His badge gleams.';
  @override
  String get hint => 'It’s too dark to make out the clocks.';
}

// Path: stories.noir.discoveries.latch
class _Translations$stories$noir$discoveries$latch$en extends Translations$stories$noir$discoveries$latch$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$latch$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The door ring';
  @override
  String get text => 'The handle of the door opposite has been torn off. You hook the paper clip through the ring of the latch, and the door slides open.';
  @override
  String get hint => 'There’s a little ring where the handle used to be. You can’t get a finger through it.';
}

// Path: stories.noir.discoveries.threshold
class _Translations$stories$noir$discoveries$threshold$en extends Translations$stories$noir$discoveries$threshold$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$threshold$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The depot photograph';
  @override
  String get target => 'The photograph at the top of the stairs';
  @override
  String get text =>
      'In the photograph, the tram stops. The driver turns to look at you. You reach out and your fingers go through the paper. On the other side, it’s the day before the murder. Rose is still alive.';
  @override
  String get hint => 'Look at the three negatives first.';
}

// Path: stories.noir.discoveries.frames
class _Translations$stories$noir$discoveries$frames$en extends Translations$stories$noir$discoveries$frames$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$frames$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The frames on the landing';
  @override
  String get text => 'Under the glass, faces cut out of group photos, each with a date. The smallest one has none. Its sailor collar matches the hole in your class photo exactly.';
  @override
  String get hint => 'It’s too dark to see what’s under the glass.';
}

// Path: stories.noir.discoveries.badge
class _Translations$stories$noir$discoveries$badge$en extends Translations$stories$noir$discoveries$badge$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$badge$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The breast pocket';
  @override
  String get text => 'Officer Blanc’s badge is in the breast pocket of the jacket. One point has snapped off.';
}

// Path: stories.noir.discoveries.mirror
class _Translations$stories$noir$discoveries$mirror$en extends Translations$stories$noir$discoveries$mirror$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$mirror$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The cracked mirror';
  @override
  String get text => 'Tucked into the mirror frame, a tram timetable. Blanc has circled 6:11 and written next to it: “before the whistle”.';
}

// Path: stories.noir.discoveries.rose
class _Translations$stories$noir$discoveries$rose$en extends Translations$stories$noir$discoveries$rose$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$rose$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Question Rose';
  @override
  String get text => 'The conductor counted just one child. Rose kept the second ticket to prove there were two. She meant to report Blanc to the lieutenant the next day.';
}

// Path: stories.noir.discoveries.clock
class _Translations$stories$noir$discoveries$clock$en extends Translations$stories$noir$discoveries$clock$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$clock$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The depot timetable';
  @override
  String get text => 'The poster for the last departure says 6:10. Rose has noted in the margin: “After the last stop, the tram must go back to the depot. Otherwise it blocks the way to the studio.”';
}

// Path: stories.noir.discoveries.spool
class _Translations$stories$noir$discoveries$spool$en extends Translations$stories$noir$discoveries$spool$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$spool$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Under the step';
  @override
  String get text =>
      'A spool of red thread has rolled under the step of the last car. The thread has been cut clean through with a knife. On the label, a schoolchild’s handwriting: “Give back to A.”';
}

// Path: stories.noir.discoveries.jar
class _Translations$stories$noir$discoveries$jar$en extends Translations$stories$noir$discoveries$jar$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$jar$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The enamel measures';
  @override
  String get text => 'Two enamel measures, A and B, stand by the trays. On the bath’s label, Rose has written the dose: four units in A.';
}

// Path: stories.noir.discoveries.bath
class _Translations$stories$noir$discoveries$bath$en extends Translations$stories$noir$discoveries$bath$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$bath$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Prepare the bath';
  @override
  String get target => 'The developing trays';
  @override
  String get text => 'The bath is right. On the print, a second row of windows appears. You take the contact plate used for the print.';
  @override
  String get hint => 'The enamel measures and the dose are by the trays.';
}

// Path: stories.noir.discoveries.caption
class _Translations$stories$noir$discoveries$caption$en extends Translations$stories$noir$discoveries$caption$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$caption$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Print caption';
  @override
  String get text => 'A spoilt print is pinned to the wall: the last tram, and a small hand at the rear window. Underneath, Rose has written “Redo with the plate”.';
}

// Path: stories.noir.discoveries.signals
class _Translations$stories$noir$discoveries$signals$en extends Translations$stories$noir$discoveries$signals$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$signals$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The bell code';
  @override
  String get text => 'Each stop has its own ring: one short ring for Elms, two quick ones for Bridge, one long ring for Bells. On the day’s last tape: one long, one short, then two quick.';
}

// Path: stories.noir.discoveries.dispatch
class _Translations$stories$noir$discoveries$dispatch$en extends Translations$stories$noir$discoveries$dispatch$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$dispatch$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Correct the running sheet';
  @override
  String get target => 'The points levers';
  @override
  String get text => 'The last tram follows your points, serves its three stops and returns to the depot. The way to the studio is clear.';
  @override
  String get hint => 'The bell tape gives the order of the stops, and the poster in the depot says where the tram must end up.';
}

// Path: stories.noir.discoveries.camera
class _Translations$stories$noir$discoveries$camera$en extends Translations$stories$noir$discoveries$camera$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$camera$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The view camera';
  @override
  String get text => 'You slide the class photo into the holder. On the ground glass, Rose had marked a place on the right. The little face fits it exactly.';
  @override
  String get hint => 'Rose marked a spot on the ground glass, around a little sailor collar at the right of the group. The face above it is missing.';
}

// Path: stories.noir.discoveries.restore
class _Translations$stories$noir$discoveries$restore$en extends Translations$stories$noir$discoveries$restore$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$restore$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Reassemble the print';
  @override
  String get target => 'The plate on the easel';
  @override
  String get text =>
      'The picture comes back together. The little boy steps off the tram and Rose takes him in her arms. From now on the boy stays on the negative: Blanc can no longer say there was nobody there.';
  @override
  String get hint => 'You need the plate from the darkroom, and the boy framed in the view camera.';
}

// Path: stories.noir.discoveries.chair
class _Translations$stories$noir$discoveries$chair$en extends Translations$stories$noir$discoveries$chair$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$chair$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The tiny chair';
  @override
  String get text => 'On the back of the child’s chair: “For Adrian, when he’s willing to sit still”. The cushion still holds his shape.';
}

// Path: stories.noir.discoveries.prompter
class _Translations$stories$noir$discoveries$prompter$en extends Translations$stories$noir$discoveries$prompter$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$prompter$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Talk to the prompter';
  @override
  String get text =>
      'Under the junction awning, a small man in a bowler hat follows a notebook with his finger. The rain doesn’t touch him. On the page, in tiny handwriting: “Elm Alley. Characters: four. Present: five.” He looks at you, crosses out the five and writes six.';
}

// Path: stories.noir.witnesses.blanc
class _Translations$stories$noir$witnesses$blanc$en extends Translations$stories$noir$witnesses$blanc$fr with WitnessText {
  _Translations$stories$noir$witnesses$blanc$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Blanc';
  @override
  String get aside => 'The paper soaks up all this rain. Got something to write with?';
  @override
  String get greeting => 'Rose took pictures of everything, even what was none of her business. This portrait? You must be mistaken, Freddy.';
}

// Path: stories.noir.witnesses.lieutenant
class _Translations$stories$noir$witnesses$lieutenant$en extends Translations$stories$noir$witnesses$lieutenant$fr with WitnessText {
  _Translations$stories$noir$witnesses$lieutenant$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The lieutenant';
  @override
  String get aside => 'Dispatch still owes me a radio that works in the rain.';
  @override
  String get greeting => 'My radio’s soaked. The tram came off the rails at Rose’s stop. Remember where she got off? Call dispatch from your office. I’ll open number 17.';
}

// Path: stories.noir.witnesses.rose
class _Translations$stories$noir$witnesses$rose$en extends Translations$stories$noir$witnesses$rose$fr with WitnessText {
  _Translations$stories$noir$witnesses$rose$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Rose';
  @override
  String get aside => 'Hold the tickets by the edges. The number’s ink is still wet.';
  @override
  String get greeting => 'Blanc asked me to cut the little boy out of the picture. I said no. Tomorrow I’ll take the print and the second ticket to the lieutenant. He’ll see there were two of them.';
}

// Path: stories.noir.witnesses.prompter
class _Translations$stories$noir$witnesses$prompter$en extends Translations$stories$noir$witnesses$prompter$fr with WitnessText {
  _Translations$stories$noir$witnesses$prompter$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The prompter';
  @override
  String get aside => 'The tram leaves when Freddy remembers what comes next. Don’t rush him, he hates that.';
  @override
  String get greeting => 'Shh. I’m the prompter. Freddy always forgets his line at this junction, so I wait here with the script. You, on the other hand… you’re not in the script.';
}

// Path: stories.noir.puzzles.show
class _Translations$stories$noir$puzzles$show$en extends Translations$stories$noir$puzzles$show$fr with PuzzleText {
  _Translations$stories$noir$puzzles$show$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Put the three moments in the order they happened. The clocks on the negatives are the proof.';
  @override
  List<String> get labels => [
    'The flash',
    'The umbrella falling',
    'The whistle',
  ];
}

// Path: stories.noir.puzzles.alibi
class _Translations$stories$noir$puzzles$alibi$en extends Translations$stories$noir$puzzles$alibi$fr with PuzzleText {
  _Translations$stories$noir$puzzles$alibi$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Compare Blanc’s account with the three negatives. What does the last picture prove?';
  @override
  List<String> get labels => [
    'When did you arrive?',
    'Who took these photos?',
    'Why keep this portrait?',
  ];
  @override
  List<String> get positions => [
    'You got there too late, Blanc.',
    'Rose was alone when the flash went off.',
    'Someone was facing Rose. Look at that badge.',
  ];
  @override
  List<String> get replies => [
    'At the whistle, like everyone else. Rose was already down when I came round the corner.',
    'Rose, of course. She’d press the shutter at the drop of a hat. She must have photographed her own fall.',
    'Evidence. Rose was going to file a complaint. She claimed I was making children disappear from her pictures.',
  ];
}

// Path: stories.noir.puzzles.phone
class _Translations$stories$noir$puzzles$phone$en extends Translations$stories$noir$puzzles$phone$fr with PuzzleText {
  _Translations$stories$noir$puzzles$phone$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Dispatch here. We’ll send a crew. Which building is next to the stop where the tram came off the rails?';
  @override
  List<String> get labels => [
    'Theatre',
    'Market hall',
    'Depot',
    'Town hall',
  ];
  @override
  List<String> get replies => [
    'At Bridge? The tram is already past the theatre. Got another building, Freddy?',
    'Bells? I’ll put you through to the line chief.',
    'The depot’s still waiting for the tram. Read me what’s on the back of the ticket again.',
    'The town hall is on the other line. Which way did Rose’s tram go?',
  ];
}

// Path: stories.noir.puzzles.rose
class _Translations$stories$noir$puzzles$rose$en extends Translations$stories$noir$puzzles$rose$fr with PuzzleText {
  _Translations$stories$noir$puzzles$rose$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Rose remembers the last trip. Listen to her, then say what the conductor failed to record.';
  @override
  List<String> get labels => [
    'Who was in the car?',
    'Why two tickets?',
    'Who held the punch?',
  ];
  @override
  List<String> get positions => [
    'The driver’s name',
    'The morning’s takings',
    'The second passenger’s fare',
  ];
  @override
  List<String> get replies => [
    'Two boys. The smaller one was holding my finger. The conductor didn’t even look at him.',
    'The conductor punched only one ticket. I asked for a second stub with the same number, to prove the little one was there.',
    'The conductor. Blanc stayed on the platform, counting heads with him. He counted one too few.',
  ];
}

// Path: stories.noir.puzzles.bath
class _Translations$stories$noir$puzzles$bath$en extends Translations$stories$noir$puzzles$bath$fr with PuzzleText {
  _Translations$stories$noir$puzzles$bath$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt =>
      'Put exactly four units in measure A. A holds five, B holds three. You can fill a measure to the brim, empty it, or pour one into the other until the first is empty or the second is full.';
  @override
  List<String> get labels => [
    'Fill A',
    'Fill B',
    'Empty A',
    'Empty B',
    'A into B',
    'B into A',
  ];
}

// Path: stories.noir.puzzles.dispatch
class _Translations$stories$noir$puzzles$dispatch$en extends Translations$stories$noir$puzzles$dispatch$fr with PuzzleText {
  _Translations$stories$noir$puzzles$dispatch$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Switch the points: the last tram must serve the three stops in the order of the tape, then go back to the depot.';
  @override
  List<String> get labels => [
    'Points 1',
    'Points 2',
    'Points 3',
    'Points 4',
  ];
  @override
  List<String> get positions => [
    'Elms',
    'Bridge',
    'Bells',
  ];
}

// Path: stories.noir.puzzles.restore
class _Translations$stories$noir$puzzles$restore$en extends Translations$stories$noir$puzzles$restore$fr with PuzzleText {
  _Translations$stories$noir$puzzles$restore$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Slide the pieces next to the empty square to rebuild the depot. Squares 1 to 8 run left to right, top to bottom. The ninth stays empty.';
  @override
  List<String> get labels => [
    '1',
    '2',
    '3',
    '4',
    '5',
    '6',
    '7',
    '8',
    '9',
  ];
}

// Path: stories.radio.rooms.pier
class _Translations$stories$radio$rooms$pier$en extends Translations$stories$radio$rooms$pier$fr with RoomText {
  _Translations$stories$radio$rooms$pier$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Station pier';
  @override
  String get description => 'A cable plunges into the lake. In the water’s reflection, the station has one more window than it really does.';
}

// Path: stories.radio.rooms.booth
class _Translations$stories$radio$rooms$booth$en extends Translations$stories$radio$rooms$booth$fr with RoomText {
  _Translations$stories$radio$rooms$booth$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Listening booth';
  @override
  String get description => 'The VU meter moves before you speak. On the wall, the channel call board.';
}

// Path: stories.radio.rooms.archives
class _Translations$stories$radio$rooms$archives$en extends Translations$stories$radio$rooms$archives$fr with RoomText {
  _Translations$stories$radio$rooms$archives$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Sound archives';
  @override
  String get description => 'The cardboard boxes are warping in the damp. The labels on the bottom shelves were written at a child’s height.';
}

// Path: stories.radio.rooms.transmitters
class _Translations$stories$radio$rooms$transmitters$en extends Translations$stories$radio$rooms$transmitters$fr with RoomText {
  _Translations$stories$radio$rooms$transmitters$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Transmitter room';
  @override
  String get description => 'The old valves glow like insects. Three knobs are linked by a gear train.';
}

// Path: stories.radio.rooms.studio
class _Translations$stories$radio$rooms$studio$en extends Translations$stories$radio$rooms$studio$fr with RoomText {
  _Translations$stories$radio$rooms$studio$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Glass studio';
  @override
  String get description => 'Two microphones hang in front of the glass. The first takes your voice, the second gives it back a little younger.';
}

// Path: stories.radio.rooms.mast
class _Translations$stories$radio$rooms$mast$en extends Translations$stories$radio$rooms$mast$fr with RoomText {
  _Translations$stories$radio$rooms$mast$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Lake mast';
  @override
  String get description => 'The mast rises through the fog. A fifth guy wire hums on its own under the stars.';
}

// Path: stories.radio.rooms.cuttingRoom
class _Translations$stories$radio$rooms$cuttingRoom$en extends Translations$stories$radio$rooms$cuttingRoom$fr with RoomText {
  _Translations$stories$radio$rooms$cuttingRoom$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Cutting room · the first broadcast';
  @override
  String get description => 'It’s the night of the very first broadcast. A wax disc turns under the raised stylus. An engineer in a lab coat keeps her headphones round her neck.';
}

// Path: stories.radio.rooms.switchboard
class _Translations$stories$radio$rooms$switchboard$en extends Translations$stories$radio$rooms$switchboard$fr with RoomText {
  _Translations$stories$radio$rooms$switchboard$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Lake switchboard · the first broadcast';
  @override
  String get description => 'The cords have plugs in three sizes. From every socket hangs a monitoring earpiece.';
}

// Path: stories.radio.rooms.hydrophone
class _Translations$stories$radio$rooms$hydrophone$en extends Translations$stories$radio$rooms$hydrophone$fr with RoomText {
  _Translations$stories$radio$rooms$hydrophone$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Hydrophone booth · the first broadcast';
  @override
  String get description => 'Behind the porthole, the black water of the lake. A stylus traces on paper everything the underwater microphone hears.';
}

// Path: stories.radio.rooms.messages
class _Translations$stories$radio$rooms$messages$en extends Translations$stories$radio$rooms$messages$fr with RoomText {
  _Translations$stories$radio$rooms$messages$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Message office · the first broadcast';
  @override
  String get description => 'Five mail slots bear names. Adrian’s has no bottom. Under the pigeonholes, a receiver and its frequency selector.';
}

// Path: stories.radio.discoveries.plate
class _Translations$stories$radio$discoveries$plate$en extends Translations$stories$radio$discoveries$plate$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$plate$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The channel plate';
  @override
  String get text => 'The channel plate: weather on 2, the harbour on 4, the studio on 6. At closing time, you call the weather, then the harbour, then the studio.';
}

// Path: stories.radio.discoveries.spool
class _Translations$stories$radio$discoveries$spool$en extends Translations$stories$radio$discoveries$spool$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$spool$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The empty reel';
  @override
  String get text => 'At the bottom of a watertight crate, an empty metal reel. Its hub is still warm.';
}

// Path: stories.radio.discoveries.buoy
class _Translations$stories$radio$discoveries$buoy$en extends Translations$stories$radio$discoveries$buoy$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$buoy$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The white buoy';
  @override
  String get text => 'The buoy has five notches. Underneath, someone has written: “One of the names never went out on air.”';
}

// Path: stories.radio.discoveries.window
class _Translations$stories$radio$discoveries$window$en extends Translations$stories$radio$discoveries$window$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$window$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The extra window';
  @override
  String get target => 'The station windows';
  @override
  String get text => 'In the lake’s reflection, the extra window is lit. A boy inside is talking non-stop into a microphone. When you look up at the building, the wall is blank.';
}

// Path: stories.radio.discoveries.tape
class _Translations$stories$radio$discoveries$tape$en extends Translations$stories$radio$discoveries$tape$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$tape$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The magnetic leader';
  @override
  String get text => 'A magnetic tape unspooled across the floor. Its leader bears a grease-pencil mark.';
}

// Path: stories.radio.discoveries.headset
class _Translations$stories$radio$discoveries$headset$en extends Translations$stories$radio$discoveries$headset$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$headset$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The duty headset';
  @override
  String get text => 'The duty headset. Its ear pads have been mended with red thread, in a child’s big stitches. Its cord has been cut clean: there’s no plug left.';
}

// Path: stories.radio.discoveries.switch
class _Translations$stories$radio$discoveries$switch$en extends Translations$stories$radio$discoveries$switch$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$switch$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The call board';
  @override
  String get text => 'All three stations answer, but the last voice comes from the archives, not the studio. Between two dead sockets, you unplug the short cord that had no business being there.';
  @override
  String get hint => 'The plate on the pier gives the channels and the calling order.';
}

// Path: stories.radio.discoveries.deck
class _Translations$stories$radio$discoveries$deck$en extends Translations$stories$radio$discoveries$deck$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$deck$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Listen to the tape';
  @override
  String get target => 'The tape recorder';
  @override
  String get text => 'A little girl reads out an inventory: “The lake before the wind. The wind before the rain.” Behind her voice, someone slowly plays the three notes of a call sign.';
  @override
  String get hint => 'The two spindles turn freely. A narrow groove has worn into the metal in front of the playback head.';
}

// Path: stories.radio.discoveries.catalog
class _Translations$stories$radio$discoveries$catalog$en extends Translations$stories$radio$discoveries$catalog$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$catalog$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The loan cards';
  @override
  String get text => 'The loan cards: Lake in drawer 3, Rain in 1, Wind in 7.';
}

// Path: stories.radio.discoveries.cabinet
class _Translations$stories$radio$discoveries$cabinet$en extends Translations$stories$radio$discoveries$cabinet$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$cabinet$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The broadcast cabinet';
  @override
  String get text => 'You open the lockers in the order heard on the tape. The middle locker releases the old watch manual.';
  @override
  String get hint => 'The tape gives the order, the loan cards the drawer numbers.';
}

// Path: stories.radio.discoveries.voices
class _Translations$stories$radio$discoveries$voices$en extends Translations$stories$radio$discoveries$voices$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$voices$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The other side of the tape';
  @override
  String get text => 'On the other side of the tape, four children say their names, then a silence. The girl adds: “Adrian, you can speak too.”';
  @override
  String get hint => 'On the back of the box, a child has written “side B”.';
}

// Path: stories.radio.discoveries.threshold
class _Translations$stories$radio$discoveries$threshold$en extends Translations$stories$radio$discoveries$threshold$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$threshold$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The undated card';
  @override
  String get text => 'A voice counts: “One, two, three, four…” It is the night of the very first broadcast.';
  @override
  String get hint => 'Open the broadcast cabinet first.';
}

// Path: stories.radio.discoveries.manual
class _Translations$stories$radio$discoveries$manual$en extends Translations$stories$radio$discoveries$manual$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$manual$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The night-watch manual';
  @override
  String get text => 'The watch manual gives the night setting: 2 · 0 · 3. On the page “Return from the archives”, a drawing links the desk’s two sockets. A brass adapter is holding the page open.';
}

// Path: stories.radio.discoveries.tune
class _Translations$stories$radio$discoveries$tune$en extends Translations$stories$radio$discoveries$tune$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$tune$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Tune the watch';
  @override
  String get target => 'The tuning knobs';
  @override
  String get text => 'The hum of the valves merges into a single note. Behind the glass, the studio lights up.';
  @override
  String get hint => 'The watch manual gives the setting.';
}

// Path: stories.radio.discoveries.weather
class _Translations$stories$radio$discoveries$weather$en extends Translations$stories$radio$discoveries$weather$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$weather$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The pending bulletin';
  @override
  String get text => 'The night bulletin: “Lake minus one, wind plus two, rain minus three.” In the margin, the engineer has noted: “For the night channel, ignore the signs.”';
}

// Path: stories.radio.discoveries.mic
class _Translations$stories$radio$discoveries$mic$en extends Translations$stories$radio$discoveries$mic$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$mic$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The return microphone';
  @override
  String get text => 'The on-air light turns red. In the headphones, the girl from the inventory goes on reading. At the top of the stairs, the hatch to the mast unlocks.';
  @override
  String get hint => 'Under the tape deck, two sockets: “Return from the archives” and “On air”. One is wider than the other, and the tape has to be playing.';
}

// Path: stories.radio.discoveries.chair
class _Translations$stories$radio$discoveries$chair$en extends Translations$stories$radio$discoveries$chair$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$chair$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The chair at the second mic';
  @override
  String get text =>
      'In front of the microphone that makes voices younger, a child’s chair. On the back, four names scratched with a compass point. The fifth place is still smooth, but the seat is worn, as if someone had waited there for years.';
}

// Path: stories.radio.discoveries.final
class _Translations$stories$radio$discoveries$final$en extends Translations$stories$radio$discoveries$final$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$final$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Set the night channel';
  @override
  String get target => 'The control box on the mast';
  @override
  String get text => 'On the night channel you hear your chair creak. The boy has just sat down in it. You start the weather report. His lips move in time with yours.';
  @override
  String get hint => 'The studio bulletin hides the three night values.';
}

// Path: stories.radio.discoveries.engineer
class _Translations$stories$radio$discoveries$engineer$en extends Translations$stories$radio$discoveries$engineer$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$engineer$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Listen to the engineer';
  @override
  String get text => 'The copy blends Freddy, Billy, Jason and Michael into one voice. On the original wax recording there are four knocks where Adrian’s name should have been.';
}

// Path: stories.radio.discoveries.curfew
class _Translations$stories$radio$discoveries$curfew$en extends Translations$stories$radio$discoveries$curfew$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$curfew$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Closing time';
  @override
  String get text =>
      '“The transmitter used to cut out automatically at midnight. Just as his turn came.” The engineer unlocks the switchboard. “Ever since then Adrian’s been holding the clock at one minute to twelve.”';
  @override
  String get hint => 'The engineer has the switchboard key. The channel plate on the pier lists the last calls in order.';
}

// Path: stories.radio.discoveries.wax
class _Translations$stories$radio$discoveries$wax$en extends Translations$stories$radio$discoveries$wax$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$wax$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The wax disc';
  @override
  String get text => 'On the back of the wax disc: “Listen to the intervals, from the centre to the edge.”';
}

// Path: stories.radio.discoveries.calls
class _Translations$stories$radio$discoveries$calls$en extends Translations$stories$radio$discoveries$calls$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$calls$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The line logbook';
  @override
  String get text =>
      'The line book: the booth under the lake takes the small plug, the switchboard the medium one, the archives the large one. The last conversation went through the switchboard, then the archives, then the lake.';
}

// Path: stories.radio.discoveries.jack
class _Translations$stories$radio$discoveries$jack$en extends Translations$stories$radio$discoveries$jack$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$jack$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The torn-out cord';
  @override
  String get text => 'A torn-out cord hangs from the desk. Its medium plug carries a label, “Mail monitor”. You unscrew it.';
}

// Path: stories.radio.discoveries.patch
class _Translations$stories$radio$discoveries$patch$en extends Translations$stories$radio$discoveries$patch$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$patch$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Make the connection';
  @override
  String get target => 'The patch panel';
  @override
  String get text => 'The earpieces give three clicks. In the hydrophone booth, a bulb lights up under the water.';
  @override
  String get hint => 'The line book gives each line’s plug and the conversation’s route.';
}

// Path: stories.radio.discoveries.pulse
class _Translations$stories$radio$discoveries$pulse$en extends Translations$stories$radio$discoveries$pulse$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$pulse$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The pulse trace';
  @override
  String get text => 'On the paper, the stylus has marked four pulses, at seconds 1, 4, 6 and 10.';
}

// Path: stories.radio.discoveries.pulsecode
class _Translations$stories$radio$discoveries$pulsecode$en extends Translations$stories$radio$discoveries$pulsecode$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$pulsecode$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Set the intervals';
  @override
  String get target => 'The dials';
  @override
  String get text => 'At the bottom of the lake, a night light answers. In the next room, the mail drawers spring open.';
  @override
  String get hint => 'The wax disc says what to measure, the hydrophone paper gives the pulses.';
}

// Path: stories.radio.discoveries.envelope
class _Translations$stories$radio$discoveries$envelope$en extends Translations$stories$radio$discoveries$envelope$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$envelope$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The unfinished letter';
  @override
  String get text =>
      'An unfinished letter: “If I can’t tell stories, I’ll be the one who listens. If nobody listens to me, where do I go?” It’s addressed to the other four. In pencil, their watch call sign: one short, one long, one short.';
}

// Path: stories.radio.discoveries.letters
class _Translations$stories$radio$discoveries$letters$en extends Translations$stories$radio$discoveries$letters$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$letters$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The bottomless slot';
  @override
  String get target => 'The mail slots';
  @override
  String get text => 'Under Adrian’s slot, on the floor, unopened letters pile up. All are in his handwriting, addressed to himself: “Tell me about your day.”';
}

// Path: stories.radio.discoveries.restore
class _Translations$stories$radio$discoveries$restore$en extends Translations$stories$radio$discoveries$restore$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$restore$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Listen to the coastal stations';
  @override
  String get target => 'The wall receiver';
  @override
  String get text =>
      'Four knocks recorded on wax. On the last one, the little chime of Adrian’s ring. At last a man answers from the lighthouse. “Adrian? Are you still there?”\n\nA little boy leans over your microphone. “He heard me.”';
  @override
  String get hint => 'Read the letter left in the slot, then plug a working headset into the receiver.';
}

// Path: stories.radio.discoveries.prompter
class _Translations$stories$radio$discoveries$prompter$en extends Translations$stories$radio$discoveries$prompter$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$prompter$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Talk to the prompter';
  @override
  String get text =>
      'Between two shelves, a small man in a bowler hat is filing reels into hand-labelled boxes: Freddy, Billy, Jason, Michael, Adrian. A sixth box waits on the table, unlabelled. He looks at you, then at the box, and picks up a pencil.';
}

// Path: stories.radio.witnesses.engineer
class _Translations$stories$radio$witnesses$engineer$en extends Translations$stories$radio$witnesses$engineer$fr with WitnessText {
  _Translations$stories$radio$witnesses$engineer$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The engineer';
  @override
  String get aside => 'Put your palm on the table. You’ll feel the groove before you hear it.';
  @override
  String get greeting => 'You’re hearing all four boys at once. Here’s the first take, on wax. Listen to what Adrian did to make himself heard.';
}

// Path: stories.radio.witnesses.prompter
class _Translations$stories$radio$witnesses$prompter$en extends Translations$stories$radio$witnesses$prompter$fr with WitnessText {
  _Translations$stories$radio$witnesses$prompter$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The prompter';
  @override
  String get aside => 'Adrian tells it well, don’t you think? He’s never once asked me for a line.';
  @override
  String get greeting => 'I’m filing the voices. Freddy, Billy, Jason, Michael, Adrian: one box each. I’ve been looking for a box for you all evening, but you say so little.';
}

// Path: stories.radio.puzzles.switch
class _Translations$stories$radio$puzzles$switch$en extends Translations$stories$radio$puzzles$switch$fr with PuzzleText {
  _Translations$stories$radio$puzzles$switch$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Make the closing calls: call each station on its channel, in the order on the plate.';
  @override
  List<String> get labels => [
    '2',
    '4',
    '6',
    '8',
  ];
}

// Path: stories.radio.puzzles.tune
class _Translations$stories$radio$puzzles$tune$en extends Translations$stories$radio$puzzles$tune$fr with PuzzleText {
  _Translations$stories$radio$puzzles$tune$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Set the knobs to the manual’s value. Each knob moves one notch and carries the one to its right; the last turns on its own. After 3 comes 0.';
  @override
  List<String> get labels => [
    'Carrier',
    'Return',
    'Phase',
  ];
  @override
  List<String> get positions => [
    '0',
    '1',
    '2',
    '3',
  ];
}

// Path: stories.radio.puzzles.final
class _Translations$stories$radio$puzzles$final$en extends Translations$stories$radio$puzzles$final$fr with PuzzleText {
  _Translations$stories$radio$puzzles$final$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Set the three knobs from the night bulletin. They’re linked as on the transmitter: each knob carries the one to its right, after 3 comes 0.';
  @override
  List<String> get labels => [
    'Lake',
    'Wind',
    'Rain',
  ];
  @override
  List<String> get positions => [
    '0',
    '1',
    '2',
    '3',
  ];
}

// Path: stories.radio.puzzles.engineer
class _Translations$stories$radio$puzzles$engineer$en extends Translations$stories$radio$puzzles$engineer$fr with PuzzleText {
  _Translations$stories$radio$puzzles$engineer$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'The voice on the copy reminds you of several people at once. Ask the engineer where it came from.';
  @override
  List<String> get labels => [
    'Who was at the mic?',
    'How many takes?',
    'Why was Adrian waiting?',
  ];
  @override
  List<String> get positions => [
    'It’s a speaking clock',
    'It’s the mix of the first voices',
    'It’s the engineer singing',
  ];
  @override
  List<String> get replies => [
    'The four boys took turns reading the bulletins. On the copy they all draw breath at the very same instant.',
    'I kept using the same tape. Each time it went round you could still hear a little of the take before.',
    'He’d been promised he could say his name on air. He’d practised all day. I heard him whisper it on the stairs, on his way out.',
  ];
}

// Path: stories.radio.puzzles.curfew
class _Translations$stories$radio$puzzles$curfew$en extends Translations$stories$radio$puzzles$curfew$fr with PuzzleText {
  _Translations$stories$radio$puzzles$curfew$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'The engineer was at the desk on the night of the first broadcast. Compare her account with the calling order on the plate. Why didn’t Adrian speak?';
  @override
  List<String> get labels => [
    'Who was holding the transmit button?',
    'What’s left on the tape?',
    'When does the station go off air?',
  ];
  @override
  List<String> get positions => [
    'Someone skipped Adrian’s turn on purpose.',
    'The station went off air at midnight, just before his turn.',
    'Adrian refused to speak.',
  ];
  @override
  List<String> get replies => [
    'The girl reading the inventory. She handed him the mic right after the last studio call. The light had just gone out.',
    'Four names. Then you can hear the clock start to strike midnight, right by the mic. The disc kept turning.',
    'At midnight on the dot. The last call of the evening was always the studio.',
  ];
}

// Path: stories.radio.puzzles.patch
class _Translations$stories$radio$puzzles$patch$en extends Translations$stories$radio$puzzles$patch$fr with PuzzleText {
  _Translations$stories$radio$puzzles$patch$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Flip the relays: the conversation must pass through the three lines in the order it travelled before reaching the earpieces.';
  @override
  List<String> get labels => [
    'Relay 1',
    'Relay 2',
    'Relay 3',
    'Relay 4',
  ];
  @override
  List<String> get positions => [
    'Small plug',
    'Medium plug',
    'Big plug',
  ];
}

// Path: stories.radio.puzzles.pulsecode
class _Translations$stories$radio$puzzles$pulsecode$en extends Translations$stories$radio$puzzles$pulsecode$fr with PuzzleText {
  _Translations$stories$radio$puzzles$pulsecode$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Enter the length, in seconds, of the three intervals between the pulses, in the direction the wax is read.';
  @override
  List<String> get labels => [
    'I',
    'II',
    'III',
  ];
  @override
  List<String> get positions => [
    '0',
    '1',
    '2',
    '3',
    '4',
    '5',
  ];
}

// Path: stories.radio.puzzles.restore
class _Translations$stories$radio$puzzles$restore$en extends Translations$stories$radio$puzzles$restore$fr with PuzzleText {
  _Translations$stories$radio$puzzles$restore$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'The headset picks up three coastal stations. Listen to their call signs, then call back the station that kept watch for the children. The light repeats each pulse.';
  @override
  List<String> get labels => [
    '218 kHz',
    '236 kHz',
    '252 kHz',
    'Call this station back',
  ];
  @override
  List<String> get positions => [
    'One long, two short',
    'Two short, one long',
    'One short, one long, one short',
  ];
}

// Path: stories.stage.rooms.foyer
class _Translations$stories$stage$rooms$foyer$en extends Translations$stories$stage$rooms$foyer$fr with RoomText {
  _Translations$stories$stage$rooms$foyer$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Theatre foyer';
  @override
  String get description => 'The exit doors only have handles on the street side. On a side table, a paper bouquet is waiting for someone.';
}

// Path: stories.stage.rooms.dressingRoom
class _Translations$stories$stage$rooms$dressingRoom$en extends Translations$stories$stage$rooms$dressingRoom$fr with RoomText {
  _Translations$stories$stage$rooms$dressingRoom$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Understudy’s dressing room';
  @override
  String get description => 'The mirror bulb is still warm. Your Moon costume has been taken in at the shoulders several times.';
}

// Path: stories.stage.rooms.stage
class _Translations$stories$stage$rooms$stage$en extends Translations$stories$stage$rooms$stage$fr with RoomText {
  _Translations$stories$stage$rooms$stage$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Stage of the stars';
  @override
  String get description => 'A plywood moon hangs over a cardboard town. In the dust, the prints of two small shoes.';
}

// Path: stories.stage.rooms.flyLoft
class _Translations$stories$stage$rooms$flyLoft$en extends Translations$stories$stage$rooms$flyLoft$fr with RoomText {
  _Translations$stories$stage$rooms$flyLoft$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Fly gallery';
  @override
  String get description => 'Three follow spots hang over the drop, linked by copper wires. A draught makes them sing.';
}

// Path: stories.stage.rooms.pit
class _Translations$stories$stage$rooms$pit$en extends Translations$stories$stage$rooms$pit$fr with RoomText {
  _Translations$stories$stage$rooms$pit$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Orchestra pit';
  @override
  String get description => 'The player piano is open. On each key rests an empty glove finger.';
}

// Path: stories.stage.rooms.curtainCall
class _Translations$stories$stage$rooms$curtainCall$en extends Translations$stories$stage$rooms$curtainCall$fr with RoomText {
  _Translations$stories$stage$rooms$curtainCall$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Stage · the final bow';
  @override
  String get description => 'The house has filled with motionless silhouettes. In the middle of the stage, the Mask is wearing your costume.';
}

// Path: stories.stage.rooms.modelShop
class _Translations$stories$stage$rooms$modelShop$en extends Translations$stories$stage$rooms$modelShop$fr with RoomText {
  _Translations$stories$stage$rooms$modelShop$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Model workshop · opening night';
  @override
  String get description => 'Behind the painted cloth, it’s opening night. Each facade of the model fits in your palm. In the back row of the little theatre, a tiny spectator has turned around.';
}

// Path: stories.stage.rooms.seamstress
class _Translations$stories$stage$rooms$seamstress$en extends Translations$stories$stage$rooms$seamstress$fr with RoomText {
  _Translations$stories$stage$rooms$seamstress$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Sewing room · opening night';
  @override
  String get description => 'Under the cutting table, a thimble rocks one way, then the other. The seamstress keeps sewing while you talk to her.';
}

// Path: stories.stage.rooms.soundBooth
class _Translations$stories$stage$rooms$soundBooth$en extends Translations$stories$stage$rooms$soundBooth$fr with RoomText {
  _Translations$stories$stage$rooms$soundBooth$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Sound-effects booth · opening night';
  @override
  String get description => 'A padded curtain muffles the wings. Under a thunder sheet sits a box of pebbles.';
}

// Path: stories.stage.rooms.rehearsal
class _Translations$stories$stage$rooms$rehearsal$en extends Translations$stories$stage$rooms$rehearsal$fr with RoomText {
  _Translations$stories$stage$rooms$rehearsal$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Dance studio · opening night';
  @override
  String get description => 'A white line divides the floor in front of the big mirror. A child’s shoes have been left on your side.';
}

// Path: stories.stage.discoveries.bill
class _Translations$stories$stage$discoveries$bill$en extends Translations$stories$stage$discoveries$bill$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$bill$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Read the poster';
  @override
  String get target => 'The poster';
  @override
  String get text =>
      '“Dawn wakes the Bird. The Bird wakes the King. The King calls the Night.” A stagehand has underlined the three characters. At the foot of the poster, you pick up one of the little magnets holding it up.';
}

// Path: stories.stage.discoveries.bouquet
class _Translations$stories$stage$discoveries$bouquet$en extends Translations$stories$stage$discoveries$bouquet$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$bouquet$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The paper bouquet';
  @override
  String get text => 'A bouquet of paper flowers, carefully folded. The ribbon was meant to hold a card, but someone has taken it off.';
}

// Path: stories.stage.discoveries.stub
class _Translations$stories$stage$discoveries$stub$en extends Translations$stories$stage$discoveries$stub$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$stub$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The ticket stub';
  @override
  String get text => 'At the cloakroom, they gave you back half your ticket. It shows a sun and the word “understudy”.';
}

// Path: stories.stage.discoveries.cloak
class _Translations$stories$stage$discoveries$cloak$en extends Translations$stories$stage$discoveries$cloak$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$cloak$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The coat on the hook';
  @override
  String get text => 'On the last cloakroom hook hangs a child’s coat nobody has claimed. Its tag reads number 5. In the pocket, a half-unwound spool of red thread.';
}

// Path: stories.stage.discoveries.voice
class _Translations$stories$stage$discoveries$voice$en extends Translations$stories$stage$discoveries$voice$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$voice$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Talk to the box-office woman';
  @override
  String get text => 'The box-office woman talks about Lise in the present tense, like a colleague away on tour. She remembers the paper flowers Lise used to sew into her linings.';
}

// Path: stories.stage.discoveries.testimony
class _Translations$stories$stage$discoveries$testimony$en extends Translations$stories$stage$discoveries$testimony$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$testimony$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Challenge the box-office woman’s memory';
  @override
  String get text =>
      'The box-office woman clutches her takings book. “Silk… So it wasn’t her.” She takes a small card from under the till. “It went with the bouquet. I never knew who to give it to.”';
  @override
  String get hint => 'Before you contradict the box-office woman, hear the seamstress and read her swatch book.';
}

// Path: stories.stage.discoveries.bell
class _Translations$stories$stage$discoveries$bell$en extends Translations$stories$stage$discoveries$bell$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$bell$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The three knocks';
  @override
  String get text => 'You knock three times and announce the entrances. Behind the velvet, the stage manager raises the curtain.';
  @override
  String get hint => 'The stage manager is waiting for the three characters underlined on the poster in the foyer.';
}

// Path: stories.stage.discoveries.moon
class _Translations$stories$stage$discoveries$moon$en extends Translations$stories$stage$discoveries$moon$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$moon$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The costume pocket';
  @override
  String get text => 'In the costume pocket, the other half of a ticket. It shows a moon, and the torn edge looks like it matches yours.';
}

// Path: stories.stage.discoveries.chalk
class _Translations$stories$stage$discoveries$chalk$en extends Translations$stories$stage$discoveries$chalk$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$chalk$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The pot of white';
  @override
  String get text => 'A pot of stage white. Actors use it to mark their places on the floor.';
}

// Path: stories.stage.discoveries.hem
class _Translations$stories$stage$discoveries$hem$en extends Translations$stories$stage$discoveries$hem$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$hem$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The embroidered cuff';
  @override
  String get text => 'The magnet draws the steel thimble up through the tear. Lise had hidden a tiny paper flower in it. On every petal, someone has written “Come back”.';
  @override
  String get hint => 'A steel thimble has slipped into the lining. The tear is too narrow for your fingers.';
}

// Path: stories.stage.discoveries.mirror
class _Translations$stories$stage$discoveries$mirror$en extends Translations$stories$stage$discoveries$mirror$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$mirror$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The notes on the mirror';
  @override
  String get text => 'On the mirror, a note from Lise: “Facing my reflection, I raise my right hand when it raises its left. At the centre, we bow together.” A spare lace hangs from the frame.';
}

// Path: stories.stage.discoveries.lift
class _Translations$stories$stage$discoveries$lift$en extends Translations$stories$stage$discoveries$lift$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$lift$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The control turnstile';
  @override
  String get text => 'The stagehand looks over the mended ticket, stamped “understudy”, and lowers the ladder to the flies for you.';
  @override
  String get hint => 'The stagehand keeps hold of the ladder. “Let me see the whole stamp. I’ve been caught out before.”';
}

// Path: stories.stage.discoveries.marks
class _Translations$stories$stage$discoveries$marks$en extends Translations$stories$stage$discoveries$marks$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$marks$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The marks on the floor';
  @override
  String get text => 'Under the white, old marks reappear on the floor, with a row number for each part: the Moon on 2, the Bird on 5, the King on 3.';
  @override
  String get hint => 'Three faint chalk marks show where the actors used to stand.';
}

// Path: stories.stage.discoveries.score
class _Translations$stories$stage$discoveries$score$en extends Translations$stories$stage$discoveries$score$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$score$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The locked music stand';
  @override
  String get text => 'The desk opens. In the prompt book, one line is underlined: “At the bow, only the centre stays lit.”';
  @override
  String get hint => 'The desk is set by the rows marked on the floor.';
}

// Path: stories.stage.discoveries.threshold
class _Translations$stories$stage$discoveries$threshold$en extends Translations$stories$stage$discoveries$threshold$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$threshold$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The set behind the backdrop';
  @override
  String get text => 'Beyond the painted cloth, the audience settles in. It’s opening night.';
  @override
  String get hint => 'Bring the marks on the floor back first.';
}

// Path: stories.stage.discoveries.diagram
class _Translations$stories$stage$discoveries$diagram$en extends Translations$stories$stage$discoveries$diagram$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$diagram$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The lamp diagram';
  @override
  String get text => 'On the wall, the plan of the three follow spots and the day’s instruction in red pencil: “Rehearsal in total darkness”.';
}

// Path: stories.stage.discoveries.practice
class _Translations$stories$stage$discoveries$practice$en extends Translations$stories$stage$discoveries$practice$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$practice$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Rehearse the blackout';
  @override
  String get target => 'The three levers';
  @override
  String get text => 'Darkness falls. In the black, a glow outlines the stairs down to the pit.';
  @override
  String get hint => 'The plan of the lamps is pinned to the wall of the flies.';
}

// Path: stories.stage.discoveries.reed
class _Translations$stories$stage$discoveries$reed$en extends Translations$stories$stage$discoveries$reed$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$reed$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The mute';
  @override
  String get text => 'Between the piano strings, a felt mute. A label is pinned to it: “BOW”.';
}

// Path: stories.stage.discoveries.piano
class _Translations$stories$stage$discoveries$piano$en extends Translations$stories$stage$discoveries$piano$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$piano$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The clapping piano';
  @override
  String get target => 'The piano';
  @override
  String get text => 'The mute smothers the piano’s applause. In the silence, you hear footsteps climbing onto the stage to bow.';
  @override
  String get hint => 'You’d need something to deaden the strings.';
}

// Path: stories.stage.discoveries.lise
class _Translations$stories$stage$discoveries$lise$en extends Translations$stories$stage$discoveries$lise$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$lise$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Lise’s notebook';
  @override
  String get text => 'Lise’s notebook, open on the music stand: “Don’t be ashamed to clap when you’re scared. I clap too, to check I still have hands.” What follows is in your own handwriting.';
}

// Path: stories.stage.discoveries.bench
class _Translations$stories$stage$discoveries$bench$en extends Translations$stories$stage$discoveries$bench$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$bench$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The accompanist’s stool';
  @override
  String get text =>
      'Under the stool cushion, a sheet of school paper. Someone has counted the steps of the stage stairs, thirteen, and drawn a little figure falling at the ninth. At the bottom: “I saw him fall. Nobody asked me.”';
}

// Path: stories.stage.discoveries.final
class _Translations$stories$stage$discoveries$final$en extends Translations$stories$stage$discoveries$final$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$final$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Take the follow spot';
  @override
  String get text => 'Only one circle of light is left, in the centre. The Mask steps over Lise’s flowers and bows to you. In the mirror, your reflection is already bowing.';
  @override
  String get hint => 'The prompt book locked in the stage desk gives the lighting for the bow.';
}

// Path: stories.stage.discoveries.tribute
class _Translations$stories$stage$discoveries$tribute$en extends Translations$stories$stage$discoveries$tribute$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$tribute$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Offer the bouquet';
  @override
  String get target => 'The mark on the floor';
  @override
  String get text => 'You lay the bouquet on Lise’s mark, where she should have taken her bow. The Mask stops dead. It steals parts left in the shadows, not a bow that has already had its flowers.';
  @override
  String get hint => 'The Mask is waiting for a bow. In the foyer, a bouquet never found its way to her.';
}

// Path: stories.stage.discoveries.model
class _Translations$stories$stage$discoveries$model$en extends Translations$stories$stage$discoveries$model$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$model$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Set the model’s footlights';
  @override
  String get target => 'The model theatre';
  @override
  String get text => 'You light the two lamps in the miniature wings. Their shadows meet on the outline of a tiny door. You slide a fingernail into it: behind, someone is pulling a needle.';
}

// Path: stories.stage.discoveries.cast
class _Translations$stories$stage$discoveries$cast$en extends Translations$stories$stage$discoveries$cast$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$cast$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The casting register';
  @override
  String get text => 'The costume register: the Moon in silver, the Bird in gold, the King in copper.';
}

// Path: stories.stage.discoveries.audience
class _Translations$stories$stage$discoveries$audience$en extends Translations$stories$stage$discoveries$audience$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$audience$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The box of figurines';
  @override
  String get text => 'In the box of figurines, one is kept apart: a boy smaller than the others, hands already together to clap. Its base bears a date, the night of your dress rehearsal.';
}

// Path: stories.stage.discoveries.seam
class _Translations$stories$stage$discoveries$seam$en extends Translations$stories$stage$discoveries$seam$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$seam$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Listen to the seamstress';
  @override
  String get text =>
      'On opening night, the seamstress could hear Lise rehearsing in her dressing room while the audience was already watching the Moon come on stage. Someone else had taken her entrance. Lise had left her sound cue sheet in the effects booth.';
}

// Path: stories.stage.discoveries.lining
class _Translations$stories$stage$discoveries$lining$en extends Translations$stories$stage$discoveries$lining$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$lining$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The sewn swatch book';
  @override
  String get text => 'The seamstress’s swatch book: silver is lined with linen, copper with silk, gold with wool. On the table, three hems are waiting, left to right: the King, the Bird, the Moon.';
}

// Path: stories.stage.discoveries.coat
class _Translations$stories$stage$discoveries$coat$en extends Translations$stories$stage$discoveries$coat$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$coat$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Sew in the linings';
  @override
  String get target => 'The coat on the dress form';
  @override
  String get text => 'You fit the three linings into the rehearsal coat. Inside, a seam traces Lise’s steps.';
  @override
  String get hint => 'The costume register gives each part’s colour, the swatch book each colour’s lining.';
}

// Path: stories.stage.discoveries.foley
class _Translations$stories$stage$discoveries$foley$en extends Translations$stories$stage$discoveries$foley$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$foley$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The storm props';
  @override
  String get text => 'Sand for rain, a flexible sheet for thunder, pebbles for footsteps. Lise’s sheet reads: “the downpour, someone comes closer, the sky bursts, the footsteps fade”.';
}

// Path: stories.stage.discoveries.cue
class _Translations$stories$stage$discoveries$cue$en extends Translations$stories$stage$discoveries$cue$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$cue$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Play the sound effects';
  @override
  String get target => 'The sound effects desk';
  @override
  String get text => 'The invisible storm plays through the speakers. At the last footsteps, the door to the dance studio swings ajar.';
  @override
  String get hint => 'Lise’s sheet gives the order of the sounds.';
}

// Path: stories.stage.discoveries.steps
class _Translations$stories$stage$discoveries$steps$en extends Translations$stories$stage$discoveries$steps$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$steps$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The lesson on the floor';
  @override
  String get text => 'On the mirror, Lise has noted what her reflection does during her entrance: right, bow, left, left. She does the opposite of everything, except the bow.';
}

// Path: stories.stage.discoveries.restore
class _Translations$stories$stage$discoveries$restore$en extends Translations$stories$stage$discoveries$restore$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$restore$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Take on Lise’s part';
  @override
  String get target => 'The wall mirror';
  @override
  String get text => 'At last you dance Lise’s entrance, the right way round. The old theatre stops keeping her in reserve. On stage, the Mask has just lost every step it took from her.';
  @override
  String get hint => 'You need the rehearsal coat and the entrance written on the studio mirror.';
}

// Path: stories.stage.discoveries.prompter
class _Translations$stories$stage$discoveries$prompter$en extends Translations$stories$stage$discoveries$prompter$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$prompter$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Talk to the prompter';
  @override
  String get text =>
      'At the edge of the stage, by the prompter’s box, a small man in a bowler hat follows a notebook with his finger. On the page: “The understudy. The Mask. In the audience: someone.” His finger stops, and he looks up at you.';
}

// Path: stories.stage.witnesses.voice
class _Translations$stories$stage$witnesses$voice$en extends Translations$stories$stage$witnesses$voice$fr with WitnessText {
  _Translations$stories$stage$witnesses$voice$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The box-office woman';
  @override
  String get aside => 'I knew Lise by her footsteps before the curtain even went up.';
  @override
  String get greeting => 'I keep her dressing room as she left it. If you run into Lise, tell her the takings paid for the heating.';
}

// Path: stories.stage.witnesses.final
class _Translations$stories$stage$witnesses$final$en extends Translations$stories$stage$witnesses$final$fr with WitnessText {
  _Translations$stories$stage$witnesses$final$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The Mask';
  @override
  String get aside => 'Watch carefully which hand I raise.';
  @override
  String get greeting => 'Your turn, Billy. If I go stage left, which way does your reflection open?';
}

// Path: stories.stage.witnesses.seam
class _Translations$stories$stage$witnesses$seam$en extends Translations$stories$stage$witnesses$seam$fr with WitnessText {
  _Translations$stories$stage$witnesses$seam$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The seamstress';
  @override
  String get aside => 'She did her hems left-handed. Show me a lining, I’ll tell you if it’s hers.';
  @override
  String get greeting => 'I could hear Lise rehearsing behind that door. At the very same second, the house was applauding the Moon.';
}

// Path: stories.stage.witnesses.prompter
class _Translations$stories$stage$witnesses$prompter$en extends Translations$stories$stage$witnesses$prompter$fr with WitnessText {
  _Translations$stories$stage$witnesses$prompter$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The prompter';
  @override
  String get aside => 'Full house tonight. Well… one seat left. I kept it for you.';
  @override
  String get greeting =>
      'Don’t look for me in the programme, a prompter never takes a bow. Billy knows his part by heart. You’re the one who’s been improvising from the start, and honestly, it holds together.';
}

// Path: stories.stage.puzzles.bell
class _Translations$stories$stage$puzzles$bell$en extends Translations$stories$stage$puzzles$bell$fr with PuzzleText {
  _Translations$stories$stage$puzzles$bell$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Announce the three characters who come on after dawn, in the order on the poster.';
  @override
  List<String> get labels => [
    'Night',
    'King',
    'Bird',
    'Moon',
  ];
}

// Path: stories.stage.puzzles.score
class _Translations$stories$stage$puzzles$score$en extends Translations$stories$stage$puzzles$score$fr with PuzzleText {
  _Translations$stories$stage$puzzles$score$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Set each row to its character’s mark.';
  @override
  List<String> get labels => [
    'King',
    'Moon',
    'Bird',
  ];
  @override
  List<String> get positions => [
    '0',
    '1',
    '2',
    '3',
    '4',
    '5',
    '6',
    '7',
    '8',
    '9',
  ];
}

// Path: stories.stage.puzzles.practice
class _Translations$stories$stage$puzzles$practice$en extends Translations$stories$stage$puzzles$practice$fr with PuzzleText {
  _Translations$stories$stage$puzzles$practice$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Rehearsal: put out all three lamps. Each switch turns its own lamp and the ones beside it on or off.';
  @override
  List<String> get labels => [
    'Stage left',
    'Centre',
    'Stage right',
  ];
}

// Path: stories.stage.puzzles.final
class _Translations$stories$stage$puzzles$final$en extends Translations$stories$stage$puzzles$final$fr with PuzzleText {
  _Translations$stories$stage$puzzles$final$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Set up the lighting for the bow written in the prompt book. Each switch turns its own lamp and the ones beside it on or off.';
  @override
  List<String> get labels => [
    'Stage left',
    'Centre',
    'Stage right',
  ];
}

// Path: stories.stage.puzzles.seam
class _Translations$stories$stage$puzzles$seam$en extends Translations$stories$stage$puzzles$seam$fr with PuzzleText {
  _Translations$stories$stage$puzzles$seam$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'The seamstress was there the night Lise disappeared. Which detail of her story proves two people were playing the Moon?';
  @override
  List<String> get labels => [
    'Where was Lise?',
    'Whose coat was it?',
    'What did the audience hear?',
  ];
  @override
  List<String> get positions => [
    'Lise was talking in her dressing room during her entrance',
    'The seats were numbered',
    'One sleeve was too short',
  ];
  @override
  List<String> get replies => [
    'In the dressing room. She asked me if I could redo the sleeve. She was talking very quietly. We heard the first applause through the wall.',
    'There was only one moon coat, but I had sewn two linings. I always kept a spare. One night, the whole spare vanished.',
    'The rush of the storm, then footsteps. The first spectator shouted “The Moon!” before I’d cut the last thread.',
  ];
}

// Path: stories.stage.puzzles.testimony
class _Translations$stories$stage$puzzles$testimony$en extends Translations$stories$stage$puzzles$testimony$fr with PuzzleText {
  _Translations$stories$stage$puzzles$testimony$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'The box-office woman saw the Moon come on that night. Compare her memory with the seamstress’s story and swatch book.';
  @override
  List<String> get labels => [
    'What did you see come on?',
    'What was the Moon wearing?',
    'Who took the bow at the end?',
  ];
  @override
  List<String> get positions => [
    'Lise came on late.',
    'Someone else was wearing the Moon’s coat.',
    'The box-office woman mixed up the Moon and the Bird.',
  ];
  @override
  List<String> get replies => [
    'The Moon, on her marks, to the second. Lise never missed an entrance.',
    'Her silver coat. When she turned, I saw the lining shine. Silk, perfectly smooth.',
    'Nobody. The house applauded an empty circle of light.',
  ];
}

// Path: stories.stage.puzzles.coat
class _Translations$stories$stage$puzzles$coat$en extends Translations$stories$stage$puzzles$coat$fr with PuzzleText {
  _Translations$stories$stage$puzzles$coat$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Pick the three linings in the order of the hems on the table.';
  @override
  List<String> get labels => [
    'Linen',
    'Wool',
    'Silk',
  ];
}

// Path: stories.stage.puzzles.cue
class _Translations$stories$stage$puzzles$cue$en extends Translations$stories$stage$puzzles$cue$fr with PuzzleText {
  _Translations$stories$stage$puzzles$cue$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Copy Lise’s sheet onto the effects score: one prop per beat.';
  @override
  List<String> get labels => [
    'Sheet',
    'Sand',
    'Pebbles',
  ];
}

// Path: stories.stage.puzzles.restore
class _Translations$stories$stage$puzzles$restore$en extends Translations$stories$stage$puzzles$restore$fr with PuzzleText {
  _Translations$stories$stage$puzzles$restore$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Dance Lise’s entrance. The mirror shows her reflection’s steps: swap the sides, keep the bow.';
  @override
  List<String> get labels => [
    'Stage left',
    'Bow',
    'Stage right',
  ];
}
