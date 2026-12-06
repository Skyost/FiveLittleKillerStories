/// Confirmed player routes used for regression playthroughs. Numbers are button
/// indices in presentation order. The answers are independent of story JSON.
library;

import 'package:five_little_killer_stories/adventure/story.dart';

/// Ordered scene discoveries. Tokens beginning with & assemble the named item.
const walks = [
  'blanc lieutenant ticket map phone torch clip class umbrella cell key letter crockery door uv shutters foot keepsake &litTorch breaker negatives latch frames &wholeClassPhoto badge mirror threshold spool rose clock jar bath caption signals dispatch camera restore chair alibi show',
  'bill stub bouquet cloak voice bell moon chalk mirror &magnetOnLace hem &wholeTicket lift marks score diagram practice reed piano lise bench threshold model cast audience seam lining coat testimony &liseBouquet foley cue steps restore tribute final',
  'sign ribbon boots clapper fish compass ledger &strappedCompass drawer keepsake cross whistle bark call bearings scope tally threshold vest ferry passenger depth level wind seed seedling plant heights strap &strappedClapper restore lure final',
  'poster coin till puppet thread diary palette frame &hangingSou photo pendulum stools rehearse umbrella strip box nose glass name threshold photographer &viewer ticket pipes song &loadedViewer tailor convoy silks wagons horse wagon restore &emilePortrait gift final',
  'plate spool buoy window tape headset switch &lakeReel deck catalog cabinet voices manual tune weather &patchCord mic chair threshold engineer curfew wax calls jack &watchHeadset patch pulse pulsecode envelope letters restore final',
  'lamp cell &litTorch page embers play map cross reflection wheel label radio exit',
];

/// Finds a walkthrough assembly by its result, independently of catalogue order.
Recipe walkthroughRecipe(Story story, String token) {
  final String result = token.substring(1).replaceAll('_', ' ');
  return story.recipes.singleWhere((recipe) => recipe.result == result);
}

/// Deliberately wrong intermediate configurations must remain retryable. One
/// base-36 digit per press, so a punched roll can reach its later holes.
const controlScripts = <String, Map<String, String>>{
  'noir': {'phone': '1', 'alibi': '0135', 'show': '210', 'rose': '015', 'bath': '043404', 'dispatch': '1103', 'restore': '1034763478'},
  'stage': {'testimony': '014', 'bell': '210', 'score': '0001122222', 'practice': '02', 'final': '2', 'model': '02', 'seam': '013', 'coat': '210', 'cue': '2156b', 'restore': '0122'},
  'forest': {'passenger': '014', 'cross': '11211222', 'bearings': '01112', 'final': '221300112110', 'ferry': '014', 'level': '04', 'plant': '20002'},
  'circus': {'convoy': '013', 'till': '1111111', 'rehearse': '1', 'box': '0146b', 'final': '10', 'photographer': '013', 'song': '0246a', 'wagons': '0112', 'restore': '01'},
  'radio': {'curfew': '014', 'switch': '012', 'cabinet': '00011111112', 'tune': '00112', 'final': '0122', 'engineer': '014', 'patch': '2203', 'pulsecode': '000112222', 'restore': '0323'},
  'dawn': {'play': '0', 'cross': '11211222', 'wheel': '1', 'radio': '014'},
};

/// Chosen moves for taking the forest bell to the exit.
const woodWalk = [1, 1, 0, 0, 1, 1, 1, 4, 0, 0, 0];

/// Resolves an authored hotspot to a location.
int located(Story story, String id) => story.rooms.indexWhere((room) => room.actions.any((action) => action.id == id));
