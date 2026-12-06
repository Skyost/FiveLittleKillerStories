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
  late final _Translations$stories$en stories = _Translations$stories$en._(_root);
  @override
  late final _Translations$title$en title = _Translations$title$en._(_root);
  @override
  late final _Translations$travel$en travel = _Translations$travel$en._(_root);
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
  @override
  String equipFirst({required Object item}) => 'Take “${item}” in hand from the bag.';
}

// Path: broadcast
class _Translations$broadcast$en extends Translations$broadcast$fr {
  _Translations$broadcast$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'Four knocks on wood';
  @override
  String get interruption =>
      'One knock on wood. Then three. You look up from the cutting lathe. Freddy is in front of you, his fist on the log. Billy is holding his wrist. “Do it again,” Adrian breathes.';
  @override
  String get askFreddy => 'Ask Freddy to do it again';
  @override
  String get askBilly => 'Ask Billy why he’s holding him back';
  @override
  String get freddy =>
      'Freddy knocks four times. “My dad worked nights at the lighthouse. We’d knock on the mic to say goodnight, even after closing.” Under your fingers, the cutting lathe shudders on the fourth knock.';
  @override
  String get billy =>
      'Billy lifts Freddy’s wrist. “The first time, Adrian knocked too. With his ring. Listen to the last knock.” In the wood of the log, you hear the little chime. Then the needle lifts.';
  @override
  String get resume => 'Back to the cutting lathe';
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
  String get relight => 'Relight the fire';
  @override
  String get morningRoad => 'The morning road';
  @override
  String get revisit => 'Revisit the tales';
  @override
  String get sixthStory => 'The sixth story';
  @override
  String get stirEmbers => 'Stir the embers';
  @override
  String get voiceOnLine => 'The voice on the line';
  @override
  String get enterStory => 'Step into the story';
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
  String get next => 'Next person';
  @override
  String get previous => 'Previous person';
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
      '“I’ll lend you the hat. Tonight, you’re the detective. Do you know the stop where Rose used to catch the tram?”',
      '“We have a scene like this at the theatre. Two logs, and everyone already knows where to look.”',
      '“The rangers never came to this shore after the last ferry.”',
      'Michael flips a coin. It always lands on the lake side.',
      '“I’ll go last. That way I can listen to all of you.”',
      'You set your bag down by the fire. The bus road runs behind the pines.',
    ],
    [
      'Freddy wrings out the brim of his hat. “It was dry in my pocket.”',
      '“If I fall, you wait until the end of the act to help me, OK?”',
      'Jason turns toward the shore. He counts the seconds between two waves.',
      '“I like it when actors fluff their bow. You see the person for a second.”',
      'Adrian draws a curtain in the dirt with the tip of his shoe.',
      'A first mosquito has landed on your sleeve.',
    ],
    [
      '“My photo is still developing,” Freddy whispers.',
      'Billy runs a finger under his wrist, where his childhood cast used to be.',
      '“When you’re lost, you’re allowed to retrace your steps. My mother told me that my whole life.”',
      'Michael balances his coin on his knee.',
      '“I remember the ferry.” Jason stops. “You didn’t come here yet, back then.”',
      'Night has cut the lake in two. You can see the shore but no longer its reflection.',
    ],
    [
      'Freddy looks carefully under the bench. “Funny, I thought I heard a train.”',
      'Billy claps very softly to warm his hands.',
      '“Tomorrow I’m going back to the nursery. I need to know what grew there.”',
      '“Promise me one thing. If it isn’t funny, you don’t laugh.”',
      'Adrian keeps his hands in his sleeves. Still, you can hear a coin turning.',
      'The embers have taken the shape of the little stones of the ford.',
    ],
    [
      '“What if we left before his last story?” Freddy already has his hat on.',
      'Billy looks at Adrian. “Were you part of the troupe?”',
      'Jason pricks up his ears. A radio crackles behind the tree line.',
      'Michael has lost his coin. He’s stopped looking for it in the grass.',
      '“Don’t count the people who talk. Count the ones who listen.”',
      'In the black glass of your phone, the fire is reflected twice.',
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
  String get takeHat => 'Take the hat';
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
  String get fonts => 'Typefaces';
  @override
  String get artSource => 'Created with ImageGen';
  @override
  String get art => 'Pixel-art illustrations';
  @override
  String get sets => 'Sets and bag objects';
  @override
  String get setsSource => 'Drawn for the game';
  @override
  String get author => 'An adventure imagined and written by';
  @override
  String get dedication => 'To everyone who ever waited their turn to tell a story.';
  @override
  String get fontCredits => 'Barlow Condensed by Jeremy Tribby\nSpectral by Production Type\nUnder the SIL Open Font License';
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
  String get questions => 'QUESTIONS';
  @override
  String get restart => 'Start over';
  @override
  String get deduction => 'YOUR DEDUCTION';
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
  String get responsesAgree => 'The answers line up.';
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
  String get wrongDeduction => 'That conclusion doesn’t account for the testimony.';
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
  String get heardCall => 'The carrier holds. Someone answers.';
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
  String get circusTitle => 'Émile’s balls';
  @override
  String get noirTitle => 'Blanc’s flashes';
  @override
  String get forestTitle => 'The Shadow’s walk';
  @override
  String get stageRules => 'The Mask dances in the mirror. Answer its phrase move by move, swapping stage left and stage right. Keep the bow in the centre.';
  @override
  String get noirRules => 'Reach the seventh porch. Blanc winds, aims, then shoots twice. Move between his shots. When the flash is ready, stand still to blend into the photo.';
  @override
  String get radioRules =>
      'The signal on the dial follows the arrows on the ribbon. Correct by one notch in the direction shown, or hold the setting for a flat line. After 3 comes 0. Make six transmissions.';
  @override
  String get forestRules => 'Reach the exit after picking up the bell. Every two steps, the Shadow moves one square closer by the shortest path. The bell draws its attention away for four moves.';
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
  String get cocking => 'He winds';
  @override
  String get rearming => 'He rewinds';
  @override
  String get watching => 'He watches';
  @override
  String get aiming => 'He aims · flash';
  @override
  String get listening => 'The Shadow is listening.';
  @override
  String echo({required Object steps}) => 'Echo · ${steps} steps';
  @override
  String get finish => 'See how the tale ends';
  @override
  String get caught => 'Missed · the confrontation starts over';
  @override
  String get doubleFlash => 'Double shot · flash';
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
  String get stageHint => 'Play the phrase back, swapping stage left and stage right.';
  @override
  String get radioHint => 'Follow the first arrow on the transmission ribbon.';
  @override
  String get noirHint => 'Move between shots. Freeze before a flash.';
  @override
  String get forestHint => 'Bring the bell to the exit while avoiding the hood.';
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
      'You tell them about the ride, the masks, the clearing. When you reach the end, the fire flares up again. Five friends lean toward you. Instead of your voice, Adrian’s comes out. Outside, the bus drives off empty.';
  @override
  String get radioCall =>
      'The receiver calls out in Freddy’s voice. “Stay. Tell us how it ends.” Through the open door, you see two headlights coming down the road. The microphone waits on its hook.';
  @override
  String get reflections => '\n\nIn the window, five reflections. Émile holds his photo by the corners. Rose has laid hers on her lap.';
  @override
  String get understood => '\n\nYou recognise the voice of the boy with the yellow umbrella. “I heard you, Adrian.” The crackle stops. Under your thumb, the transmit button is still up.';
  @override
  String get farewell => '\n\nOn the seat beside you, a yellow umbrella is held by a red thread. The driver’s radio speaks a single first name. Gently, you undo the knot.';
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
  String get heldObject => 'Object in hand';
  @override
  String get observe => 'Look around';
  @override
  String get memento => 'Keepsake found';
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
  String get footsteps => 'Footsteps approaching. Hide.';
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
  String get lanternOut => 'The lantern goes out. Find a lamp to refill it.';
  @override
  String get darkKeyboardHint => 'It’s dark: the lantern burns down as you walk and refills under a lamp · F to put it out, the figure won’t see you';
  @override
  String get darkTouchHint => 'It’s dark: the lantern burns down as you walk and refills under a lamp. Turned off, it hides you from the figure.';
  @override
  String lanternLeft({required Object percent}) => '${percent}% oil';
  @override
  String get inTheDark => 'A shape, in the dark';
  @override
  String get towardLeft => 'Search further left';
  @override
  String get towardRight => 'Search further right';
  @override
  String get clue => 'Unsettling detail';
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
      'Some rooms are pitch dark. You can only see under the lamps and in the glow of your lantern. It burns down as you walk and refills under a lamp. Turned off, it hides you from the monster, but you can only find things by feel.';
  @override
  String get reachKey => 'go to a marker';
  @override
  String get lake => 'A vigil at Bluestock Lake';
  @override
  String get save => 'Your position and discoveries are saved as you go. After your first return to the fire, “Tales heard” lets you replay a story.';
  @override
  String get items => 'Whatever you find goes into your hand. In the bag, touch an object to hold it, then examine its target. “Combine” puts two pieces together.';
  @override
  String get duels => 'Each storyteller has their monster. Time only moves when you act: read the signs, then make your move. If the confrontation goes wrong, it starts again on the spot.';
  @override
  String get journal => 'The notebook keeps your observations and your objective. Every mechanism can be retried as often as you need. A personal keepsake is hidden in each tale.';
  @override
  String get inspect =>
      'Touch an object or a character to walk over to it. The amber diamonds help you spot clues. With the eye, you can examine your surroundings or walk to another corner of the room.';
  @override
  String get walk =>
      'Touch the ground to walk. At the fire, touch a friend to join them. In the tales, a door or the edge of the set leads to the next place. When it’s quiet, “Places” lets you retrace your steps.';
  @override
  String get chase =>
      'At some point in each tale, the monster starts looking for you in the places without witnesses. The notebook tells you where it prowls. Footsteps behind a door announce it, then the edge of the screen turns red. Slip into a hiding place, marked by pale corners, or leave the room. If it sees you hide, it drags you out. The settings let you keep it away.';
  @override
  String get walkKeys => 'A D';
  @override
  String get walkKeyboard => 'Walk with the arrow keys. At the fire, walk up to a friend to talk. In the tales, doors connect the rooms. When it’s quiet, “Places” lets you retrace your steps.';
  @override
  String get inspectKeyboard => 'Walk up to an object or a character and press E. The amber diamonds mark clues. The eye also lets you examine your surroundings.';
  @override
  String get principleTitle => 'The idea';
  @override
  String get principle =>
      'Around the fire, five friends each tell a killer story. Each storyteller lends you their part: you explore their tale, solve its puzzles and face its monster. Between tales, talk to the others. The unsettling details you notice in the stories open up new questions.';
}

// Path: journal
class _Translations$journal$en extends Translations$journal$fr {
  _Translations$journal$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get current => 'IN PROGRESS';
  @override
  String get keepsakes => 'KEEPSAKES FROM THE VIGIL';
  @override
  String get empty => 'Your first observations will be written down here.';
  @override
  String get remarks => 'WHAT DOESN’T ADD UP';
  @override
  String get hunt => 'SOMEONE’S LOOKING FOR YOU';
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
  String kicker({required Object page, required Object total}) => 'Prologue · ${page} of ${total}';
  @override
  String get next => 'Next';
  @override
  String get skip => 'Skip the prologue';
  @override
  String get join => 'Join the fire';
  @override
  List<String> get titles => [
    'The last bus',
    'The rule of the fire',
    'How the vigil works',
  ];
  @override
  List<String> get pages => [
    'The bus drops you at the end of the forest road. The next one won’t come by until dawn.\n\nEvery summer, Freddy, Billy, Jason and Michael meet up here, on the shore of Bluestock Lake. They were in the same class as kids. Adrian too, apparently. Everyone knows him, without quite knowing since when.\n\nYou joined their school later. This is the first time they’ve invited you.',
    'Here, the night is spent telling killer stories. Everyone tells their own, from late afternoon to the last embers.\n\nAnd the rule says the new kid doesn’t just listen. When a storyteller takes the floor, they lend you their part. In their story, you’re the one searching the rooms, walking in the dark and running into their monster.\n\nThese are horror stories. They rarely end well for their hero. That’s all right: when the tale is over, you’re back by the fire.',
  ];
  @override
  List<String> get steps => [
    'Listen to a storyteller, then step into their tale.',
    'Explore. Examine what’s around you, pick up and combine objects, solve the mechanisms that block the way.',
    'When footsteps approach, hide. At the end of the tale, you’ll have to face its monster.',
    'Between tales, talk to the others around the fire. The unsettling details you noticed in the stories open up new questions, and your notebook keeps track of what doesn’t add up.',
  ];
  @override
  String get farewell => 'The bus comes back at dawn. There’s still a seat by the fire.';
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
  String get transmitted => 'One of Adrian’s syllables vanishes into the static.';
  @override
  String get escapedFlash => 'The shutter snaps. Your silhouette stays invisible.';
  @override
  String get bellEcho => 'The bell’s echo goes off the other way.';
  @override
  String get maskCaught => 'The Mask takes your place. Stage left answers stage right, and stage right answers stage left.';
  @override
  String get shadowCaught => 'The Shadow has caught up with your trail. Ring the bell to open up some distance.';
  @override
  String get droppedBall => 'The ball bounces in the sawdust. Its trail shows which side it comes down on.';
  @override
  String get jammed => 'The voice drowns out your call. The first arrow on the ribbon shows the next shift.';
  @override
  String get exposed => 'The flash pins you to the paper. Next time, freeze when Blanc aims or doubles his shot.';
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
  String get markers => 'Markers in the sets';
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

// Path: camp.talks.noir_photo
class _Translations$camp$talks$noir_photo$en extends Translations$camp$talks$noir_photo$fr with CampTalkText {
  _Translations$camp$talks$noir_photo$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Do you still have your class photo?';
  @override
  String get reply => '“At my mum’s, above the sideboard.” Freddy counts on his fingers. “There are five of us on it. You weren’t in our class yet.”';
  @override
  String get note => 'Freddy says his class photo shows five children. In his tale, it bore six first names.';
}

// Path: camp.talks.noir_crockery
class _Translations$camp$talks$noir_crockery$en extends Translations$camp$talks$noir_crockery$fr with CampTalkText {
  _Translations$camp$talks$noir_crockery$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Was Rose expecting a child for dinner?';
  @override
  String get reply => '“Rose lived alone.” Freddy hesitates. “She still set an extra place. For the little one who never came.”';
  @override
  String get note => 'Rose set an extra place “for the little one who never came.”';
}

// Path: camp.talks.noir_versions
class _Translations$camp$talks$noir_versions$en extends Translations$camp$talks$noir_versions$fr with CampTalkText {
  _Translations$camp$talks$noir_versions$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Does Freddy always tell this story?';
  @override
  String get reply => '“Every summer.” Jason frowns. “Usually there’s no boy on the tram. Blanc kills Rose, Freddy arrests him, and that’s it.”';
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
  String get reply => '“The waves. My mother used to say the seventh always brings something back.” Jason counts silently and stops at six.';
}

// Path: camp.talks.noir_rain
class _Translations$camp$talks$noir_rain$en extends Translations$camp$talks$noir_rain$fr with CampTalkText {
  _Translations$camp$talks$noir_rain$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Were you scared?';
  @override
  String get reply => '“Me?” Michael spins his coin. “Freddy’s stories always end in the rain. He’s the only one who can make it rain on a clear night.”';
}

// Path: camp.talks.noir_umbrella
class _Translations$camp$talks$noir_umbrella$en extends Translations$camp$talks$noir_umbrella$fr with CampTalkText {
  _Translations$camp$talks$noir_umbrella$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Did anyone have a yellow umbrella, at school?';
  @override
  String get reply => '“Adrian.” The coin stops. “He used to open it in class so people would leave him alone. I thought nobody else remembered.”';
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
  String get reply => '“There hasn’t been a tram in Bluestock for a long time.” Adrian smiles. “But I like the idea of someone waiting for me in the last car.”';
}

// Path: camp.talks.noir_spool
class _Translations$camp$talks$noir_spool$en extends Translations$camp$talks$noir_spool$fr with CampTalkText {
  _Translations$camp$talks$noir_spool$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Where did your spool of red thread come from?';
  @override
  String get reply => 'Adrian closes his hand. “I found it in the grass tonight. It was already cut.”';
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
  String get reply => '“On the stage stairs, at the dress rehearsal.” Billy counts on his fingers. “Nine steps. Or thirteen. I never knew how many there were.”';
  @override
  String get note => 'Billy doesn’t know how many steps the staircase he fell down had. Adrian does.';
}

// Path: camp.talks.stage_applause
class _Translations$camp$talks$stage_applause$en extends Translations$camp$talks$stage_applause$fr with CampTalkText {
  _Translations$camp$talks$stage_applause$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Who clapped before you started?';
  @override
  String get reply => 'Billy shrugs. “A kid in the back row. The only audience at the dress rehearsal.” He looks at Adrian, then looks away.';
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
  String get reply => '“We all signed it.” Freddy frowns. “Five signatures. I remember thinking there was room left for a sixth.”';
}

// Path: camp.talks.stage_mask
class _Translations$camp$talks$stage_mask$en extends Translations$camp$talks$stage_mask$fr with CampTalkText {
  _Translations$camp$talks$stage_mask$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Who was the Mask?';
  @override
  String get reply => '“An actor who never got a part.” Michael laughs too loudly. “Every theatre has one.”';
}

// Path: camp.talks.stage_fall
class _Translations$camp$talks$stage_fall$en extends Translations$camp$talks$stage_fall$fr with CampTalkText {
  _Translations$camp$talks$stage_fall$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Did anyone see Billy fall?';
  @override
  String get reply => '“Nobody. We were all backstage.” Michael’s coin stops on his knee. “Well… almost all of us.”';
  @override
  String get note => 'Michael claims nobody saw Billy fall, then corrects himself: almost nobody.';
}

// Path: camp.talks.stage_role
class _Translations$camp$talks$stage_role$en extends Translations$camp$talks$stage_role$fr with CampTalkText {
  _Translations$camp$talks$stage_role$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Did you act in the troupe?';
  @override
  String get reply => '“I never had a part.” Adrian smiles. “But I knew all the lines. Somebody has to listen.”';
}

// Path: camp.talks.stage_coat
class _Translations$camp$talks$stage_coat$en extends Translations$camp$talks$stage_coat$fr with CampTalkText {
  _Translations$camp$talks$stage_coat$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Coat no. 6 in the cloakroom, was it yours?';
  @override
  String get reply => '“I never had a coat my size.” Adrian tugs at his too-short sleeves. “You must be mixing things up.”';
  @override
  String get note => 'Adrian denies leaving a coat in the cloakroom. Yet child’s coat no. 6 was hiding a spool of red thread.';
}

// Path: camp.talks.forest_mother
class _Translations$camp$talks$forest_mother$en extends Translations$camp$talks$forest_mother$fr with CampTalkText {
  _Translations$camp$talks$forest_mother$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Did your mother really disappear during the flood?';
  @override
  String get reply => '“She brought two children back before the water rose.” Jason pokes the fire. “Me. And another one. Nobody ever told me who.”';
  @override
  String get note => 'Jason says he doesn’t know who the second child in the boat was. Yet his own tale names him.';
}

// Path: camp.talks.forest_vest
class _Translations$camp$talks$forest_vest$en extends Translations$camp$talks$forest_vest$fr with CampTalkText {
  _Translations$camp$talks$forest_vest$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'The little vest on the jetty, whose was it?';
  @override
  String get reply => '“Mine.” Jason hesitates. “No. Mine was orange. That one was yellow, like an umbrella.”';
  @override
  String get note => 'Jason remembers a second vest, yellow “like an umbrella.”';
}

// Path: camp.talks.forest_flood
class _Translations$camp$talks$forest_flood$en extends Translations$camp$talks$forest_flood$fr with CampTalkText {
  _Translations$camp$talks$forest_flood$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Were you at the lake the year of the flood?';
  @override
  String get reply => '“We were all there. Five kids on the jetty, watching the water rise.” Freddy thinks. “Or six. I don’t remember.”';
}

// Path: camp.talks.forest_fish
class _Translations$camp$talks$forest_fish$en extends Translations$camp$talks$forest_fish$fr with CampTalkText {
  _Translations$camp$talks$forest_fish$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Who carved fish on the trees?';
  @override
  String get reply => '“None of us.” Billy smiles. “Well, Adrian drew them everywhere. He said they were the only ones who never talked.”';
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
  String get reply => '“I don’t like water.” Adrian looks at the lake. “She kept me once. After that, nobody did.”';
}

// Path: camp.talks.forest_seedling
class _Translations$camp$talks$forest_seedling$en extends Translations$camp$talks$forest_seedling$fr with CampTalkText {
  _Translations$camp$talks$forest_seedling$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'The child-shaped seedlings, at the nursery…';
  @override
  String get reply => '“Pretty, isn’t it?” Adrian doesn’t blink. “Someone wanted to be remembered. Plants, at least, do end up growing.”';
  @override
  String get note => 'Adrian knows about the seedling silhouette at the nursery, even though it isn’t his story.';
}

// Path: camp.talks.circus_emile
class _Translations$camp$talks$circus_emile$en extends Translations$camp$talks$circus_emile$fr with CampTalkText {
  _Translations$camp$talks$circus_emile$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Did Émile really exist?';
  @override
  String get reply => '“He did the parade, the summer the circus stopped at the lake.” Michael rolls his coin. “He taught me this trick. He said you always keep a coin for the one who didn’t pay.”';
}

// Path: camp.talks.circus_wagon
class _Translations$camp$talks$circus_wagon$en extends Translations$camp$talks$circus_wagon$fr with CampTalkText {
  _Translations$camp$talks$circus_wagon$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Who slept in the last wagon?';
  @override
  String get reply => 'Michael stops playing with his coin. “Nobody.” Then, lower: “Émile hid a kid from the camp in there. A kid nobody ever came to pick up.”';
  @override
  String get note => 'Michael first says nobody slept in the last wagon, then talks about a kid from the camp nobody came to pick up.';
}

// Path: camp.talks.circus_smile
class _Translations$camp$talks$circus_smile$en extends Translations$camp$talks$circus_smile$fr with CampTalkText {
  _Translations$camp$talks$circus_smile$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Is Michael smiling in every photo?';
  @override
  String get reply => '“In all the ones from camp.” Freddy thinks. “Except one, where he’s looking at someone out of frame.”';
}

// Path: camp.talks.circus_umbrella
class _Translations$camp$talks$circus_umbrella$en extends Translations$camp$talks$circus_umbrella$fr with CampTalkText {
  _Translations$camp$talks$circus_umbrella$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Another yellow umbrella, under the big top…';
  @override
  String get reply => 'Freddy goes pale. “In Michael’s story too?” He looks around for Adrian. “I didn’t put one in mine.”';
  @override
  String get note => 'Freddy insists he didn’t put a yellow umbrella in his tale. Yet there was one in his office.';
}

// Path: camp.talks.circus_circus
class _Translations$camp$talks$circus_circus$en extends Translations$camp$talks$circus_circus$fr with CampTalkText {
  _Translations$camp$talks$circus_circus$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'Did you go and see Émile’s circus?';
  @override
  String get reply => '“Once. I cried through the whole clown act.” Billy smiles. “The only one who didn’t laugh at me was a boy sitting next to me.”';
}

// Path: camp.talks.circus_puppet
class _Translations$camp$talks$circus_puppet$en extends Translations$camp$talks$circus_puppet$fr with CampTalkText {
  _Translations$camp$talks$circus_puppet$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get ask => 'The puppet at the ticket booth talked on its own.';
  @override
  String get reply => '“Like the Mask.” Billy shivers. “The one who never speaks always ends up borrowing someone’s voice.”';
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
  String get reply => '“Because someone else was laughing in his place.” Jason stares at the fire. “Like a voice on the radio.”';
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
  String get opening =>
      'Michael rolls a coin across his knuckles. “A clown taught me that. What he did best was give change to someone who hadn’t paid anything.” The coin drops into the grass. You pick it up out of the sawdust.\n\nIn his story, you are Michael, hired as the little Auguste in a travelling circus. The troupe’s great clown smiles on every poster, and nobody has ever seen his real face. Tonight, the ring is deserted, the ringmaster’s caravan is empty, and someone is laughing inside the props trunk.\n\nFind out what that smile is hiding.';
  @override
  String get ending =>
      'The last mask falls. The clown has your face, on a sad day. You give him back his real nose. The laughter goes on, even when the big top folds up over you like a music box.\n\nMichael’s coin has landed on its edge between two stones. Adrian picks it up before you can. In his palm, it casts no shadow.';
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
  };
  @override
  Map<String, WitnessText> get witnesses => {
    'final': _Translations$stories$circus$witnesses$final$en._(_root),
    'photographer': _Translations$stories$circus$witnesses$photographer$en._(_root),
    'tailor': _Translations$stories$circus$witnesses$tailor$en._(_root),
  };
  @override
  Map<String, PuzzleText> get puzzles => {
    'till': _Translations$stories$circus$puzzles$till$en._(_root),
    'rehearse': _Translations$stories$circus$puzzles$rehearse$en._(_root),
    'box': _Translations$stories$circus$puzzles$box$en._(_root),
    'final': _Translations$stories$circus$puzzles$final$en._(_root),
    'photographer': _Translations$stories$circus$puzzles$photographer$en._(_root),
    'convoy': _Translations$stories$circus$puzzles$convoy$en._(_root),
    'song': _Translations$stories$circus$puzzles$song$en._(_root),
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
    'hangingSou': 'At the end of the blue thread, the sou becomes the counterweight of a tiny pendulum.',
    'viewer': 'The glass fits into the rim of the cardboard. Through the eyepiece, your thumb looks huge when you pass it in front of the slit.',
    'loadedViewer': 'The strip slides into the slit. Against the light, you make out Émile’s hands on three frames in a row.',
    'emilePortrait': 'The print slides into the frame as if it had been made to measure. Émile, frowning, is finally looking at the lens. It’s the right one.',
  };
  @override
  Map<String, String> get objectives => {
    'till': 'Find the artists’ fare.',
    'rehearse': 'Place the artists for the rehearsal.',
    'box': 'Make the punched card play.',
    'name': 'Find the great clown’s name.',
    'photographer': 'Identify how the posters were retouched.',
    'convoy': 'Understand what was in the organ crate.',
    'wagons': 'Rebuild the convoy’s journey.',
    'restore': 'Print the photo Émile wanted to keep.',
    'gift': 'Give Émile back the photo he was asking for.',
    'final': 'Put the three reflections back in their places.',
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
      'Freddy, Billy, Jason and Michael are no longer breathing. Next to the receiver, Adrian holds the five pages of his notebook. On the last one, you read your name. The ink is still wet.\n\n“If you tell the story all the way to the end, I can go home with you.” The voice comes from the radio, not from the boy. Beyond the pines, the headlights of the first bus slide between the trunks.';
  @override
  String get ending => 'You sit down right behind the driver. “Yes, leave it on, please.” He flips the little switch above the windscreen. On your sleeve, a raindrop stain is starting to dry.';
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
  };
  @override
  Map<String, WitnessText> get witnesses => {
    'driver': _Translations$stories$dawn$witnesses$driver$en._(_root),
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
    'litTorch': 'The beam shines through the paper like Freddy’s lamp.',
  };
  @override
  Map<String, String> get objectives => {
    'page': 'Decipher the page left by the ashes.',
    'play': 'Find the right lighting.',
    'cross': 'Cross the woods.',
    'wheel': 'Open Michael’s caravan.',
    'radio': 'Hear a voice from outside the camp.',
    'exit': 'Get the rescue headset.',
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
      'Jason listens to the trees for a moment. “My mother marked the trails. When she came home late, we said she’d taken the long way. There never was a long way.”\n\nIn his story, you are Jason, son of the Bluestock forest ranger. On the night of a flood, your mother went out to survey the trail map and never came back. Since then, a hooded figure has prowled among the trees: the Shadow.\n\nAt the foot of the trail, her shoes are waiting for you, neatly lined up and dry. On the other side of the river, a voice that sounds like hers is calling the dog from your childhood. Follow her markers to her.';
  @override
  String get ending =>
      'At the last birch, you find your mother. She hasn’t aged. You reach for her sleeve and your hand passes through it. From the far bank, a child wearing your shoes shouts “Mum!” The Shadow pulls its hood down over you both.\n\nJason puts another log on the fire. The wind smells of silt. Someone has drawn the trail’s three markers on Adrian’s bag, in the right order.';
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
  };
  @override
  Map<String, WitnessText> get witnesses => {
    'final': _Translations$stories$forest$witnesses$final$en._(_root),
    'ferry': _Translations$stories$forest$witnesses$ferry$en._(_root),
  };
  @override
  Map<String, PuzzleText> get puzzles => {
    'cross': _Translations$stories$forest$puzzles$cross$en._(_root),
    'bearings': _Translations$stories$forest$puzzles$bearings$en._(_root),
    'final': _Translations$stories$forest$puzzles$final$en._(_root),
    'ferry': _Translations$stories$forest$puzzles$ferry$en._(_root),
    'passenger': _Translations$stories$forest$puzzles$passenger$en._(_root),
    'level': _Translations$stories$forest$puzzles$level$en._(_root),
    'plant': _Translations$stories$forest$puzzles$plant$en._(_root),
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
    'strappedCompass': 'The ribbon holds the lid shut. For the first time, the needle stops trembling.',
    'strappedClapper': 'You thread the strap through the clapper’s ring and tighten your mother’s knot. The brass knocks against your palm. Somewhere in the woods, something turns its head.',
  };
  @override
  Map<String, String> get objectives => {
    'drawer': 'Orient the map at the ranger post.',
    'cross': 'Cross the ford in the ranger’s footsteps.',
    'call': 'Drive off the false voice.',
    'ferry': 'Find the witness of the flood.',
    'passenger': 'Give the second child in the boat back his name.',
    'level': 'Work out the height of the lake.',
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
      'Freddy hands you his hat. A drop hangs from the brim, though it hasn’t rained at the lake for weeks. “Here. It’ll suit you better than me.”\n\nIn his story, you become Freddy, a detective in a city where it never stops raining. Rose, the neighbourhood photographer, has been killed in Elm Alley. Two policemen are guarding the scene: a lieutenant in a hurry to leave, and Officer Blanc, whom you’ve known forever. It’s up to you to work out what happened.\n\n“Rose always kept a tram ticket in her pocket. Even on the days she walked.” Under the brim of the felt hat, you spot the ticket stuck in the gutter.';
  @override
  String get ending =>
      'Blanc pins his badge back on. “Now, look carefully at who’s taking the picture.” In the viewfinder, you see yourself, lying under the umbrella. The flash wipes out the street.\n\nAt the camp, Freddy takes his hat back. A trickle of water runs down his cheek. Adrian turns a spool of red thread between his fingers. “You forgot the sound it made,” he says. Freddy stops smiling.';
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
  };
  @override
  Map<String, WitnessText> get witnesses => {
    'blanc': _Translations$stories$noir$witnesses$blanc$en._(_root),
    'lieutenant': _Translations$stories$noir$witnesses$lieutenant$en._(_root),
    'rose': _Translations$stories$noir$witnesses$rose$en._(_root),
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
    'litTorch': 'The light holds. The beam cuts a sharp circle on the wall.',
    'wholeClassPhoto': 'The little face is back in its place, on the far right. Six children now. The sixth has a side parting and is looking away, like the boy on the tram.',
  };
  @override
  Map<String, String> get objectives => {
    'phone': 'Identify the right tram stop for the lieutenant.',
    'door': 'Open Rose’s bedroom.',
    'foot': 'Read the trail the daylight erases.',
    'breaker': 'Get the power back on the landing.',
    'badge': 'Identify the owner of the uniform.',
    'threshold': 'Reach the depot, the day before the crime.',
    'bath': 'Develop Rose’s plate.',
    'dispatch': 'Restore the last stop.',
    'camera': 'Frame the boy in the view camera.',
    'restore': 'Bring the boy back into the photograph.',
    'alibi': 'Catch Blanc out on his version.',
    'show': 'Confront Blanc with the evidence.',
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
      'Adrian doesn’t look at anyone when he begins. “Which of you knows what your own voice sounds like when you’re asleep?” A crackle runs through the embers.\n\nThis time, nobody lends you their part. In Adrian’s story, you’re on the last night watch at Radio Bluestock, the lake station. The station goes off air at midnight, but the clock has read one minute to midnight for almost an hour. On the return line, a boy asks to tell one last story. His voice has your breathing.\n\nFind out who that boy is, and why nobody ever let him speak.';
  @override
  String get ending =>
      'The child answers from the headset lying on the table. “Thank you for lending me your place.” Your voice goes on announcing the weather at the very hour the lake rises above the windows.\n\nAdrian falls silent. The fire goes out. When a branch cracks and the light comes back, four bodies are lying on the moss. Adrian stays standing, his finger on the transmit button. “I’m the one who made them be quiet. I wanted, just once, for someone to listen to me all the way to the end.” He lets go of the button. From the radio, his voice carries on and asks who will tell the sixth story.';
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
  };
  @override
  Map<String, WitnessText> get witnesses => {
    'engineer': _Translations$stories$radio$witnesses$engineer$en._(_root),
  };
  @override
  Map<String, PuzzleText> get puzzles => {
    'switch': _Translations$stories$radio$puzzles$switch$en._(_root),
    'cabinet': _Translations$stories$radio$puzzles$cabinet$en._(_root),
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
    'lakeReel': 'The pencil line passes between the flanges of the reel. The voice can be played on a tape recorder.',
    'patchCord': 'The adapter snaps onto one of the plugs. You now have a small plug at one end of the cord and a big one at the other.',
    'watchHeadset': 'You strip the cord and clamp the plug onto it. In the ear pads, a hiss is already coming through, like a held breath.',
  };
  @override
  Map<String, String> get objectives => {
    'switch': 'Make the closing call round.',
    'deck': 'Put the lake tape back together.',
    'tune': 'Tune the three watch knobs.',
    'engineer': 'Understand where the sixth voice comes from.',
    'curfew': 'Understand why Adrian never spoke on air.',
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
      'Billy pulls a splinter out of the bench. “At twelve, I could cry on cue. One night, someone clapped before I even started.” He claps his hands twice. The sound of the lake turns into the rustle of programmes.\n\nIn his story, you are Billy, understudy for the part of the Moon in an old theatre. Lise, who played the Moon, vanished on opening night, just before her entrance. Since then, people say a masked spectator steals the parts of the actors he chooses. Tonight, the house is empty, and he’s already bowing from the back row.\n\nFind out what happened to Lise before the Mask takes your place.';
  @override
  String get ending =>
      'The mask bows to you. On the other side of the curtain, a packed house rises. You want to step down and take your bow. Your shoes are painted on the boards. When the curtain falls, the painter erases your silhouette.\n\nBilly stays standing at the edge of the fire. “Where were you all when I broke my leg?” Freddy remembers the cast. Adrian remembers the number of steps. Billy had never told him.';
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
  };
  @override
  Map<String, WitnessText> get witnesses => {
    'voice': _Translations$stories$stage$witnesses$voice$en._(_root),
    'final': _Translations$stories$stage$witnesses$final$en._(_root),
    'seam': _Translations$stories$stage$witnesses$seam$en._(_root),
  };
  @override
  Map<String, PuzzleText> get puzzles => {
    'bell': _Translations$stories$stage$puzzles$bell$en._(_root),
    'score': _Translations$stories$stage$puzzles$score$en._(_root),
    'practice': _Translations$stories$stage$puzzles$practice$en._(_root),
    'final': _Translations$stories$stage$puzzles$final$en._(_root),
    'model': _Translations$stories$stage$puzzles$model$en._(_root),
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
    'wholeTicket': 'The torn fibres line up. The stage manager’s name runs across the join.',
    'magnetOnLace': 'You knot the lace through the magnet’s ring. It hangs from the end of the cord without twisting.',
    'liseBouquet': 'You slip the card under the ribbon. “For Lise, who never got her bow.” Five signatures from the troupe, and a sixth, rubbed out.',
  };
  @override
  Map<String, String> get objectives => {
    'bell': 'Announce the three entrances of the show.',
    'lift': 'Reach the fly gallery with the understudy’s ticket.',
    'practice': 'Black out the stage.',
    'piano': 'Silence the applause.',
    'model': 'Find the hidden door in the model.',
    'coat': 'Find the coat’s linings.',
    'testimony': 'Confront the box-office woman with the seamstress’s statement.',
    'cue': 'Replay the sounds of the disappearance.',
    'restore': 'Give Lise back her entrance.',
    'tribute': 'Give Lise the bow that was stolen from her.',
    'final': 'Give the Mask its light.',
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
  String get description => 'Blue bulbs line the till. In the booth, a puppet moves its lips at the same time as you.';
}

// Path: stories.circus.rooms.caravan
class _Translations$stories$circus$rooms$caravan$en extends Translations$stories$circus$rooms$caravan$fr with RoomText {
  _Translations$stories$circus$rooms$caravan$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Clown’s caravan';
  @override
  String get description => 'Painted smiles are drying on the mirror. In his dressing room, the clown always made up with his back turned.';
}

// Path: stories.circus.rooms.ring
class _Translations$stories$circus$rooms$ring$en extends Translations$stories$circus$rooms$ring$fr with RoomText {
  _Translations$stories$circus$rooms$ring$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Ring of three stools';
  @override
  String get description => 'The sawdust turns slowly with the ring. A pendulum draws circles above three stools.';
}

// Path: stories.circus.rooms.workshop
class _Translations$stories$circus$rooms$workshop$en extends Translations$stories$circus$rooms$workshop$fr with RoomText {
  _Translations$stories$circus$rooms$workshop$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Automaton workshop';
  @override
  String get description => 'A music box turns on a workbench. Its cylinder stops every time you breathe out.';
}

// Path: stories.circus.rooms.mirrors
class _Translations$stories$circus$rooms$mirrors$en extends Translations$stories$circus$rooms$mirrors$fr with RoomText {
  _Translations$stories$circus$rooms$mirrors$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Hall of mirrors';
  @override
  String get description => 'Empty frames reflect footsteps. The only real mirror sends movements back the other way.';
}

// Path: stories.circus.rooms.lastLaugh
class _Translations$stories$circus$rooms$lastLaugh$en extends Translations$stories$circus$rooms$lastLaugh$fr with RoomText {
  _Translations$stories$circus$rooms$lastLaugh$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Circle of the last laugh';
  @override
  String get description => 'The clown bows to three empty chairs, one after another. They answer him with a creak.';
}

// Path: stories.circus.rooms.photoTent
class _Translations$stories$circus$rooms$photoTent$en extends Translations$stories$circus$rooms$photoTent$fr with RoomText {
  _Translations$stories$circus$rooms$photoTent$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Photographer’s tent';
  @override
  String get description => 'The photographer always wears an empty box around his neck. On his stool, a clown’s jacket waits for its owner.';
}

// Path: stories.circus.rooms.organ
class _Translations$stories$circus$rooms$organ$en extends Translations$stories$circus$rooms$organ$fr with RoomText {
  _Translations$stories$circus$rooms$organ$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Parade organ';
  @override
  String get description => 'The brass pipes reflect the unlit garlands. In the bellows, a cat has left paw prints.';
}

// Path: stories.circus.rooms.tailor
class _Translations$stories$circus$rooms$tailor$en extends Translations$stories$circus$rooms$tailor$fr with RoomText {
  _Translations$stories$circus$rooms$tailor$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Tailor’s stall';
  @override
  String get description => 'Three remnants hang in the window. A square of blue lining serves as a tablecloth for two tiny chipped plates.';
}

// Path: stories.circus.rooms.railway
class _Translations$stories$circus$rooms$railway$en extends Translations$stories$circus$rooms$railway$fr with RoomText {
  _Translations$stories$circus$rooms$railway$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Terminus miniature train';
  @override
  String get description => 'Each wagon carries the set of one act. The last one has been left open, as if its occupant meant to hurry back.';
}

// Path: stories.circus.discoveries.poster
class _Translations$stories$circus$discoveries$poster$en extends Translations$stories$circus$discoveries$poster$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$poster$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The faded programme';
  @override
  String get text => 'Ticket prices are shown as symbols. A star is worth three sous, a moon two, a sun five. The artists’ entrance costs exactly two moons and a star.';
}

// Path: stories.circus.discoveries.coin
class _Translations$stories$circus$discoveries$coin$en extends Translations$stories$circus$discoveries$coin$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$coin$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The holed coin';
  @override
  String get text => 'An old sou with a hole in it was hidden under the till. Children used to run a thread through it to make it dance.';
}

// Path: stories.circus.discoveries.till
class _Translations$stories$circus$discoveries$till$en extends Translations$stories$circus$discoveries$till$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$till$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The artists’ till';
  @override
  String get text => 'A spring releases the door to the ring. The puppet whispers “Stay after the last show.”';
  @override
  String get hint => 'Add up the seats drawn on the programme.';
}

// Path: stories.circus.discoveries.puppet
class _Translations$stories$circus$discoveries$puppet$en extends Translations$stories$circus$discoveries$puppet$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$puppet$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The box-office puppet';
  @override
  String get text => 'When you fall silent, the puppet keeps moving its lips. You listen closely. It’s the voice of a boy repeating “My turn, my turn” without anyone ever letting him speak.';
}

// Path: stories.circus.discoveries.thread
class _Translations$stories$circus$discoveries$thread$en extends Translations$stories$circus$discoveries$thread$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$thread$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The puppet thread';
  @override
  String get text => 'A length of blue thread has unwound across the rug. It’s weighted at one end only.';
}

// Path: stories.circus.discoveries.diary
class _Translations$stories$circus$discoveries$diary$en extends Translations$stories$circus$discoveries$diary$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$diary$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The back of the mirror';
  @override
  String get text =>
      '“Let me have one photo where I’m sulking. Just one.” On every print, the artist’s smile has been added with a brush. Behind the prints, you unhook a black cardboard sleeve. A slit runs across it just above the bottom.';
}

// Path: stories.circus.discoveries.photo
class _Translations$stories$circus$discoveries$photo$en extends Translations$stories$circus$discoveries$photo$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$photo$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The box on the floor';
  @override
  String get text => 'The sou hanging from your thread drops into the slit. The false bottom releases an untouched portrait. In it, the clown is reading the newspaper with a frown.';
  @override
  String get hint => 'The slit is just wide enough for your sou.';
}

// Path: stories.circus.discoveries.palette
class _Translations$stories$circus$discoveries$palette$en extends Translations$stories$circus$discoveries$palette$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$palette$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The greasepaint tins';
  @override
  String get text => 'The lids name the three make-ups. Moon has a tear, Sun a crown and Rain a spiral.';
}

// Path: stories.circus.discoveries.frame
class _Translations$stories$circus$discoveries$frame$en extends Translations$stories$circus$discoveries$frame$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$frame$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The gilt frame';
  @override
  String get text => 'A small, empty gilt frame hangs by the mirror. On the back, Émile has written: “For the right one.” You take it down.';
}

// Path: stories.circus.discoveries.pendulum
class _Translations$stories$circus$discoveries$pendulum$en extends Translations$stories$circus$discoveries$pendulum$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$pendulum$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The little pendulum';
  @override
  String get text => 'The hanging sou steadies the carousel’s pendulum. The stools start to turn.';
  @override
  String get hint => 'The old sou has a hole the width of the thread from the caravan.';
}

// Path: stories.circus.discoveries.stools
class _Translations$stories$circus$discoveries$stools$en extends Translations$stories$circus$discoveries$stools$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$stools$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The seating refrain';
  @override
  String get text => 'The drum shows three seats from left to right. “The crown takes the first bow, the spiral the second, the tear the last.”';
}

// Path: stories.circus.discoveries.rehearse
class _Translations$stories$circus$discoveries$rehearse$en extends Translations$stories$circus$discoveries$rehearse$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$rehearse$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Carousel rehearsal';
  @override
  String get text => 'The three performers are in place. A trapdoor opens onto the automaton workshop.';
  @override
  String get hint => 'Compare the drum’s refrain with the names on the greasepaint tins.';
}

// Path: stories.circus.discoveries.umbrella
class _Translations$stories$circus$discoveries$umbrella$en extends Translations$stories$circus$discoveries$umbrella$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$umbrella$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Against the props trunk';
  @override
  String get text => 'A yellow, child-sized umbrella is folded against the trunk. It’s not a clown’s prop. The handle is polished from being gripped so hard.';
}

// Path: stories.circus.discoveries.strip
class _Translations$stories$circus$discoveries$strip$en extends Translations$stories$circus$discoveries$strip$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$strip$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The punched strip';
  @override
  String get text => 'Under the crank, four holes are marked with a drawing. A tear, a tear, a spiral, a crown. The card is read from the notch on the left.';
}

// Path: stories.circus.discoveries.box
class _Translations$stories$circus$discoveries$box$en extends Translations$stories$circus$discoveries$box$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$box$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Wind the box';
  @override
  String get text => 'The little orchestra plays its lullaby. In the hall of mirrors, the great clown’s reflection leaves its frame.';
  @override
  String get hint => 'The lids of the greasepaint tins say which artist wears each drawing.';
}

// Path: stories.circus.discoveries.nose
class _Translations$stories$circus$discoveries$nose$en extends Translations$stories$circus$discoveries$nose$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$nose$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The cork nose';
  @override
  String get text => 'A red nose bears tooth marks. Inside, a label gives the clown’s real name. Émile.';
}

// Path: stories.circus.discoveries.threshold
class _Translations$stories$circus$discoveries$threshold$en extends Translations$stories$circus$discoveries$threshold$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$threshold$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The drawn wagon';
  @override
  String get text =>
      'At the end of the punched card, the drawing of a tent has been gone over in blue ink. The ink still smells of the camp’s laundry soap. A canvas at the back of the workshop parts onto the showmen’s yard.';
  @override
  String get hint => 'Read the marks on the punched strip.';
}

// Path: stories.circus.discoveries.glass
class _Translations$stories$circus$discoveries$glass$en extends Translations$stories$circus$discoveries$glass$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$glass$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The three reflections';
  @override
  String get text => 'In the last mirror, from left to right, you read Sun, Moon, Rain. On the other side of the glass, they’ll be in the reverse order.';
}

// Path: stories.circus.discoveries.name
class _Translations$stories$circus$discoveries$name$en extends Translations$stories$circus$discoveries$name$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$name$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Call Émile';
  @override
  String get text => 'When you say the name written in the nose, a man’s voice answers “I’m finishing my act.” The big top opens.';
  @override
  String get hint => 'Émile kept his first prop in his workshop.';
}

// Path: stories.circus.discoveries.final
class _Translations$stories$circus$discoveries$final$en extends Translations$stories$circus$discoveries$final$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$final$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Turn the ring';
  @override
  String get text => 'The masks turn the right way. Behind the last one, someone finally stops laughing.';
  @override
  String get hint => 'The mirror in the hall reverses the places.';
}

// Path: stories.circus.discoveries.gift
class _Translations$stories$circus$discoveries$gift$en extends Translations$stories$circus$discoveries$gift$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$gift$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Set down the portrait';
  @override
  String get text =>
      'You set the portrait on the first chair. Émile stops bowing. He looks for a long time at the frowning man under the glass. “That’s the right one,” he says. Then he picks up his balls again, without smiling.';
  @override
  String get hint => 'Émile bows to empty chairs. He’s missing a photo of himself, in a frame made for it.';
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
      'The ringmaster had the smiles repainted after printing. The photographer entrusts you with the round lens he keeps in a chamois. Émile had taken the rest to his caravan. His negative, though, travelled in the organ crate.';
}

// Path: stories.circus.discoveries.ticket
class _Translations$stories$circus$discoveries$ticket$en extends Translations$stories$circus$discoveries$ticket$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$ticket$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The loading slips';
  @override
  String get text =>
      'The blue wagon carried the fabric. The yellow wagon carried the wood. The red wagon was kept for the music. The train’s wheels stop in front of the wagons in the reverse order of departure.';
}

// Path: stories.circus.discoveries.pipes
class _Translations$stories$circus$discoveries$pipes$en extends Translations$stories$circus$discoveries$pipes$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$pipes$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The brass rings';
  @override
  String get text => 'The long pipe sings low, the short one sings high. The middle pipe wears a moon-shaped ring. The opening melody goes down through the three pipes, then back up a single step.';
}

// Path: stories.circus.discoveries.song
class _Translations$stories$circus$discoveries$song$en extends Translations$stories$circus$discoveries$song$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$song$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Play the convoy’s departure';
  @override
  String get text => 'The bellows fold and release a hinged box. In the tailor’s slip, folded in four, you find a strip of negative. The figures are as small as ants.';
  @override
  String get hint => 'The pipes’ register and the direction of the melody can be read on the rings.';
}

// Path: stories.circus.discoveries.silks
class _Translations$stories$circus$discoveries$silks$en extends Translations$stories$circus$discoveries$silks$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$silks$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The departure remnants';
  @override
  String get text => 'The tailor records the convoy’s departures in loading order. That morning, the organ crate left first, then the costume racks, then the wooden bleachers.';
}

// Path: stories.circus.discoveries.wagons
class _Translations$stories$circus$discoveries$wagons$en extends Translations$stories$circus$discoveries$wagons$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$wagons$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Rebuild the convoy';
  @override
  String get text => 'The pennants rise to the top of the canvas. The model of the little train starts up at the back of the stall.';
  @override
  String get hint => 'Match each load to the colour of its slip, then reverse the departure to find the arrival.';
}

// Path: stories.circus.discoveries.tailor
class _Translations$stories$circus$discoveries$tailor$en extends Translations$stories$circus$discoveries$tailor$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$tailor$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Talk to the tailor';
  @override
  String get text => '“From heaviest to lightest. Load the bleachers before the organ, and you break the wheels.” The tailor winds his tape measure around his fingers.';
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
      'The tailor stops winding his tape measure. “A child in the organ crate… That’s why Émile didn’t want anyone helping.” He looks at the model train. “And that’s why the red wagon left open.”';
  @override
  String get hint => 'Before asking the tailor about the departure, you need to have opened the organ crate and read the loading slips.';
}

// Path: stories.circus.discoveries.restore
class _Translations$stories$circus$discoveries$restore$en extends Translations$stories$circus$discoveries$restore$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$restore$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Choose a frame on the negative';
  @override
  String get text =>
      'Under the magnifier, you recognise a child’s fingers in Émile’s hand. His other hand holds the caravan door. You make the print. On the drying paper, nobody has repainted his smile.';
  @override
  String get hint => 'The printing lamp works. You’re missing something to look at the strip up close. The photographer and Émile shared their equipment.';
}

// Path: stories.circus.discoveries.horse
class _Translations$stories$circus$discoveries$horse$en extends Translations$stories$circus$discoveries$horse$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$horse$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The folded horse';
  @override
  String get text => 'A paper horse has fallen off the train. The boy who picks it up looks like Adrian, but he’s laughing with a mouth full of sugar.';
}

// Path: stories.circus.discoveries.wagon
class _Translations$stories$circus$discoveries$wagon$en extends Translations$stories$circus$discoveries$wagon$fr with DiscoveryText {
  _Translations$stories$circus$discoveries$wagon$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The open wagon';
  @override
  String get text => 'In the last wagon, a child’s blanket, still warm, and a half-used spool of red thread. Whoever slept there left without taking anything.';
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
  String get greeting => 'Michael, watch my hands closely. As long as a ball is in the air, they think I’m smiling.';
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
  String get greeting => 'Hold the glass by the edge, Michael. Émile kept the cardboard in his caravan, but he trusted me with the lens. I hid his negative in the organ crate.';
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
  String get greeting => 'The organ first. Then the costumes. If you put the bleachers right at the back, the drawbar lifts and nobody goes anywhere.';
}

// Path: stories.circus.puzzles.till
class _Translations$stories$circus$puzzles$till$en extends Translations$stories$circus$puzzles$till$fr with PuzzleText {
  _Translations$stories$circus$puzzles$till$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Show the price of one artists’ entrance.';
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
  String get prompt => 'Turn the three masks to the left, or swap the ones in the first two places. Arrange the performers in the drum’s order.';
  @override
  List<String> get labels => [
    'Turn the turntable',
    'Swap the first two',
  ];
}

// Path: stories.circus.puzzles.box
class _Translations$stories$circus$puzzles$box$en extends Translations$stories$circus$puzzles$box$fr with PuzzleText {
  _Translations$stories$circus$puzzles$box$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Punch the card: one note per column, on the artist’s line.';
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
  String get prompt => 'Émile wants the real arrangement of the artists you saw in the mirror.';
  @override
  List<String> get labels => [
    'Turn the turntable',
    'Swap the first two',
  ];
}

// Path: stories.circus.puzzles.photographer
class _Translations$stories$circus$puzzles$photographer$en extends Translations$stories$circus$puzzles$photographer$fr with PuzzleText {
  _Translations$stories$circus$puzzles$photographer$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Tell apart what Émile did from what the publicity showed.';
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
    'The negative was taken during the fall',
  ];
  @override
  List<String> get replies => [
    '“I kept the scraps of rejected prints in it. Émile took them back to make little paper horses. One morning he gave them all away to the children.”',
    '“A painter paid by the ringmaster. He drew red crescents over the lips, even when the lips were closed. We lost faces that way.”',
    '“He waited for permission to get up. It’s hard to keep still when you’re used to falling on purpose. He only laughed once it was over.”',
  ];
}

// Path: stories.circus.puzzles.convoy
class _Translations$stories$circus$puzzles$convoy$en extends Translations$stories$circus$puzzles$convoy$fr with PuzzleText {
  _Translations$stories$circus$puzzles$convoy$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'The tailor saw the convoy leave. Compare his account with the loading slips and what the photographer knows about Émile.';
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
    '“Émile, alone. He wouldn’t let anyone help. He took forever to close the crate.”',
    '“The latch wouldn’t hold from the inside any more. Someone had jammed it with a paper horse.”',
    '“He counted the takings, not the children. Six seats sold, five kids in the bleachers.”',
  ];
}

// Path: stories.circus.puzzles.song
class _Translations$stories$circus$puzzles$song$en extends Translations$stories$circus$puzzles$song$fr with PuzzleText {
  _Translations$stories$circus$puzzles$song$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Punch the organ roll: one pipe per beat, starting with the highest.';
  @override
  List<String> get labels => [
    'Long',
    'Medium',
    'Short',
  ];
}

// Path: stories.circus.puzzles.wagons
class _Translations$stories$circus$puzzles$wagons$en extends Translations$stories$circus$puzzles$wagons$fr with PuzzleText {
  _Translations$stories$circus$puzzles$wagons$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'The convoy came back out of order. Using the siding, make up the train at the terminus in order of arrival.';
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
  String get description => 'The smell of wet wool comes from Freddy’s hat. The pockets of your coat have been turned inside out.';
}

// Path: stories.dawn.rooms.costumes
class _Translations$stories$dawn$rooms$costumes$en extends Translations$stories$dawn$rooms$costumes$fr with RoomText {
  _Translations$stories$dawn$rooms$costumes$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Costume tent';
  @override
  String get description => 'Billy’s props are here. On the ceiling, three little follow spots light the same wire.';
}

// Path: stories.dawn.rooms.trail
class _Translations$stories$dawn$rooms$trail$en extends Translations$stories$dawn$rooms$trail$fr with RoomText {
  _Translations$stories$dawn$rooms$trail$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Rangers’ trail';
  @override
  String get description => 'Behind you, the tent deflates. Even with your eyes closed, you can read the trees now.';
}

// Path: stories.dawn.rooms.mirrors
class _Translations$stories$dawn$rooms$mirrors$en extends Translations$stories$dawn$rooms$mirrors$fr with RoomText {
  _Translations$stories$dawn$rooms$mirrors$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Caravan of mirrors';
  @override
  String get description => 'On the steps, Michael’s coin is still spinning. Three masks guard the little door at the back.';
}

// Path: stories.dawn.rooms.rescue
class _Translations$stories$dawn$rooms$rescue$en extends Translations$stories$dawn$rooms$rescue$fr with RoomText {
  _Translations$stories$dawn$rooms$rescue$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Rescue post';
  @override
  String get description => 'The antenna bears the number six. Adrian speaks through every loudspeaker in the cabin. Behind his voice, you can hear the day breaking.';
}

// Path: stories.dawn.rooms.road
class _Translations$stories$dawn$rooms$road$en extends Translations$stories$dawn$rooms$road$fr with RoomText {
  _Translations$stories$dawn$rooms$road$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Morning road';
  @override
  String get description => 'The first bus heads down toward the valley.';
}

// Path: stories.dawn.discoveries.lamp
class _Translations$stories$dawn$discoveries$lamp$en extends Translations$stories$dawn$discoveries$lamp$fr with DiscoveryText {
  _Translations$stories$dawn$discoveries$lamp$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Freddy’s torch';
  @override
  String get text => 'The torch is empty, but its switch still has the red thread Rose tied to it.';
}

// Path: stories.dawn.discoveries.cell
class _Translations$stories$dawn$discoveries$cell$en extends Translations$stories$dawn$discoveries$cell$fr with DiscoveryText {
  _Translations$stories$dawn$discoveries$cell$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The pocket radio';
  @override
  String get text => 'You take the spare battery from under the receiver’s lid.';
}

// Path: stories.dawn.discoveries.page
class _Translations$stories$dawn$discoveries$page$en extends Translations$stories$dawn$discoveries$page$fr with DiscoveryText {
  _Translations$stories$dawn$discoveries$page$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Read the last page';
  @override
  String get text => 'On the back of the paper, held up to the light, Freddy left the theatre’s marks. “The centre alone reveals the way.” A chalk line leads to the tent.';
  @override
  String get hint => 'As at Rose’s, put the torch and the battery together.';
}

// Path: stories.dawn.discoveries.embers
class _Translations$stories$dawn$discoveries$embers$en extends Translations$stories$dawn$discoveries$embers$fr with DiscoveryText {
  _Translations$stories$dawn$discoveries$embers$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Listen to the embers';
  @override
  String get text => 'Something repeats Adrian’s sentence between two crackles. With each repetition, a word goes missing.';
}

// Path: stories.dawn.discoveries.play
class _Translations$stories$dawn$discoveries$play$en extends Translations$stories$dawn$discoveries$play$fr with DiscoveryText {
  _Translations$stories$dawn$discoveries$play$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Give the light';
  @override
  String get text => 'The wires now cast only one shadow. It points toward Jason’s trail.';
  @override
  String get hint => 'Freddy’s page asks for a single lamp lit in the centre.';
}

// Path: stories.dawn.discoveries.map
class _Translations$stories$dawn$discoveries$map$en extends Translations$stories$dawn$discoveries$map$fr with DiscoveryText {
  _Translations$stories$dawn$discoveries$map$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The coat lining';
  @override
  String get text => 'Jason has sewn a route into the lining. First the alder A, then the birch B. The cedar C fell in the night.';
}

// Path: stories.dawn.discoveries.cross
class _Translations$stories$dawn$discoveries$cross$en extends Translations$stories$dawn$discoveries$cross$fr with DiscoveryText {
  _Translations$stories$dawn$discoveries$cross$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Follow the markers';
  @override
  String get text => 'You leave the circle of trees. At the end of the path stands the camp’s old caravan.';
  @override
  String get hint => 'Jason sewed the route into the coat in the tent.';
}

// Path: stories.dawn.discoveries.reflection
class _Translations$stories$dawn$discoveries$reflection$en extends Translations$stories$dawn$discoveries$reflection$fr with DiscoveryText {
  _Translations$stories$dawn$discoveries$reflection$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The masks in the window';
  @override
  String get text => 'The window reflects, in order, the Moon, the Rain, the Sun. Michael draws in the condensation on the glass, on the side where you can’t put your hand.';
}

// Path: stories.dawn.discoveries.wheel
class _Translations$stories$dawn$discoveries$wheel$en extends Translations$stories$dawn$discoveries$wheel$fr with DiscoveryText {
  _Translations$stories$dawn$discoveries$wheel$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Turn the three masks';
  @override
  String get text => 'The door opens onto a passage to a ranger’s cabin. The coin finally falls on its smooth side.';
  @override
  String get hint => 'Rebuild the real order, read the other way round from the mirror.';
}

// Path: stories.dawn.discoveries.label
class _Translations$stories$dawn$discoveries$label$en extends Translations$stories$dawn$discoveries$label$fr with DiscoveryText {
  _Translations$stories$dawn$discoveries$label$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The dawn calls';
  @override
  String get text => 'On the card, the operator has written: “The midnight tests are still running on two lines. Before sending anyone out on the road, ask what’s passing in front of the window.”';
}

// Path: stories.dawn.discoveries.radio
class _Translations$stories$dawn$discoveries$radio$en extends Translations$stories$dawn$discoveries$radio$fr with DiscoveryText {
  _Translations$stories$dawn$discoveries$radio$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Call the ranger post';
  @override
  String get text => '“I’ve got your reflection in my window,” says the operator. She turns on the post’s lamp. “Keep the line open. The road is behind you.”';
  @override
  String get hint => 'Read the instructions pinned to the wall. Only one line can answer you live.';
}

// Path: stories.dawn.discoveries.exit
class _Translations$stories$dawn$discoveries$exit$en extends Translations$stories$dawn$discoveries$exit$fr with DiscoveryText {
  _Translations$stories$dawn$discoveries$exit$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Take down the headset';
  @override
  String get text => 'You take down the headset. Between Adrian’s voice and the operator’s, you can finally choose which one you’ll follow.';
  @override
  String get hint => 'Find the ranger line before taking down the headset.';
}

// Path: stories.dawn.discoveries.driver
class _Translations$stories$dawn$discoveries$driver$en extends Translations$stories$dawn$discoveries$driver$fr with DiscoveryText {
  _Translations$stories$dawn$discoveries$driver$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Talk to the driver';
  @override
  String get text => 'The driver keeps his foot on the brake. “Get in. Want me to leave the light on?”';
}

// Path: stories.dawn.discoveries.bus
class _Translations$stories$dawn$discoveries$bus$en extends Translations$stories$dawn$discoveries$bus$fr with DiscoveryText {
  _Translations$stories$dawn$discoveries$bus$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Get on the bus';
  @override
  String get text => 'The door closes. You’ve left Bluestock.';
  @override
  String get hint => 'The driver is waiting by the stop.';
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
  String get greeting => 'Get in. The next one isn’t for an hour. Want me to leave the light on?';
}

// Path: stories.dawn.puzzles.play
class _Translations$stories$dawn$puzzles$play$en extends Translations$stories$dawn$puzzles$play$fr with PuzzleText {
  _Translations$stories$dawn$puzzles$play$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Bring back the Moon’s last lighting. Each key also flips its neighbours.';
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
  String get prompt => 'Go past the two trees from the coat and reach the exit.';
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
  String get prompt => 'Turn the masks to open Michael’s passage.';
  @override
  List<String> get labels => [
    'Turn the turntable',
    'Swap the first two',
  ];
}

// Path: stories.dawn.puzzles.radio
class _Translations$stories$dawn$puzzles$radio$en extends Translations$stories$dawn$puzzles$radio$fr with PuzzleText {
  _Translations$stories$dawn$puzzles$radio$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Two lines are replaying the midnight tests. Question the stations, then keep open the line that can see the road this morning.';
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
    '“Midnight on the dot. Quay test.” Something falls to the floor. When you call back, you hear it fall at the same point in the sentence.',
    '“Hang on, I’ve got headlights in my eyes… There. The bus just took the bend under my window.”',
    '“Night test, studio two. One, two…” A tape flaps against its reel, then the voice starts over from the first word.',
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
  String get description => 'At a child’s height, the sign bears a fish-shaped scratch. Lower down, the rain has washed the chalk away.';
}

// Path: stories.forest.rooms.cabin
class _Translations$stories$forest$rooms$cabin$en extends Translations$stories$forest$rooms$cabin$fr with RoomText {
  _Translations$stories$forest$rooms$cabin$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Ranger’s cabin';
  @override
  String get description => 'The stove is cold. A sweater, still damp, hangs from a hook just above the logbook.';
}

// Path: stories.forest.rooms.ford
class _Translations$stories$forest$rooms$ford$en extends Translations$stories$forest$rooms$ford$fr with RoomText {
  _Translations$stories$forest$rooms$ford$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Alder ford';
  @override
  String get description => 'A footbridge hangs above the water. The stones trace a second crossing, just beneath the surface.';
}

// Path: stories.forest.rooms.grove
class _Translations$stories$forest$rooms$grove$en extends Translations$stories$forest$rooms$grove$fr with RoomText {
  _Translations$stories$forest$rooms$grove$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Birch circle';
  @override
  String get description => 'The trees bear marks at three heights. In the evening, every shadow but one points toward the water.';
}

// Path: stories.forest.rooms.lookout
class _Translations$stories$forest$rooms$lookout$en extends Translations$stories$forest$rooms$lookout$fr with RoomText {
  _Translations$stories$forest$rooms$lookout$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Ranger lookout';
  @override
  String get description => 'A telescope is trained on the clearing. In its glass, the night looks like a pool of ink.';
}

// Path: stories.forest.rooms.hollowYew
class _Translations$stories$forest$rooms$hollowYew$en extends Translations$stories$forest$rooms$hollowYew$fr with RoomText {
  _Translations$stories$forest$rooms$hollowYew$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Hollow yew';
  @override
  String get description => 'The tree has grown around a ranger’s bell. Between the roots, pieces of trail meet up.';
}

// Path: stories.forest.rooms.quay
class _Translations$stories$forest$rooms$quay$en extends Translations$stories$forest$rooms$quay$fr with RoomText {
  _Translations$stories$forest$rooms$quay$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'High-water quay';
  @override
  String get description => 'A rowing boat rubs against the quay. The ferrywoman keeps one hand on the rope and the other on a small, neatly folded life vest.';
}

// Path: stories.forest.rooms.windStation
class _Translations$stories$forest$rooms$windStation$en extends Translations$stories$forest$rooms$windStation$fr with RoomText {
  _Translations$stories$forest$rooms$windStation$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Wind station';
  @override
  String get description => 'The black cups of the anemometer turn despite the stillness of the undergrowth. In the rain gauge, chalk dust has replaced the water.';
}

// Path: stories.forest.rooms.nursery
class _Translations$stories$forest$rooms$nursery$en extends Translations$stories$forest$rooms$nursery$fr with RoomText {
  _Translations$stories$forest$rooms$nursery$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Ranger nursery';
  @override
  String get description => 'Under the broken panes, three trays of saplings wait for their labels. In a corner, the seedlings make up the silhouette of a child.';
}

// Path: stories.forest.rooms.refuge
class _Translations$stories$forest$rooms$refuge$en extends Translations$stories$forest$rooms$refuge$fr with RoomText {
  _Translations$stories$forest$rooms$refuge$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Flood shelter';
  @override
  String get description => 'The waterline on the door reaches a child’s chest. Behind a broken pane, the last map of the basin is still legible.';
}

// Path: stories.forest.discoveries.sign
class _Translations$stories$forest$discoveries$sign$en extends Translations$stories$forest$discoveries$sign$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$sign$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The marker sign';
  @override
  String get text => 'The forest ranger drew signs for her son. A stands for the alder by the water, B for the birch that marks the middle, C for the cedar beyond the river.';
}

// Path: stories.forest.discoveries.ribbon
class _Translations$stories$forest$discoveries$ribbon$en extends Translations$stories$forest$discoveries$ribbon$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$ribbon$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The marker ribbon';
  @override
  String get text => 'A hand-sewn red canvas ribbon. You used to recognise it from very far away.';
}

// Path: stories.forest.discoveries.boots
class _Translations$stories$forest$discoveries$boots$en extends Translations$stories$forest$discoveries$boots$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$boots$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The pair of shoes';
  @override
  String get text => 'The soles are new. In one of the shoes, a squashed blueberry has drawn a little blue rose.';
}

// Path: stories.forest.discoveries.clapper
class _Translations$stories$forest$discoveries$clapper$en extends Translations$stories$forest$discoveries$clapper$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$clapper$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The clapper on the stump';
  @override
  String get text => 'A brass bell clapper hangs from a string on the stump. Your mother took it out so her bell wouldn’t ring as she walked. She only put it back to call.';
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
      'At a child’s height, someone has carved a fish into the bark. Beneath it, tally marks in fives. The last stroke stands alone, deeper than the others. The shavings are still fresh.';
}

// Path: stories.forest.discoveries.compass
class _Translations$stories$forest$discoveries$compass$en extends Translations$stories$forest$discoveries$compass$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$compass$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The cracked case';
  @override
  String get text => 'A compass still works. Its case springs open as soon as you turn it over.';
}

// Path: stories.forest.discoveries.ledger
class _Translations$stories$forest$discoveries$ledger$en extends Translations$stories$forest$discoveries$ledger$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$ledger$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The flood logbook';
  @override
  String get text => '“When the footbridge is under water, head downstream. Follow the alder first, then the cedar. The old birch grows on an islet.” A line connects the passable banks.';
}

// Path: stories.forest.discoveries.drawer
class _Translations$stories$forest$discoveries$drawer$en extends Translations$stories$forest$discoveries$drawer$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$drawer$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The map under glass';
  @override
  String get text => 'North swings back into place. In the compass glass, you see where the map is upside down. A path toward the ford becomes clear.';
  @override
  String get hint => 'The ribbon from the sign could keep the case from springing open.';
}

// Path: stories.forest.discoveries.keepsake
class _Translations$stories$forest$discoveries$keepsake$en extends Translations$stories$forest$discoveries$keepsake$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$keepsake$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The sweater pocket';
  @override
  String get text => 'In the pocket, a coloured-in map calls the route “the long way.” Your mother drew it so you wouldn’t count the days she was gone.';
}

// Path: stories.forest.discoveries.cross
class _Translations$stories$forest$discoveries$cross$en extends Translations$stories$forest$discoveries$cross$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$cross$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Cross the stones';
  @override
  String get text => 'You reach the dry bank. The Shadow, left behind on the islet, waves your mother’s arm.';
  @override
  String get hint => 'The logbook names the safe trees. The sign translates their initials.';
}

// Path: stories.forest.discoveries.whistle
class _Translations$stories$forest$discoveries$whistle$en extends Translations$stories$forest$discoveries$whistle$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$whistle$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The ranger’s whistle';
  @override
  String get text => 'The test note comes from the far bank before you even blow. You pocket the whistle again.';
}

// Path: stories.forest.discoveries.bark
class _Translations$stories$forest$discoveries$bark$en extends Translations$stories$forest$discoveries$bark$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$bark$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Read the notches';
  @override
  String get text => 'As a child, you always made the lowest mark. On the first tree, it’s to the east. On the second, to the north. On the third, to the west. The high marks are fresh.';
}

// Path: stories.forest.discoveries.call
class _Translations$stories$forest$discoveries$call$en extends Translations$stories$forest$discoveries$call$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$call$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Answer the woods';
  @override
  String get text => 'Your whistle drowns out the false voice. A flight of jays rises above the lookout.';
  @override
  String get hint => 'The ranger’s whistle rolled near the ford.';
}

// Path: stories.forest.discoveries.bearings
class _Translations$stories$forest$discoveries$bearings$en extends Translations$stories$forest$discoveries$bearings$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$bearings$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Point the stakes';
  @override
  String get text => 'The three arrows, lined up, point to a ladder in the branches.';
  @override
  String get hint => 'The height of the notches tells you which marks to trust.';
}

// Path: stories.forest.discoveries.threshold
class _Translations$stories$forest$discoveries$threshold$en extends Translations$stories$forest$discoveries$threshold$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$threshold$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The sound of the old buoy';
  @override
  String get text =>
      'The answer to the whistle comes from beyond the lookout. You recognise the bell of the ferry from your childhood, past a curtain of branches. The quay stays dry for a few hours each year.';
  @override
  String get hint => 'Drown out the false voice with the ranger’s whistle.';
}

// Path: stories.forest.discoveries.scope
class _Translations$stories$forest$discoveries$scope$en extends Translations$stories$forest$discoveries$scope$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$scope$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The telescope';
  @override
  String get text => 'In the clearing, the Shadow stands at the foot of the birch. The way back goes past the cedar, then the alder. The birch must stay on your left, off the path.';
}

// Path: stories.forest.discoveries.tally
class _Translations$stories$forest$discoveries$tally$en extends Translations$stories$forest$discoveries$tally$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$tally$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The notches on the door frame';
  @override
  String get text => 'Two heights stop on the same day, yours and that of a boy named Adrian. The second mark is a hand lower. Your mother’s writing shakes on the second name.';
}

// Path: stories.forest.discoveries.final
class _Translations$stories$forest$discoveries$final$en extends Translations$stories$forest$discoveries$final$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$final$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Reach the voice';
  @override
  String get text => 'You slip behind the Shadow without rustling a leaf. The voice calling you is very close now.';
  @override
  String get hint => 'Look at the route from the lookout, then take your compass.';
}

// Path: stories.forest.discoveries.lure
class _Translations$stories$forest$discoveries$lure$en extends Translations$stories$forest$discoveries$lure$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$lure$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Ring the bell';
  @override
  String get text =>
      'The clapper hangs in the yew’s bell again. You pull on the strap. The sound rolls off toward the river. The Shadow turns its head toward the water, as on the night of the flood, and moves away from the trail.';
  @override
  String get hint => 'The yew’s bell has no clapper. One was hanging at the trailhead, and you’d need something to tie it with.';
}

// Path: stories.forest.discoveries.ferry
class _Translations$stories$forest$discoveries$ferry$en extends Translations$stories$forest$discoveries$ferry$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$ferry$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Question the ferrywoman';
  @override
  String get text =>
      'The ferrywoman brought both children back. The Shadow stayed in the boat, and the ranger drew it away by ringing the bell from the bank. A level marking survives under the paint of the quay.';
}

// Path: stories.forest.discoveries.passenger
class _Translations$stories$forest$discoveries$passenger$en extends Translations$stories$forest$discoveries$passenger$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$passenger$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The second child';
  @override
  String get text => 'The ferrywoman lets go of the rope. “Adrian. So it was him.” She looks at the empty seat in the bow. “I left him on the quay thinking someone would come.”';
  @override
  String get hint => 'The ferrywoman doesn’t know the second child’s name. The heights recorded at the lookout could give it back to her.';
}

// Path: stories.forest.discoveries.depth
class _Translations$stories$forest$discoveries$depth$en extends Translations$stories$forest$discoveries$depth$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$depth$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The level markers';
  @override
  String get text => 'To track the water heights, the ranger poured sand between two standard containers. A holds seven measures and B five. At today’s line, A needs two.';
}

// Path: stories.forest.discoveries.vest
class _Translations$stories$forest$discoveries$vest$en extends Translations$stories$forest$discoveries$vest$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$vest$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The vest on the post';
  @override
  String get text => 'A small yellow life vest is drying on a mooring post. Inside the collar, a first name was written in marker and then bleached. Only the end is still legible: “…rian.”';
}

// Path: stories.forest.discoveries.level
class _Translations$stories$forest$discoveries$level$en extends Translations$stories$forest$discoveries$level$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$level$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Rebuild the level';
  @override
  String get text => 'The level pushes an old float out of its groove. On the wood, three marker colours have survived the flood.';
  @override
  String get hint => 'The marks on the quay give the capacities and today’s level.';
}

// Path: stories.forest.discoveries.wind
class _Translations$stories$forest$discoveries$wind$en extends Translations$stories$forest$discoveries$wind$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$wind$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The wind notebook';
  @override
  String get text => 'White-barked trees like the north, round-leaved trees the west. Those that keep their needles prefer the east. The ranger sorted her seedlings in that same order.';
}

// Path: stories.forest.discoveries.seed
class _Translations$stories$forest$discoveries$seed$en extends Translations$stories$forest$discoveries$seed$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$seed$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The seedling labels';
  @override
  String get text => 'Alder has round leaves, cedar keeps its needles and birch has white bark. The pots are lined up alder, birch, cedar, from left to right.';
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
      'Someone has replanted the seedlings in the shape of a child, arms by its sides. Where the heart should be, a red thread is tied to a stake. The soil has been patted down by small hands.';
}

// Path: stories.forest.discoveries.plant
class _Translations$stories$forest$discoveries$plant$en extends Translations$stories$forest$discoveries$plant$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$plant$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Set the vanes back';
  @override
  String get text => 'Each vane turns toward its window. A path above the water appears behind the nursery and leads to the old shelter.';
  @override
  String get hint => 'The leaves and the bark let you cross-check the notebook and the labels.';
}

// Path: stories.forest.discoveries.restore
class _Translations$stories$forest$discoveries$restore$en extends Translations$stories$forest$discoveries$restore$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$restore$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Hold the float against the pane';
  @override
  String get text =>
      'The bottom of the float matches the flood mark. At that height, the wave carved in the wood lines up with a pencil line behind the glass. Your mother went round the basin by the Hollow Yew. At the end of the line, she drew her little bell.';
  @override
  String get hint => 'The level at the wind station frees the float.';
}

// Path: stories.forest.discoveries.heights
class _Translations$stories$forest$discoveries$heights$en extends Translations$stories$forest$discoveries$heights$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$heights$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The heights on the door';
  @override
  String get text => 'When you finally passed the first line, your mother drew a tiny wave above it. “You grow even when nobody’s looking,” she wrote.';
}

// Path: stories.forest.discoveries.strap
class _Translations$stories$forest$discoveries$strap$en extends Translations$stories$forest$discoveries$strap$fr with DiscoveryText {
  _Translations$stories$forest$discoveries$strap$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The strap on the nail';
  @override
  String get text => 'A leather strap hangs from a nail, knotted in a loop. It’s exactly the width of a bell clapper. The leather is worn where a hand used to pull.';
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
  String get greeting => 'Jason… Do you recognise the sound of that bell?';
}

// Path: stories.forest.witnesses.ferry
class _Translations$stories$forest$witnesses$ferry$en extends Translations$stories$forest$witnesses$ferry$fr with WitnessText {
  _Translations$stories$forest$witnesses$ferry$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The ferrywoman';
  @override
  String get aside => 'Since the flood, I always leave an empty seat in the bow.';
  @override
  String get greeting => 'Both children got back into my boat. That thing was still in it. It was the ranger’s bell that drew it onto the bank. Look under the old paint on the quay.';
}

// Path: stories.forest.puzzles.cross
class _Translations$stories$forest$puzzles$cross$en extends Translations$stories$forest$puzzles$cross$fr with PuzzleText {
  _Translations$stories$forest$puzzles$cross$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Cross by way of the logbook’s two markers in the right order. Avoid the third.';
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
  String get prompt => 'Point each stake toward the notch you made on its tree as a child. A single cord links them: when one turns a quarter, its neighbours turn back as much.';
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
  String get prompt => 'Head back in the order you saw through the telescope, without touching the Shadow’s marker.';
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
  String get prompt => 'The ferrywoman made the crossing during the flood. Find out who drew the Shadow away from the children.';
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
    '“Two vests for two kids, you and the little one who didn’t talk much. I counted them when we left and when we arrived. And yet the boat wouldn’t ride up in the water.”',
    '“From the bank. The ranger was waving her arm at the end of the quay. I saw the thing at the bottom of my boat turn its head, then dive toward her.”',
    '“Me. I was still holding the rope when the boys could touch the bottom. The bottom of the boat already smelled of wet earth.”',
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
    '“A hand smaller than you. He didn’t talk, he listened to the water.”',
    '“A spool of red thread. He’d tied one end to your wrist so he wouldn’t lose you.”',
    '“Nobody. Your mother was supposed to come back for him.”',
  ];
}

// Path: stories.forest.puzzles.level
class _Translations$stories$forest$puzzles$level$en extends Translations$stories$forest$puzzles$level$fr with PuzzleText {
  _Translations$stories$forest$puzzles$level$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Put exactly two measures in A, as on the quay.';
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

// Path: stories.forest.puzzles.plant
class _Translations$stories$forest$puzzles$plant$en extends Translations$stories$forest$puzzles$plant$fr with PuzzleText {
  _Translations$stories$forest$puzzles$plant$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Point each vane according to the species in its pot. A rusty rod links them: when one moves a quarter turn forward, its neighbours turn back as much.';
  @override
  List<String> get labels => [
    'Alder',
    'Birch',
    'Cedar',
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
  String get description => 'The rain is slowly washing away the chalk outline where Rose fell. Two policemen wait under the streetlamp.';
}

// Path: stories.noir.rooms.office
class _Translations$stories$noir$rooms$office$en extends Translations$stories$noir$rooms$office$fr with RoomText {
  _Translations$stories$noir$rooms$office$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Detective’s office';
  @override
  String get description => 'Water from the hat drips onto the desk blotter. Through the wall map, you hear the tram wheels squeal.';
}

// Path: stories.noir.rooms.kitchen
class _Translations$stories$noir$rooms$kitchen$en extends Translations$stories$noir$rooms$kitchen$fr with RoomText {
  _Translations$stories$noir$rooms$kitchen$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Rose’s kitchen';
  @override
  String get description => 'The table is set for two. A slice of toast has burnt on one side only. Behind you, the silent tram goes past the window again.';
}

// Path: stories.noir.rooms.bedroom
class _Translations$stories$noir$rooms$bedroom$en extends Translations$stories$noir$rooms$bedroom$fr with RoomText {
  _Translations$stories$noir$rooms$bedroom$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Rose’s bedroom';
  @override
  String get description => 'Strips of white paper are drying on a line. A pot of violets sits where the pillow should be.';
}

// Path: stories.noir.rooms.landing
class _Translations$stories$noir$rooms$landing$en extends Translations$stories$noir$rooms$landing$fr with RoomText {
  _Translations$stories$noir$rooms$landing$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Landing across the way';
  @override
  String get description => 'Lightning bleaches the stairs. The fuses blow. With every rumble, another photo slides under the door.';
}

// Path: stories.noir.rooms.bathroom
class _Translations$stories$noir$rooms$bathroom$en extends Translations$stories$noir$rooms$bathroom$fr with RoomText {
  _Translations$stories$noir$rooms$bathroom$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Washroom';
  @override
  String get description => 'The tap drips into the tub. Above it, a police uniform is drying on a hanger. Its buttons have left five nicks in the plaster.';
}

// Path: stories.noir.rooms.depot
class _Translations$stories$noir$rooms$depot$en extends Translations$stories$noir$rooms$depot$fr with RoomText {
  _Translations$stories$noir$rooms$depot$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Depot · the day before';
  @override
  String get description => 'The tram rests on its chocks. Rose, very much alive, is writing times in a notebook. A boy waits in the last car.';
}

// Path: stories.noir.rooms.darkroom
class _Translations$stories$noir$rooms$darkroom$en extends Translations$stories$noir$rooms$darkroom$fr with RoomText {
  _Translations$stories$noir$rooms$darkroom$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Darkroom · the day before';
  @override
  String get description => 'The trays have raised ridges for working in the dark. A half-developed print surfaces in the last bath.';
}

// Path: stories.noir.rooms.junction
class _Translations$stories$noir$rooms$junction$en extends Translations$stories$noir$rooms$junction$fr with RoomText {
  _Translations$stories$noir$rooms$junction$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Junction · the day before';
  @override
  String get description => 'The last tram is ready to leave. The levers work little bells, each chime announcing a manoeuvre.';
}

// Path: stories.noir.rooms.studio
class _Translations$stories$noir$rooms$studio$en extends Translations$stories$noir$rooms$studio$fr with RoomText {
  _Translations$stories$noir$rooms$studio$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Rose’s studio · the day before';
  @override
  String get description => 'You stand behind the view camera, in the photographer’s place. In its viewfinder, the rain has never fallen.';
}

// Path: stories.noir.discoveries.blanc
class _Translations$stories$noir$discoveries$blanc$en extends Translations$stories$noir$discoveries$blanc$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$blanc$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Talk to Blanc';
  @override
  String get text => '“Rose kept every minute of her life in photos. A bit sad, isn’t it?” Blanc puts away the portrait he said he’d never seen. In your notebook, you pencil in his name.';
}

// Path: stories.noir.discoveries.lieutenant
class _Translations$stories$noir$discoveries$lieutenant$en extends Translations$stories$noir$discoveries$lieutenant$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$lieutenant$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Talk to the lieutenant';
  @override
  String get text => 'The lieutenant is holding the door of number 17. A tram has just derailed, a kid says as he runs past. “I need an address confirmed by dispatch. My radio’s drowned.”';
}

// Path: stories.noir.discoveries.ticket
class _Translations$stories$noir$discoveries$ticket$en extends Translations$stories$noir$discoveries$ticket$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$ticket$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The wet ticket';
  @override
  String get text => 'On Rose’s ticket, the punch has pierced three shapes. An elm, a bridge, a bell. On the back, her fine handwriting says “the last stop before the depot.”';
}

// Path: stories.noir.discoveries.show
class _Translations$stories$noir$discoveries$show$en extends Translations$stories$noir$discoveries$show$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$show$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Present the evidence';
  @override
  String get text => 'Blanc goes pale at the badge number. At the edge of his umbrella, a drop stops in mid-fall.';
  @override
  String get hint => 'You need his badge and the order of the shots.';
}

// Path: stories.noir.discoveries.alibi
class _Translations$stories$noir$discoveries$alibi$en extends Translations$stories$noir$discoveries$alibi$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$alibi$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Challenge Blanc’s version';
  @override
  String get text => 'Blanc stops smiling. “You’ll never prove who was holding the camera.” He slips the portrait into his inside pocket, against the lining where the badge no longer is.';
  @override
  String get hint => 'Before contradicting Blanc, you need to read the clocks on the negatives.';
}

// Path: stories.noir.discoveries.map
class _Translations$stories$noir$discoveries$map$en extends Translations$stories$noir$discoveries$map$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$map$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Check the map';
  @override
  String get text => 'The line loops Elms → Bridge → Bells → Depot. At Bridge is the theatre. At Bells, the market hall. Dispatch identifies stops by their building.';
}

// Path: stories.noir.discoveries.phone
class _Translations$stories$noir$discoveries$phone$en extends Translations$stories$noir$discoveries$phone$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$phone$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Call dispatch';
  @override
  String get text => '“Bells Market Hall, got it.” Through the window, you see the lieutenant leave to help the passengers. The door of number 17 stays ajar.';
  @override
  String get hint => 'Listen to the lieutenant, then compare the ticket with the map.';
}

// Path: stories.noir.discoveries.torch
class _Translations$stories$noir$discoveries$torch$en extends Translations$stories$noir$discoveries$torch$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$torch$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The empty torch';
  @override
  String get text => 'In your drawer, a torch that clicks with no battery. Rose brought it back after a walk on the lake.';
}

// Path: stories.noir.discoveries.clip
class _Translations$stories$noir$discoveries$clip$en extends Translations$stories$noir$discoveries$clip$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$clip$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The paper clip';
  @override
  String get text =>
      'A red paper clip pinches the corner of a class photo slipped into the frame above the filing cabinet. Someone has cut out the face of the child on the far right. You keep the paper clip.';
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
      'Without its paper clip, the photo slides out of the frame. Five children smile around a clean hole, cut right at the collar. On the back, six first names in pencil. The last has been rubbed out until the paper tore.';
  @override
  String get hint => 'The photo is held in the frame by a paper clip.';
}

// Path: stories.noir.discoveries.umbrella
class _Translations$stories$noir$discoveries$umbrella$en extends Translations$stories$noir$discoveries$umbrella$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$umbrella$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The umbrella stand';
  @override
  String get text =>
      'Among your black umbrellas, a small yellow child’s umbrella. It’s dry, though it’s been raining since this morning. On the handle, a sewn-in label bears an A. You don’t remember putting it there.';
}

// Path: stories.noir.discoveries.cell
class _Translations$stories$noir$discoveries$cell$en extends Translations$stories$noir$discoveries$cell$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$cell$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The timer battery';
  @override
  String get text => 'The timer stopped at 6:12 p.m. Its battery fits in the palm of your hand.';
}

// Path: stories.noir.discoveries.key
class _Translations$stories$noir$discoveries$key$en extends Translations$stories$noir$discoveries$key$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$key$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Open the drawer';
  @override
  String get text => 'A small brass key lies in an envelope addressed to “the person starting over.”';
}

// Path: stories.noir.discoveries.letter
class _Translations$stories$noir$discoveries$letter$en extends Translations$stories$noir$discoveries$letter$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$letter$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The back of the calendar';
  @override
  String get text => '“If it’s still light, close the shutters. White light eats my writing. R.”';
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
      'Behind the sideboard glass, a child’s crockery. A bowl, a short spoon, an egg cup shaped like a tram. None of it has been used in a long time. On the bowl, someone has scratched out a first name with the tip of a knife.';
}

// Path: stories.noir.discoveries.door
class _Translations$stories$noir$discoveries$door$en extends Translations$stories$noir$discoveries$door$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$door$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The inner door';
  @override
  String get text => 'The key turns. A smell of developer drifts through the door frame.';
  @override
  String get hint => 'Rose left an envelope in her kitchen.';
}

// Path: stories.noir.discoveries.uv
class _Translations$stories$noir$discoveries$uv$en extends Translations$stories$noir$discoveries$uv$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$uv$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The violet lamp';
  @override
  String get text => 'The little ultraviolet lamp still works. On your sleeve, a dusting of chalk turns mauve.';
}

// Path: stories.noir.discoveries.shutters
class _Translations$stories$noir$discoveries$shutters$en extends Translations$stories$noir$discoveries$shutters$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$shutters$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Close the shutters';
  @override
  String get text => 'The slats of the shutter meet. The square of daylight leaves the floorboards. On the sheet, four pale dots trace the start of a footprint.';
}

// Path: stories.noir.discoveries.foot
class _Translations$stories$noir$discoveries$foot$en extends Translations$stories$noir$discoveries$foot$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$foot$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Light up the paper';
  @override
  String get text => 'A fluorescent footprint crosses the sheet and carries on across the floor. You follow it to the landing across the way.';
  @override
  String get hint => 'Daylight erases Rose’s ink. Read her calendar again.';
}

// Path: stories.noir.discoveries.keepsake
class _Translations$stories$noir$discoveries$keepsake$en extends Translations$stories$noir$discoveries$keepsake$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$keepsake$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The little portrait';
  @override
  String get text => 'Under the violet light, Rose has added a sixth child to the class photo. Beneath the six faces, only one word is still legible. “Together.”';
}

// Path: stories.noir.discoveries.breaker
class _Translations$stories$noir$discoveries$breaker$en extends Translations$stories$noir$discoveries$breaker$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$breaker$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The fuse box';
  @override
  String get text => 'The torch beam reaches up to the labels. The power comes back. The prints are hung in the reverse order from the one they were taken in.';
  @override
  String get hint => 'The board is too high for your lantern. In the bag, put the office torch together with the timer battery.';
}

// Path: stories.noir.discoveries.negatives
class _Translations$stories$noir$discoveries$negatives$en extends Translations$stories$noir$discoveries$negatives$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$negatives$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The negative strip';
  @override
  String get text => 'On the clocks in the background of the photos, the whistle reads 6:11, the dropped umbrella 6:12, the flash 6:13. The photographer had arrived before the call.';
  @override
  String get hint => 'Even with the lantern, it’s too dark to read the clocks. You’d need to get the power back.';
}

// Path: stories.noir.discoveries.latch
class _Translations$stories$noir$discoveries$latch$en extends Translations$stories$noir$discoveries$latch$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$latch$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The door ring';
  @override
  String get text => 'The handle is missing. The paper clip hooks onto the ring of the pull. The washroom door slides open.';
  @override
  String get hint => 'This pull has nothing to grip. You saw something that would do in the office.';
}

// Path: stories.noir.discoveries.threshold
class _Translations$stories$noir$discoveries$threshold$en extends Translations$stories$noir$discoveries$threshold$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$threshold$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Step into the negative';
  @override
  String get text =>
      'When you slip your hand behind the third print, you feel a draught. Beyond the paper, the tram still brakes normally. By stepping through its frame, you reach the day before the crime. The places of the present stay reachable from “Places.”';
  @override
  String get hint => 'You need to read the three negatives first.';
}

// Path: stories.noir.discoveries.frames
class _Translations$stories$noir$discoveries$frames$en extends Translations$stories$noir$discoveries$frames$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$frames$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The frames on the landing';
  @override
  String get text =>
      'Under the glass, Blanc has pinned faces cut from group photos. Each has a label and a date. The smallest has none. Its sailor collar matches the cut-out hole in your class photo exactly.';
  @override
  String get hint => 'It’s too dark to make out what’s under the glass.';
}

// Path: stories.noir.discoveries.badge
class _Translations$stories$noir$discoveries$badge$en extends Translations$stories$noir$discoveries$badge$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$badge$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The breast pocket';
  @override
  String get text => 'The badge bears Blanc’s name and the number embroidered in the lining of his coat. You can go back to the alley.';
}

// Path: stories.noir.discoveries.mirror
class _Translations$stories$noir$discoveries$mirror$en extends Translations$stories$noir$discoveries$mirror$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$mirror$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The cracked mirror';
  @override
  String get text => 'Someone has scratched behind the silvering: “Here the third flash takes the place of the first.” You try to remember how many times the thunder rolled.';
}

// Path: stories.noir.discoveries.rose
class _Translations$stories$noir$discoveries$rose$en extends Translations$stories$noir$discoveries$rose$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$rose$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Question Rose';
  @override
  String get text =>
      'Rose wrote two tickets with the same number. Only one went into the till. The other keeps the memory of the boy someone was trying to make disappear. She entrusts you with the way into the darkroom.';
}

// Path: stories.noir.discoveries.clock
class _Translations$stories$noir$discoveries$clock$en extends Translations$stories$noir$discoveries$clock$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$clock$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The depot clock';
  @override
  String get text =>
      'A poster announces the departure at 6:10 p.m. Rose has drawn an arrow from the word departure to the platform number. The depot clocks always run two minutes ahead of the dispatch office.';
}

// Path: stories.noir.discoveries.spool
class _Translations$stories$noir$discoveries$spool$en extends Translations$stories$noir$discoveries$spool$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$spool$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Under the step';
  @override
  String get text => 'A spool of red thread has rolled under the step of the last car. The thread has been cut clean, with a knife. On the label, a schoolchild’s handwriting: “Return to A.”';
}

// Path: stories.noir.discoveries.jar
class _Translations$stories$noir$discoveries$jar$en extends Translations$stories$noir$discoveries$jar$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$jar$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The enamel measures';
  @override
  String get text =>
      'Rose left two measures, A holding five units and B holding three. You need exactly four units in A to free the film without flooding the little edge where the platform shows. The rest can go back to the tank.';
}

// Path: stories.noir.discoveries.bath
class _Translations$stories$noir$discoveries$bath$en extends Translations$stories$noir$discoveries$bath$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$bath$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Prepare the bath';
  @override
  String get text => 'In the correctly measured bath, a second row of windows emerges from the shadow. You take a warped contact plate with you.';
  @override
  String get hint => 'The enamel measures give the capacities and the dose.';
}

// Path: stories.noir.discoveries.caption
class _Translations$stories$noir$discoveries$caption$en extends Translations$stories$noir$discoveries$caption$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$caption$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Print caption';
  @override
  String get text => '“The plate is numbered from behind the photographer, as the viewer sees it. Squares 1 to 8 read from left to right. The ninth lets the light through.”';
}

// Path: stories.noir.discoveries.signals
class _Translations$stories$noir$discoveries$signals$en extends Translations$stories$noir$discoveries$signals$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$signals$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The bell code';
  @override
  String get text =>
      'Each platform has its own ring: one short for Elms, two quick ones for Bridge, one long for Bells. Near the lever, the last paper strip shows a long, a short, then two quick ones.';
}

// Path: stories.noir.discoveries.dispatch
class _Translations$stories$noir$discoveries$dispatch$en extends Translations$stories$noir$discoveries$dispatch$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$dispatch$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Correct the running sheet';
  @override
  String get text => 'The last tram follows your points and returns to the depot. On the running sheet, the ink reveals a stop that no longer existed. Rose’s studio stands right opposite.';
  @override
  String get hint => 'Read the bell code, then the junction strip: it gives the order of the platforms.';
}

// Path: stories.noir.discoveries.camera
class _Translations$stories$noir$discoveries$camera$en extends Translations$stories$noir$discoveries$camera$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$camera$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The view camera';
  @override
  String get text =>
      'You slide the class photo into the holder. On the ground glass, Rose had marked a child’s place in grease pencil, on the right. The boy fits it exactly. The print can now bring him back.';
  @override
  String get hint => 'The ground glass is waiting for a child’s portrait. Your office has a photo with a hole in it, and Blanc collected faces.';
}

// Path: stories.noir.discoveries.restore
class _Translations$stories$noir$discoveries$restore$en extends Translations$stories$noir$discoveries$restore$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$restore$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Reassemble the print';
  @override
  String get text =>
      'As the print comes back together, the boy steps off the tram. Rose takes him in her arms. In the present, the negative keeps his silhouette. You’ve saved a witness Blanc had erased. All that’s left is to confront him in the alley.';
  @override
  String get hint => 'Prepare the darkroom bath to get the plate, then frame the boy in the view camera.';
}

// Path: stories.noir.discoveries.chair
class _Translations$stories$noir$discoveries$chair$en extends Translations$stories$noir$discoveries$chair$fr with DiscoveryText {
  _Translations$stories$noir$discoveries$chair$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The tiny chair';
  @override
  String get text => 'On the back of the chair, you read “For Adrian, when he can finally sit still long enough.” The cushion is still dented.';
}

// Path: stories.noir.witnesses.blanc
class _Translations$stories$noir$witnesses$blanc$en extends Translations$stories$noir$witnesses$blanc$fr with WitnessText {
  _Translations$stories$noir$witnesses$blanc$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Blanc';
  @override
  String get aside => 'The paper drinks up all this rain. Got something to write with?';
  @override
  String get greeting => 'Rose photographed even the minutes that weren’t worth anything. This portrait? You must be mistaken, Freddy.';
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
  String get greeting => 'A tram has derailed, but I don’t know at which stop. My radio got wet. Call dispatch from your office. As soon as you have an address, I’ll leave number 17.';
}

// Path: stories.noir.witnesses.rose
class _Translations$stories$noir$witnesses$rose$en extends Translations$stories$noir$witnesses$rose$fr with WitnessText {
  _Translations$stories$noir$witnesses$rose$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Rose';
  @override
  String get aside => 'Hold the ticket by the edges. If your fingers rub out the number, we’ll lose it again.';
  @override
  String get greeting => 'I printed two tickets with the same number. Only one went into the till. As long as the other one remains, nobody can erase that boy. Come and see the darkroom.';
}

// Path: stories.noir.puzzles.show
class _Translations$stories$noir$puzzles$show$en extends Translations$stories$noir$puzzles$show$fr with PuzzleText {
  _Translations$stories$noir$puzzles$show$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Put the events back in their real order. The clocks on the three negatives are the proof.';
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
  String get prompt => 'Blanc agrees to answer. Listen to his version, then say what it hides. The clocks on the negatives are the proof.';
  @override
  List<String> get labels => [
    'When did you arrive?',
    'Who took these photos?',
    'Why keep this portrait?',
  ];
  @override
  List<String> get positions => [
    'Blanc arrived after the crime.',
    'Rose took the last photo herself.',
    'Someone was standing in front of Rose when the flash went off.',
  ];
  @override
  List<String> get replies => [
    '“At the whistle, like everyone else. Rose was already on the ground when I came round the corner.”',
    '“Rose, of course. She’d press the shutter at the drop of a hat. She must have photographed her own fall.”',
    '“A piece of evidence. You know how it works, Freddy. Or maybe you’ve forgotten.”',
  ];
}

// Path: stories.noir.puzzles.phone
class _Translations$stories$noir$puzzles$phone$en extends Translations$stories$noir$puzzles$phone$fr with PuzzleText {
  _Translations$stories$noir$puzzles$phone$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Which building stands by the derailment, at the last stop before the depot?';
  @override
  List<String> get labels => [
    'Theatre',
    'Market hall',
    'Depot',
    'Town hall',
  ];
  @override
  List<String> get replies => [
    '“At Bridge? The tram is already past the theatre. Got another building, Freddy?”',
    '“Bells? I’ll put you through to the line chief.”',
    '“The depot’s still waiting for the tram. Read me what’s on the back of the ticket again.”',
    '“The town hall is on the other line. Which way did Rose’s tram go?”',
  ];
}

// Path: stories.noir.puzzles.rose
class _Translations$stories$noir$puzzles$rose$en extends Translations$stories$noir$puzzles$rose$fr with PuzzleText {
  _Translations$stories$noir$puzzles$rose$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Rose remembers the last ride. Listen to her, then tell her what’s missing from the register.';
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
    '“A boy, with his reflection. The boy held my finger. The reflection held the rail. I was ashamed of counting the same head twice.”',
    '“I made a mistake selling the ticket. I thought I needed two stubs, in case the child wasn’t in the photo. Only one went into the till.”',
    '“It was me, not Blanc. He’d stayed on the platform. After we left, I found the second stub in my sleeve, already punched.”',
  ];
}

// Path: stories.noir.puzzles.bath
class _Translations$stories$noir$puzzles$bath$en extends Translations$stories$noir$puzzles$bath$fr with PuzzleText {
  _Translations$stories$noir$puzzles$bath$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Prepare four units in A. A measure fills up completely. Pouring stops as soon as the source is empty or the destination is full.';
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
  String get prompt => 'Throw the points: the last tram must serve the three platforms in the order on the strip, then return to the depot.';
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
  String get prompt => 'Slide the fragments next to the empty square. Rebuild the depot as in the reference photo. The frame numbers go from 1 to 8.';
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
  String get description => 'A cable plunges into the lake. The station’s reflection has one more window than the house.';
}

// Path: stories.radio.rooms.booth
class _Translations$stories$radio$rooms$booth$en extends Translations$stories$radio$rooms$booth$fr with RoomText {
  _Translations$stories$radio$rooms$booth$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Listening booth';
  @override
  String get description => 'The VU meter twitches before you speak. The duty headset has ear pads mended with red thread.';
}

// Path: stories.radio.rooms.archives
class _Translations$stories$radio$rooms$archives$en extends Translations$stories$radio$rooms$archives$fr with RoomText {
  _Translations$stories$radio$rooms$archives$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Sound archives';
  @override
  String get description => 'The cardboard boxes are warped with damp. The labels at the bottom were written at a child’s height.';
}

// Path: stories.radio.rooms.transmitters
class _Translations$stories$radio$rooms$transmitters$en extends Translations$stories$radio$rooms$transmitters$fr with RoomText {
  _Translations$stories$radio$rooms$transmitters$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Transmitter room';
  @override
  String get description => 'The glow of the old tubes shines like insects. Three knobs are linked together by a gear train.';
}

// Path: stories.radio.rooms.studio
class _Translations$stories$radio$rooms$studio$en extends Translations$stories$radio$rooms$studio$fr with RoomText {
  _Translations$stories$radio$rooms$studio$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Glass studio';
  @override
  String get description => 'Two microphones hang in front of a bay window. The first picks up your voice, the second gives it back a little younger.';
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
  String get name => 'Cutting room';
  @override
  String get description => 'A wax disc turns under the raised stylus. A woman in a lab coat has kept her headphones around her neck since closing time.';
}

// Path: stories.radio.rooms.switchboard
class _Translations$stories$radio$rooms$switchboard$en extends Translations$stories$radio$rooms$switchboard$fr with RoomText {
  _Translations$stories$radio$rooms$switchboard$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Lake switchboard';
  @override
  String get description => 'The cords have plugs of three sizes. On each jack, a test earpiece hangs like a black fruit.';
}

// Path: stories.radio.rooms.hydrophone
class _Translations$stories$radio$rooms$hydrophone$en extends Translations$stories$radio$rooms$hydrophone$fr with RoomText {
  _Translations$stories$radio$rooms$hydrophone$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Hydrophone booth';
  @override
  String get description => 'Behind the porthole, the fish don’t move. The oscillograph needle jumps when someone says their name.';
}

// Path: stories.radio.rooms.messages
class _Translations$stories$radio$rooms$messages$en extends Translations$stories$radio$rooms$messages$fr with RoomText {
  _Translations$stories$radio$rooms$messages$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Message office';
  @override
  String get description => 'Five mail slots bear first names. Adrian’s slot has no bottom. The letters fall straight into the studio. A frequency selector has been screwed under the pigeonholes.';
}

// Path: stories.radio.discoveries.plate
class _Translations$stories$radio$discoveries$plate$en extends Translations$stories$radio$discoveries$plate$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$plate$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The tide plate';
  @override
  String get text => 'The harbour siren broadcasts on channel 4, the weather on 2, the studio on 6. At closing time, you call the weather, the harbour, then the studio.';
}

// Path: stories.radio.discoveries.spool
class _Translations$stories$radio$discoveries$spool$en extends Translations$stories$radio$discoveries$spool$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$spool$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The empty reel';
  @override
  String get text => 'You recover a metal reel from the bottom of a waterproof case. Its hub is still warm.';
}

// Path: stories.radio.discoveries.buoy
class _Translations$stories$radio$discoveries$buoy$en extends Translations$stories$radio$discoveries$buoy$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$buoy$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The white buoy';
  @override
  String get text => 'The buoy has five notches. An old-timer has written underneath “The first names were never called back.”';
}

// Path: stories.radio.discoveries.window
class _Translations$stories$radio$discoveries$window$en extends Translations$stories$radio$discoveries$window$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$window$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The extra window';
  @override
  String get text => 'In the lake’s reflection, the extra window is lit. A boy holds a wireless microphone there and talks non-stop. When you look up at the real facade, the wall is blank.';
}

// Path: stories.radio.discoveries.tape
class _Translations$stories$radio$discoveries$tape$en extends Translations$stories$radio$discoveries$tape$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$tape$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The magnetic leader';
  @override
  String get text => 'A magnetic tape unwinds across the floor. Its end bears a grease-pencil line.';
}

// Path: stories.radio.discoveries.headset
class _Translations$stories$radio$discoveries$headset$en extends Translations$stories$radio$discoveries$headset$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$headset$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The duty headset';
  @override
  String get text => 'You take down the duty headset. Its ear pads have been sewn back up with red thread, in big childish stitches. Its cord has been cut clean. It no longer has a plug.';
}

// Path: stories.radio.discoveries.switch
class _Translations$stories$radio$discoveries$switch$en extends Translations$stories$radio$discoveries$switch$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$switch$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The call board';
  @override
  String get text => 'All three stations answer. The last voice comes from the archives, not the studio. A short cord had been left plugged between two small dead sockets. You take it.';
  @override
  String get hint => 'At the pier, the plate gives the channels and the calling order.';
}

// Path: stories.radio.discoveries.deck
class _Translations$stories$radio$discoveries$deck$en extends Translations$stories$radio$discoveries$deck$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$deck$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Listen to the tape';
  @override
  String get text => 'A little girl reads out an inventory. “The lake before the wind. The wind before the rain.” Behind her voice, someone slowly plays the three notes of a call sign.';
  @override
  String get hint => 'Put the tape together with the reel’s hub.';
}

// Path: stories.radio.discoveries.catalog
class _Translations$stories$radio$discoveries$catalog$en extends Translations$stories$radio$discoveries$catalog$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$catalog$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The loan cards';
  @override
  String get text => 'Lake is filed in locker 3, Rain in 1, Wind in 7. The cabinet follows the broadcast order, never the locker order.';
}

// Path: stories.radio.discoveries.cabinet
class _Translations$stories$radio$discoveries$cabinet$en extends Translations$stories$radio$discoveries$cabinet$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$cabinet$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The broadcast cabinet';
  @override
  String get text => 'The middle locker opens. The old maintenance manual contains the transmitter’s frequency.';
  @override
  String get hint => 'The voice on the reel gives the order. The catalogue gives the numbers.';
}

// Path: stories.radio.discoveries.voices
class _Translations$stories$radio$discoveries$voices$en extends Translations$stories$radio$discoveries$voices$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$voices$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The other side of the tape';
  @override
  String get text => 'Turning the reel over, you hear four children and a silence in place of the fifth first name. The girl recording adds “Adrian, you can talk too.”';
}

// Path: stories.radio.discoveries.threshold
class _Translations$stories$radio$discoveries$threshold$en extends Translations$stories$radio$discoveries$threshold$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$threshold$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The undated card';
  @override
  String get text =>
      'Wedged behind the locker, a loan card bears the number of each of the four sealed rooms. The first studio cut its last broadcast onto wax there. You can still reach the duty engineer there.';
  @override
  String get hint => 'Open the broadcast cabinet in the archives.';
}

// Path: stories.radio.discoveries.manual
class _Translations$stories$radio$discoveries$manual$en extends Translations$stories$radio$discoveries$manual$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$manual$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The night-watch manual';
  @override
  String get text =>
      'The watch setting is 2 · 0 · 3. Each knob advances one notch and turns the one to its right. The last one turns on its own. After 3 comes 0. Start from the left. On the page “Return from archives,” a drawing connects the two sockets on the desk. A brass adapter holds the page open.';
}

// Path: stories.radio.discoveries.tune
class _Translations$stories$radio$discoveries$tune$en extends Translations$stories$radio$discoveries$tune$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$tune$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Tune the watch';
  @override
  String get text => 'The hum of the tubes merges into a single note. The studio window lights up.';
  @override
  String get hint => 'Start by fixing the first value, then the second, then the last.';
}

// Path: stories.radio.discoveries.weather
class _Translations$stories$radio$discoveries$weather$en extends Translations$stories$radio$discoveries$weather$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$weather$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The pending bulletin';
  @override
  String get text => '“Lake minus one, wind plus two, rain minus three.” In the margin, the engineer notes that the night channel uses only the absolute value of each reading, in that order.';
}

// Path: stories.radio.discoveries.mic
class _Translations$stories$radio$discoveries$mic$en extends Translations$stories$radio$discoveries$mic$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$mic$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The return microphone';
  @override
  String get text => 'The on-air light turns red. In the headset, you hear the girl who was reading the inventory. When she catches her breath, the roof bolt opens.';
  @override
  String get hint => 'Under the tape deck, two sockets bear the words “Return from archives” and “On air.” One is wider than the other.';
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
      'In front of the microphone that makes voices younger, a child’s chair. On the back, five first names carved with a compass point. The sixth place has stayed smooth, but the seat is worn, as if someone had waited there for years.';
}

// Path: stories.radio.discoveries.final
class _Translations$stories$radio$discoveries$final$en extends Translations$stories$radio$discoveries$final$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$final$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Set the night channel';
  @override
  String get text => 'A rectangle of sky opens between the guy wires. On the channel you’ve just tuned, you hear your own chair creak.';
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
  String get text =>
      'Adrian was waiting for someone to keep a line open for him to answer. The voice that comes back through the tubes is the four children’s, copied often enough to become just one. A trace of the first recording survives under the wax.';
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
      'The engineer lays her hand on the wax. “Midnight. His turn fell at midnight.” She looks at the clock stopped at one minute to. “Nobody cut him off on purpose. The rule cut him off. He’s been holding the hand back ever since.”';
  @override
  String get hint => 'The engineer talks about the closing rule. At the pier, the plate gives the calling order.';
}

// Path: stories.radio.discoveries.wax
class _Translations$stories$radio$discoveries$wax$en extends Translations$stories$radio$discoveries$wax$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$wax$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The wax disc';
  @override
  String get text => 'A word is carved on the back of the wax. “Listen to the intervals.” The spiral starts at the label and ends at the edge.';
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
      'The booth under the lake takes the small plug. The archives take the big one. The switchboard takes the medium one. The last conversation went through the switchboard, the archives, then the lake.';
}

// Path: stories.radio.discoveries.jack
class _Translations$stories$radio$discoveries$jack$en extends Translations$stories$radio$discoveries$jack$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$jack$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The torn-out cord';
  @override
  String get text => 'A torn-out cord hangs from the desk. Its medium plug has a label: “Mail monitor.” You unscrew it.';
}

// Path: stories.radio.discoveries.patch
class _Translations$stories$radio$discoveries$patch$en extends Translations$stories$radio$discoveries$patch$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$patch$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Make the connection';
  @override
  String get text => 'The earpieces give three clicks. In the hydrophone booth, a bulb lights up under the water.';
  @override
  String get hint => 'The logbook matches each line to a plug size and gives the route of the conversation.';
}

// Path: stories.radio.discoveries.pulse
class _Translations$stories$radio$discoveries$pulse$en extends Translations$stories$radio$discoveries$pulse$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$pulse$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The pulse trace';
  @override
  String get text => 'The stylus has marked seconds 1, 4, 6 and 10 on the paper. The message is the length of the three successive intervals, read in the direction the wax plays.';
}

// Path: stories.radio.discoveries.pulsecode
class _Translations$stories$radio$discoveries$pulsecode$en extends Translations$stories$radio$discoveries$pulsecode$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$pulsecode$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Set the intervals';
  @override
  String get text => 'In the depths of the lake, a pilot light answers. The mail drawers spring open all at once in the next room.';
  @override
  String get hint => 'The marks give moments in time. The disc asks for the gaps between each pair of marks.';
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
      '“If I can’t tell a story, I’ll be the one who listens. If nobody listens to me, where do I go?” The envelope is addressed to the other four, poste restante. In pencil, four signatures and their watch call sign. A short, a long, a short.';
}

// Path: stories.radio.discoveries.letters
class _Translations$stories$radio$discoveries$letters$en extends Translations$stories$radio$discoveries$letters$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$letters$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The bottomless slot';
  @override
  String get text => 'Under Adrian’s slot, on the studio floor, letters that were never opened pile up. All are in his hand and addressed to himself. On every envelope: “Tell me about your day.”';
}

// Path: stories.radio.discoveries.restore
class _Translations$stories$radio$discoveries$restore$en extends Translations$stories$radio$discoveries$restore$fr with DiscoveryText {
  _Translations$stories$radio$discoveries$restore$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Listen to the coastal stations';
  @override
  String get text =>
      'The hiss stops. Four knocks on the wood of the microphone. You recognise them even before you hear Freddy laugh. Someone had heard the first broadcast after all. Adrian keeps the headset on until the very end.';
  @override
  String get hint => 'Read the mail left in the pigeonhole, then plug a working headset into the receiver.';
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
  String get greeting => 'Adrian was waiting his turn to answer. I cut the four children’s voices so many times they blur together. The very first take is still under the wax.';
}

// Path: stories.radio.puzzles.switch
class _Translations$stories$radio$puzzles$switch$en extends Translations$stories$radio$puzzles$switch$fr with PuzzleText {
  _Translations$stories$radio$puzzles$switch$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Make the closing round on the station’s channels.';
  @override
  List<String> get labels => [
    '2',
    '4',
    '6',
    '8',
  ];
}

// Path: stories.radio.puzzles.cabinet
class _Translations$stories$radio$puzzles$cabinet$en extends Translations$stories$radio$puzzles$cabinet$fr with PuzzleText {
  _Translations$stories$radio$puzzles$cabinet$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Enter the three lockers in the order heard on the tape.';
  @override
  List<String> get labels => [
    'First',
    'Second',
    'Last',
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

// Path: stories.radio.puzzles.tune
class _Translations$stories$radio$puzzles$tune$en extends Translations$stories$radio$puzzles$tune$fr with PuzzleText {
  _Translations$stories$radio$puzzles$tune$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Restore the manual’s watch setting. The knobs are coupled.';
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
  String get prompt => 'Set the three knobs from the bulletin, as on the watch transmitter.';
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
  String get prompt => 'Listen to how the sixth voice was made.';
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
    '“The four boys read the bulletins one after another. Behind the glass, Adrian had his hand up. The red light went out before his turn.”',
    '“With every copy, we layered the tapes. After a while, even the silences had taken on a voice. Those silences are what you hear.”',
    '“He’d been promised he could say his name on air. He’d practised all day. I heard him whisper it on the stairs, on his way out.”',
  ];
}

// Path: stories.radio.puzzles.curfew
class _Translations$stories$radio$puzzles$curfew$en extends Translations$stories$radio$puzzles$curfew$fr with PuzzleText {
  _Translations$stories$radio$puzzles$curfew$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'The engineer was at the desk on the night of the first broadcast. Compare her account with the calling order on the tide plate.';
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
    '“The inventory girl. She passed the mic from hand to hand, in calling order.”',
    '“Four voices, then a silence as long as a first name.”',
    '“At midnight on the dot. The last call of the evening was always the studio.”',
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
  String get prompt => 'Enter the three intervals in seconds.';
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
  String get description => 'The exit doors only have handles on the street side. A paper bouquet is waiting for its recipient.';
}

// Path: stories.stage.rooms.dressingRoom
class _Translations$stories$stage$rooms$dressingRoom$en extends Translations$stories$stage$rooms$dressingRoom$fr with RoomText {
  _Translations$stories$stage$rooms$dressingRoom$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Understudy’s dressing room';
  @override
  String get description => 'The mirror bulb is still warm. The costume in your size has been taken in at the shoulders several times.';
}

// Path: stories.stage.rooms.stage
class _Translations$stories$stage$rooms$stage$en extends Translations$stories$stage$rooms$stage$fr with RoomText {
  _Translations$stories$stage$rooms$stage$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Stage of the stars';
  @override
  String get description => 'A plywood moon hangs over a cardboard town. The dust keeps the marks of two small shoes.';
}

// Path: stories.stage.rooms.flyLoft
class _Translations$stories$stage$rooms$flyLoft$en extends Translations$stories$stage$rooms$flyLoft$fr with RoomText {
  _Translations$stories$stage$rooms$flyLoft$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Fly gallery';
  @override
  String get description => 'The follow-spot levers are linked by three copper wires. A breath of air makes them sing above the drop.';
}

// Path: stories.stage.rooms.pit
class _Translations$stories$stage$rooms$pit$en extends Translations$stories$stage$rooms$pit$fr with RoomText {
  _Translations$stories$stage$rooms$pit$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Orchestra pit';
  @override
  String get description => 'The piano is open. On each key rests an empty glove finger.';
}

// Path: stories.stage.rooms.curtainCall
class _Translations$stories$stage$rooms$curtainCall$en extends Translations$stories$stage$rooms$curtainCall$fr with RoomText {
  _Translations$stories$stage$rooms$curtainCall$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Final bow';
  @override
  String get description => 'In the middle of the stage, the Mask is now wearing your costume. A white beam passes through it.';
}

// Path: stories.stage.rooms.modelShop
class _Translations$stories$stage$rooms$modelShop$en extends Translations$stories$stage$rooms$modelShop$fr with RoomText {
  _Translations$stories$stage$rooms$modelShop$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Model workshop';
  @override
  String get description => 'Every facade fits in the palm of your hand. In the back row of the miniature theatre, a tiny spectator has turned around.';
}

// Path: stories.stage.rooms.seamstress
class _Translations$stories$stage$rooms$seamstress$en extends Translations$stories$stage$rooms$seamstress$fr with RoomText {
  _Translations$stories$stage$rooms$seamstress$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Seamstress of shadows';
  @override
  String get description => 'Under the cutting table, a thimble tips one way, then the other. The seamstress keeps working while you talk.';
}

// Path: stories.stage.rooms.soundBooth
class _Translations$stories$stage$rooms$soundBooth$en extends Translations$stories$stage$rooms$soundBooth$fr with RoomText {
  _Translations$stories$stage$rooms$soundBooth$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Sound-effects booth';
  @override
  String get description => 'A padded curtain cuts off the noise from the wings. A box of pebbles has been set under a thunder sheet.';
}

// Path: stories.stage.rooms.rehearsal
class _Translations$stories$stage$rooms$rehearsal$en extends Translations$stories$stage$rooms$rehearsal$fr with RoomText {
  _Translations$stories$stage$rooms$rehearsal$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Rehearsal studio';
  @override
  String get description => 'A white line divides the floor between Lise and her reflection. A child’s shoes have been left on your side.';
}

// Path: stories.stage.discoveries.bill
class _Translations$stories$stage$discoveries$bill$en extends Translations$stories$stage$discoveries$bill$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$bill$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Read the poster';
  @override
  String get text =>
      '“Dawn gives birth to the bird. The bird wakes the king. The king calls the night.” A stagehand has underlined the three characters. At the foot of the poster, you pick up one of the small ring magnets that held it up.';
}

// Path: stories.stage.discoveries.bouquet
class _Translations$stories$stage$discoveries$bouquet$en extends Translations$stories$stage$discoveries$bouquet$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$bouquet$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The paper bouquet';
  @override
  String get text => 'On the pedestal table, a bouquet of paper flowers, carefully folded. The ribbon is waiting for a card. Someone has taken it off.';
}

// Path: stories.stage.discoveries.stub
class _Translations$stories$stage$discoveries$stub$en extends Translations$stories$stage$discoveries$stub$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$stub$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The ticket stub';
  @override
  String get text => 'At the cloakroom, they tore your ticket in two. The left half bears a sun and the word “understudy.”';
}

// Path: stories.stage.discoveries.cloak
class _Translations$stories$stage$discoveries$cloak$en extends Translations$stories$stage$discoveries$cloak$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$cloak$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The coat on the hook';
  @override
  String get text => 'On the last hook in the cloakroom hangs a child’s coat nobody has claimed. Its token bears the number 6. In the pocket, a half-unwound spool of red thread.';
}

// Path: stories.stage.discoveries.voice
class _Translations$stories$stage$discoveries$voice$en extends Translations$stories$stage$discoveries$voice$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$voice$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Talk to the box-office woman';
  @override
  String get text =>
      'The box-office woman keeps Lise’s dressing room just as she left it. She speaks of her in the present tense, like a colleague away on tour, and remembers the flowers she used to sew into her linings.';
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
  String get hint => 'Before contradicting the box-office woman, you need to hear the seamstress and read her swatch book.';
}

// Path: stories.stage.discoveries.bell
class _Translations$stories$stage$discoveries$bell$en extends Translations$stories$stage$discoveries$bell$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$bell$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The act chimes';
  @override
  String get text => 'The three gongs ring out behind the velvet. The stage manager opens the stage.';
  @override
  String get hint => 'The stagehand underlined the characters on the poster.';
}

// Path: stories.stage.discoveries.moon
class _Translations$stories$stage$discoveries$moon$en extends Translations$stories$stage$discoveries$moon$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$moon$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The costume pocket';
  @override
  String get text => 'Half a moon ticket slips out of the pocket. Its torn edge looks familiar.';
}

// Path: stories.stage.discoveries.chalk
class _Translations$stories$stage$discoveries$chalk$en extends Translations$stories$stage$discoveries$chalk$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$chalk$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The greasepaint pot';
  @override
  String get text => 'The stage white sticks to your finger. The former understudy used it to pick out her marks.';
}

// Path: stories.stage.discoveries.hem
class _Translations$stories$stage$discoveries$hem$en extends Translations$stories$stage$discoveries$hem$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$hem$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The embroidered cuff';
  @override
  String get text => 'The steel thimble comes up through the tear. Lise had tucked a tiny paper flower in there. Behind each petal, someone has written to her “Come back.”';
  @override
  String get hint => 'A steel thimble rolls between the cloth and the lining. The tear barely lets the tip of your finger through.';
}

// Path: stories.stage.discoveries.mirror
class _Translations$stories$stage$discoveries$mirror$en extends Translations$stories$stage$discoveries$mirror$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$mirror$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The notes on the mirror';
  @override
  String get text =>
      '“Stage left, my reflection raises its right hand. Stage right, it raises its left. Alone in the centre, I can lower both.” A spare lace hangs from the mirror frame, next to the drawing of three circles. The middle one is white.';
}

// Path: stories.stage.discoveries.lift
class _Translations$stories$stage$discoveries$lift$en extends Translations$stories$stage$discoveries$lift$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$lift$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The control turnstile';
  @override
  String get text => 'The rebuilt ticket fits into the turnstile. Above the stage, the gallery unfolds.';
  @override
  String get hint => 'The stub from the foyer and the one from the dressing room belong to the same ticket.';
}

// Path: stories.stage.discoveries.marks
class _Translations$stories$stage$discoveries$marks$en extends Translations$stories$stage$discoveries$marks$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$marks$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The marks on the floor';
  @override
  String get text => 'Under the white, three rows of places appear. The Moon enters by row 2, the Bird by row 5, the King by row 3.';
  @override
  String get hint => 'The old marks only show under the greasepaint.';
}

// Path: stories.stage.discoveries.score
class _Translations$stories$stage$discoveries$score$en extends Translations$stories$stage$discoveries$score$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$score$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The locked music stand';
  @override
  String get text => 'The numbers click. In the prompt book, the stagehands have written “Before the bow, leave only the centre lit.”';
  @override
  String get hint => 'The row numbers marked the floor.';
}

// Path: stories.stage.discoveries.threshold
class _Translations$stories$stage$discoveries$threshold$en extends Translations$stories$stage$discoveries$threshold$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$threshold$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The set behind the backdrop';
  @override
  String get text => 'Pulling the painted backdrop aside, you find a whole little theatre at knee height. A woman is working behind the model. Her smock has the same darns as your costume.';
  @override
  String get hint => 'Bring out the understudy’s marks.';
}

// Path: stories.stage.discoveries.diagram
class _Translations$stories$stage$discoveries$diagram$en extends Translations$stories$stage$discoveries$diagram$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$diagram$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The lamp diagram';
  @override
  String get text => 'Each key flips its own lamp and the lamps right next to it. A bright dot stands for a lit lamp. The pit logbook has the rehearsal instruction.';
}

// Path: stories.stage.discoveries.practice
class _Translations$stories$stage$discoveries$practice$en extends Translations$stories$stage$discoveries$practice$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$practice$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Rehearse the blackout';
  @override
  String get text => 'Darkness falls. In the pit, a staircase the light was hiding takes shape.';
  @override
  String get hint => 'The centre controls all three lamps. The sides control two.';
}

// Path: stories.stage.discoveries.reed
class _Translations$stories$stage$discoveries$reed$en extends Translations$stories$stage$discoveries$reed$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$reed$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The mute';
  @override
  String get text => 'Between the strings, a felt mute still bears a small label reading “BOW.”';
}

// Path: stories.stage.discoveries.piano
class _Translations$stories$stage$discoveries$piano$en extends Translations$stories$stage$discoveries$piano$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$piano$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The clapping piano';
  @override
  String get text => 'The mute muffles the mechanical applause. Now you can clearly hear the Mask’s step as it comes to take its bow.';
  @override
  String get hint => 'A piece of felt is lying between the strings.';
}

// Path: stories.stage.discoveries.lise
class _Translations$stories$stage$discoveries$lise$en extends Translations$stories$stage$discoveries$lise$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$lise$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Lise’s notebook';
  @override
  String get text => '“Don’t be ashamed to clap when you’re scared. I clap too, to know whether I still have hands.” The rest is in your own handwriting.';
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
      'Under the cushion, a sheet of school paper. Someone has counted the steps of the stage staircase, thirteen, and drawn a little figure falling at the ninth. At the bottom: “I saw him fall. Nobody asked me.”';
}

// Path: stories.stage.discoveries.final
class _Translations$stories$stage$discoveries$final$en extends Translations$stories$stage$discoveries$final$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$final$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Take the follow spot';
  @override
  String get text => 'An island of light forms in the centre. The Mask steps into it and the rest of the theatre vanishes into darkness.';
  @override
  String get hint => 'On stage, the prompt book locked in the music stand gives the cues for the bow.';
}

// Path: stories.stage.discoveries.tribute
class _Translations$stories$stage$discoveries$tribute$en extends Translations$stories$stage$discoveries$tribute$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$tribute$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Offer the bouquet';
  @override
  String get text =>
      'You lay the bouquet on Lise’s mark, where she should have taken her bow. The Mask stops dead. It can steal a part left in the shadows, not a bow that has already received its flowers. It backs away into the follow spot.';
  @override
  String get hint => 'The Mask is waiting for a bow. In the foyer, a bouquet never reached its recipient.';
}

// Path: stories.stage.discoveries.model
class _Translations$stories$stage$discoveries$model$en extends Translations$stories$stage$discoveries$model$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$model$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Set the model’s footlights';
  @override
  String get text => 'The two lamps in the wings each cast a shadow. They meet in the middle, on the outline of a door. You run a fingernail along the slit. Behind it, someone is pulling a needle.';
}

// Path: stories.stage.discoveries.cast
class _Translations$stories$stage$discoveries$cast$en extends Translations$stories$stage$discoveries$cast$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$cast$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The casting register';
  @override
  String get text => 'The Moon wears silver, the Bird gold and the King copper. The seamstress lined them in different fabrics so the coats could be told apart in the dark.';
}

// Path: stories.stage.discoveries.audience
class _Translations$stories$stage$discoveries$audience$en extends Translations$stories$stage$discoveries$audience$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$audience$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The box of figurines';
  @override
  String get text =>
      'In the miniature theatre’s box, one figurine is kept apart. A hand-painted boy, smaller than the others, his hands already together to clap. Its base bears a date: the night of your dress rehearsal.';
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
      'The seamstress heard Lise rehearsing in her dressing room while the audience could already see the Moon on stage. The Mask had stolen her entrance. A cue sheet is in the sound-effects booth.';
}

// Path: stories.stage.discoveries.lining
class _Translations$stories$stage$discoveries$lining$en extends Translations$stories$stage$discoveries$lining$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$lining$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The sewn swatch book';
  @override
  String get text => 'Silver is lined with linen, copper with silk, gold with wool. Three hems are laid out from left to right for the King, the Bird, the Moon.';
}

// Path: stories.stage.discoveries.coat
class _Translations$stories$stage$discoveries$coat$en extends Translations$stories$stage$discoveries$coat$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$coat$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Sew in the linings';
  @override
  String get text => 'On the inside of the coat, you find the outline of Lise’s steps. Rough linen marks the bow and slippery silk shows the moves.';
  @override
  String get hint => 'Cross-check the casting register with the seamstress’s swatch book.';
}

// Path: stories.stage.discoveries.foley
class _Translations$stories$stage$discoveries$foley$en extends Translations$stories$stage$discoveries$foley$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$foley$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The storm props';
  @override
  String get text =>
      'Sand rolls for the rain, a flexible sheet shakes for the thunder, pebbles drop for footsteps. Lise’s sheet reads “you hear the downpour, someone comes closer, the sky bursts, the footsteps fade.”';
}

// Path: stories.stage.discoveries.cue
class _Translations$stories$stage$discoveries$cue$en extends Translations$stories$stage$discoveries$cue$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$cue$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Play the sound effects';
  @override
  String get text => 'The invisible scene plays through the speakers. The door of the dance studio opens a crack at the sound of the last footsteps.';
  @override
  String get hint => 'Match each sound on the sheet to its prop.';
}

// Path: stories.stage.discoveries.steps
class _Translations$stories$stage$discoveries$steps$en extends Translations$stories$stage$discoveries$steps$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$steps$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'The lesson on the floor';
  @override
  String get text => 'Lise drew herself facing the mirror. Her reflection goes stage right, bows, goes stage left, comes back stage left. The real dancer swaps the sides, never the bow.';
}

// Path: stories.stage.discoveries.restore
class _Translations$stories$stage$discoveries$restore$en extends Translations$stories$stage$discoveries$restore$fr with DiscoveryText {
  _Translations$stories$stage$discoveries$restore$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get name => 'Take on Lise’s part';
  @override
  String get text => 'At last you dance her real entrance. The old theatre stops keeping her as an understudy. Only a Mask remains on stage, robbed of every step it had taken from her.';
  @override
  String get hint => 'Find the seamstress’s coat and read the lesson on the floor.';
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
  String get greeting => 'I keep her dressing room as she left it. The Moon used to sew flowers into her linings. If you see Lise, tell her the takings paid for the heating.';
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
  String get greeting => 'I could hear Lise rehearsing behind that door. At the very same second, the house was applauding the Moon. Here, the sound-effects booth kept the cue sheet.';
}

// Path: stories.stage.puzzles.bell
class _Translations$stories$stage$puzzles$bell$en extends Translations$stories$stage$puzzles$bell$fr with PuzzleText {
  _Translations$stories$stage$puzzles$bell$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Announce the three parts that enter after dawn.';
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
  String get prompt => 'Set each row to its performer’s entrance.';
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
  String get prompt => 'Rehearsal. Turn off the three follow-spot lamps.';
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
  String get prompt => 'The Mask steals the parts left in the shadows. Reproduce the lighting from the prompt book.';
  @override
  List<String> get labels => [
    'Stage left',
    'Centre',
    'Stage right',
  ];
}

// Path: stories.stage.puzzles.model
class _Translations$stories$stage$puzzles$model$en extends Translations$stories$stage$puzzles$model$fr with PuzzleText {
  _Translations$stories$stage$puzzles$model$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt =>
      'Three pulls control the model’s footlights. A pull flips its lamp and the ones touching it. On the base, two burn marks, one stage left, one stage right. The middle must stay dark.';
  @override
  List<String> get labels => [
    'Stage left',
    'Middle',
    'Stage right',
  ];
}

// Path: stories.stage.puzzles.seam
class _Translations$stories$stage$puzzles$seam$en extends Translations$stories$stage$puzzles$seam$fr with PuzzleText {
  _Translations$stories$stage$puzzles$seam$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'The seamstress was there the night Lise disappeared. Which detail of her statement splits the part in two?';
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
    '“In the dressing room. She asked me if I could redo the sleeve. She was talking very quietly. We heard the first applause through the wall.”',
    '“There was only one moon coat, but I had sewn two linings. I always kept a spare. One night, the whole spare vanished.”',
    '“The rush of the storm, then footsteps. The first spectator shouted ‘The Moon!’ before I’d cut the last thread.”',
  ];
}

// Path: stories.stage.puzzles.testimony
class _Translations$stories$stage$puzzles$testimony$en extends Translations$stories$stage$puzzles$testimony$fr with PuzzleText {
  _Translations$stories$stage$puzzles$testimony$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'The box-office woman saw the Moon enter that night. Compare her memory with the seamstress’s statement and her swatch book.';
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
    '“The Moon, on her marks, to the second. Lise never missed an entrance.”',
    '“Her silver coat. When she turned, I saw the lining shine. Silk, perfectly smooth.”',
    '“Nobody. The house applauded an empty circle of light.”',
  ];
}

// Path: stories.stage.puzzles.coat
class _Translations$stories$stage$puzzles$coat$en extends Translations$stories$stage$puzzles$coat$fr with PuzzleText {
  _Translations$stories$stage$puzzles$coat$en._(TranslationsEn root) : this._root = root, super.internal(root);

  final TranslationsEn _root; // ignore: unused_field

  // Translations
  @override
  String get prompt => 'Choose the three linings in their order on the table.';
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
  String get prompt => 'Copy Lise’s sheet onto the cue sheet: one prop per beat.';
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
  String get prompt => 'Dance the real phrase, swapping the sides of the reflection.';
  @override
  List<String> get labels => [
    'Stage left',
    'Bow',
    'Stage right',
  ];
}
