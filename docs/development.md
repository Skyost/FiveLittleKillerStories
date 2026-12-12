# Developing Five Little Killer Stories

## From script to screen

| To change… | Start here |
| --- | --- |
| Access conditions, items received, recipes or a puzzle’s answer | `assets/stories/<tale>.json` |
| A line of dialogue, a clue or an item’s displayed name | The matching file in `assets/languages/<locale>/` (tales are in `stories/`), then `dart run slang` |
| Movement, camera, lighting or hiding places | `lib/ui/side/`. The lantern and prowler rules live in `lib/adventure/prowler.dart`, the light and door rules in `lib/adventure/stage.dart` |
| The bag, the notebook, travelling and dialogues | `lib/ui/investigation/` |
| The guide, credits, settings, licences and tale selection | `lib/ui/menus/`. The title screen and the final scene share the credits in `assets/languages/<locale>/credits.json`. The credits link to the same licence notices as the settings. |
| A mechanism | Its rules in `lib/adventure/mechanism.dart`, with a `PuzzleKind` type, its panel in `lib/ui/puzzles/devices.dart` and its controls in `lib/ui/puzzles/controls.dart` |
| A confrontation | Its rules and data in `Duel` and `Confrontation` (`lib/adventure/confrontation.dart`), its presentation in `lib/ui/duel/`. Help holds the full exchange and rules while the arena accepts the first move immediately |
| The campfire and its seated characters, the prologue of a new game and the tale openings | `lib/ui/camp/`. The prologue texts are under `prologue` in the translations. Each opening says who the player is, what happened and what they are looking for |
| Reading a save, the language preference or native sound | `lib/platform/campaign_store.dart`, `lib/platform/language.dart` and `lib/platform/soundscape.dart` |

`main.dart` picks the language, loads the tales and the six stage files, opens the save, then builds `GameApp`. The `Session` phase decides whether the player is back at the fire, exploring a room, facing the storyteller or choosing an ending. The camera works in pixels along the floor. When the player reaches an object or a door, the scene hands `Session` the matching cell of `world.targets` or `world.passages`. Those cells are still used to check interactions and to resume a game.

### Playing a scene

The walk from the bus uses the existing clearing and its empty sixth seat. `lib/ui/camp/cinema.dart` times the individual cuts and subtitles on the eight-frame clock. The first five crossings are reversible in `walk_on.dart`. The two sides of the radio room at dawn share those controls. Letting go, reversing direction and replaying from the notebook must never commit a decision. Starting a tale, rejoining the fire and taking a newly opened passage are player actions. The dawn check is local to the opening, so reopening that checkpoint lets the player choose any friend again.

At the fire, `camp/conversation.dart` frames the clearing and keeps speech separate from the controls. `_CampVisitState._lines` assigns each line to a seat. The selected friend still determines the questions when someone else answers. Advance the exchange on input and reset it when the player walks away. Every speech bubble, on the set, at the fire and in an interview, draws `_BubbleCard` from `side/witnesses.dart`. `_lines` splits a long reply with `_Speech.paginate`, as on the set, so one bubble never holds more than about a hundred characters; a single line that waits for a choice stays under about 130. The transient line index and gestures never enter a save. The approach tile is beside the log so the player can see the speaker’s hands.

In the first five tales, the published discovery IDs `threshold` and `restore` select the crossing and the revelation. The discovery is saved before the scene. The notebook uses the same shot without a travel callback. The first call to dispatch still requires the ticket, map and lieutenant. Its objective and hint follow the evidence in the save, independently of discovery order.

A discovery with a line in `staging.lines` or a witness greeting plays that speech once on the set. When the discovery has a document, an illustration, an item or is an unsettling detail, its field note opens after the last bubble. Otherwise the first inspection skips the written account and the HUD says it is in the notebook. Keep the text for the notebook and later inspections. The Prompter can still hand over his page after speaking. A bubble turns on a tap, E, Enter or Space, or after a reading delay. Delay any travel shortcut until the last bubble has gone. Pickups, passage notices and warnings use the HUD.

`investigation/interview.dart` keeps the actors in the room. Question, evidence and conclusion choices update a local `Mechanism`. The operator and Blanc’s final exchange use the same camera with sequence controls. Check the refusal and the final reply as well as a cancellation. A witness repeats a pending request or gives a closing line according to `waitsFor` and `settledBy` in the tale file. `onSet` gives a sequence puzzle the same staging. The bag’s evidence list, a witness calling the player over (`hailsAfter`) and an observer’s reaction to a document (`inquiry.reactions`, keyed like `staging.lines`) also come from the data, never from tale IDs in the interface.

Use `staging.lines` for spoken reactions, keyed by tale and discovery IDs joined with an underscore. A line belongs to the hero unless `staging.voices` names a speaker at the object. Write speech without quotation marks. Keep inscriptions on the document and in the discovery text. Use `brief` for straightforward pickups. Keep the specific discoveries or clue pairs behind each `Session.insights` entry in sync with its category and both translations. The five exchanges in `camp/return.dart` carry the central mystery even when the player skips every optional detail.

`side/consequences.dart` draws a discovery’s immediate effects and their lasting states on the same set. `side/omens.dart` follows movement in room coordinates. It drops the echoes when a hunt begins. None of these effects owns campaign state.

Opening and closing subtitles follow one timing mark per non-empty line in `_FilmState`. Keep translated line breaks aligned with the marks. The full copy is available from the book throughout the scene. The return cut has its own mark so that the friends can take turns around the fire. The first crossing uses the same 128 frames in both directions and in the notebook. In play, the opening runs up to `_Negative.contact` and waits for input. The notebook runs straight through. All cues are relative to the position on the film.

`side/witnesses.dart` describes short walks within a single visit. A moving actor's position feeds the drawn target, interaction distance and approach destination. The initial exchange is optional. During a pursuit, a conversation or an open panel, the walk pauses. A new visit and a saved checkpoint use the original room layout. Check that actors passing in front of cover remain tappable.

The driver and the opening taunts use named speech bubbles. On a narrow forest board, keep Jason’s name and words together above the rules so the grid stays visible. Only a live change from exploration to a confrontation plays the entrance in `duel/entrance.dart`. The first action cancels the insert. A retry or a restored checkpoint uses the saved encounter directly. Verify both transitions with animations enabled as well as running the reduced-motion campaign.

After changing a vignette, run `python tool/draw_performances.py`. After changing a sound, run `python tool/draw_foley.py`. Check the opening, the final pose with reduced motion, replay, skipping and the direct passage button in both orientations.

### Playing back the vigil

`adventure/vigil.dart` defines the positions on the three props and the recording. Only confirming the right position calls the existing return or witness action. A wrong answer, a selected column and a playback position stay local. `FireCircle` derives the friends’ reactions from the saved questions and current chapter. Chapter replays can use earlier answers without anticipating later tales. The seat positions used by pathfinding remain fixed.

At eight frames per second, the first twenty frames of each opening form the transition from the clearing. They share the original subtitle and skip clock. The five sounds recur in order in the first five rooms at dawn. The double samples world coordinates, direction and walk pose every 60 ms while the player moves, with less delay from room to room. Hiding, a hunt, a room change or reduced motion removes the moving copy. A delayed image never controls movement or activates a target.

`_Finale` starts inside the saved outcome. It can replay or skip without touching the session. Each window reflection reads one story ID from `Session.memories`. The umbrella and thread use `Session.understood`. Reduced motion keeps the full account visible. Run `flutter test test/vigil_test.dart` to check the props, interrupted playback, mirrored walk and saved outcomes.

### Translating the game

See [Translating](translating.md). Any new text goes into the matching file of every language under `assets/languages/`, followed by `dart run slang`.

### Adding an item to combine

1. Give a discovery an `item` key, an English camelCase identifier such as `litTorch`. In `recipes`, list the keys of the two parts and of the result. A result can be part of another recipe.
2. Add its captions under `items` and the assembly sentence under `recipes`, in the chapter’s translations. The keys of items already published appear in saves.
3. Draw its icon under the same key in `tool/draw_items.py`, then run `python tool/draw_items.py`: the bag shows `assets/items/<key>.png`. On the discovery that uses it, `tool` asks for one specific item and `tools` accepts several solutions.
4. Update the route in `test/walkthrough.dart`. Cover an assembly attempted in the other order, resuming after an intermediate step and, for an optional recipe, finishing the chapter without it.

The bag is rebuilt from the discoveries and the history of assemblies. The loader applies the recipes in the order in which they succeeded. That is how a loaded viewer comes back without the negative it consumed reappearing.

### Adding an unsettling detail and a question at the fire

1. Mark the discovery with `"clue": true`. No other discovery may require it. It stays optional and counts in “Tales heard”. The player keeps it until a new game, under the key `<tale>.<discovery>`.
2. In `talks`, at the root of the tale, add a question asked at the following fire. `camper` is the friend’s seat in `camp.names`, from 0 for Freddy to 4 for Adrian. `clue` optionally names the detail that makes the question appear.
3. Write the question and the answer in `camp.talks`, under the key `<tale>_<question>`. Use `camp.responses` for additional turns. An optional `note` sums up the contradiction and joins the notebook once the question has been asked.
4. A witness can have several conversations in a row: `followUp` accepts a list. Once the usual conversation is over, the first follow-up whose conditions are met and which has not happened yet replaces it.
5. Place the detail in the set: for the film noir, add it to `assets/exploration/stages/noir.json`; for the other tales, call `spot(room, '<discovery>', x, y, zone)` in the room’s function, then regenerate.

### The Prompter

The Prompter (sprite `prompter`) waits once in each of the five tales, as a witness whose discovery `prompter` is marked `"cameo": true`. Keep the meeting optional: nothing may require it. `Session.cameos` remembers the tales where he was met until a new game, and the notebook shows his pages under “The prompter’s notebook”. On the morning road he is a `curtainCall` witness: `Session.present` only shows him once every tale’s meeting has happened. He does not keep a tale’s killer out of the room the way other witnesses do. His lines follow the exception described in [the story bible](story-bible.md#the-prompter).

At the cutting lathe, the engineer’s answer interrupts the broadcast. The `fireside` phase keeps the room and the position. The notebook keeps the selected testimony and the significance of the fourth knock. Replaying the knocks leaves the witness unchanged. When all fifteen details are found, `Session.understood` adds the exchange beginning with `endings.understood` on the way to the headlights and `endings.farewell` to the bus ending. For each new interview, add the question indices and the conclusion offset by the number of questions to `controlScripts`. List the independent detail choices in `exhibits` in `test/walkthrough.dart`. Play the route with no optional discoveries as well as the full campaign.

### Tuning a tale’s hunt

The monster doesn’t prowl from the start. In `assets/stories/<tale>.json`, the `hunt` object gives the discovery that alerts it (`from`), the one after which it gives up (`until`) and the places it may enter (`rooms`). It never enters a room where a witness is present, nor the confrontation room. The sentences that announce the start and the end of the hunt are under `explore.huntStart` and `explore.huntEnd` in the translations. The first one also names the places concerned: the notebook repeats it under “Someone’s looking for you” for as long as the hunt lasts. These states are derived from discoveries, so no save changes. The sixth tale has no hunt.

The monster keeps its storyteller’s costume, darkened like a silhouette against the light. Out of any light, only its outline shows. The player runs at 1.32 times walking speed during the warning and active pursuit. Footsteps and stride frames still follow distance travelled. During a search, the prowler can pause for 850 ms at a nearby hiding place. Whether the prowler saw the player hide remains the deciding factor.

## Changing a set

Room backdrops are drawn by `tool/draw_side_rooms.py`. Furniture, doors, lamps and far silhouettes are shared pieces in `tool/side/props.py`, drawn in grey and recoloured with each tale’s ramp. For Freddy’s tale, the interactive positions are written by hand in `assets/exploration/stages/noir.json`. For the five other tales, each room’s function in `tool/side/<tale>.py` places the set, the doors, the witnesses and the objects at once. `ROOMS` maps those functions to the place IDs. The generator writes the backdrops and their positions in the order of the script.

From the project root, with Python and Pillow, these commands rebuild the film noir and the circus respectively.

```sh
python tool/draw_side_rooms.py
python tool/draw_side_rooms.py circus
```

After the room images are up to date, run `python tool/draw_set_motion.py`. Each `@strip` in that script gives the backdrop, crop, frame count and timing. Keep the crop clear of changing evidence or tie its lifetime to the discovery that changes it. Verify the scene with reduced motion, when only the original room is visible. The [stage format](story-format.md#stage-file) describes the timing fields.

For a single loose prop in an outdoor set, draw the rest of the room first. Store the discovery ID and a copy of the empty set in `room.meta['pickup']` before drawing the prop. The generator saves both versions and writes `backdropsAfter`. The circus coin and the radio reel use this convention. Freddy’s alley lists both variants by hand.

`--all` rebuilds all six chapters. After a costume change, run `python tool/draw_people.py` for the portraits and the campfire, then `python tool/draw_side_people.py` for the side-view characters. Run `python tool/draw_performances.py` for gestures, working witnesses and Jason’s firewood. Rebuild each affected playable character’s chapter for their hiding poses. Rebuild the circus if the change affects the characters on the negative. Sound effects are rebuilt with `python tool/draw_foley.py`. The public generators are described in [tool/README.md](../tool/README.md).

The floor is at row 112 (`FLOOR`). A character is 43 px tall, but the big head takes up a third: hands and crotch are around 15 px, the belt around 17 px, the shoulders around 26 px. Furniture is measured against that body:

| Element | Height above the floor |
| --- | --- |
| Table, desk, dressing table | 16 px (top at `FLOOR - 16`) |
| Counter, workbench, music stand, console | 18 to 20 px |
| Chair | seat at 10 px, back at 22 px (`chair`) |
| Mannequin | shoulders at 31 px (`mannequin`) |
| Clothes rack | rail at 42 px, clothes from 24 to 32 px |
| Door | 46 px |

Use `underBed` for a hiding place beneath a mattress. The actor kneels in front of the bed, then slides into the gap below the lowest rail. Check both approaches with the character's headwear visible during the kneel and hidden once underneath.

An object resting on furniture moves down with it, and so does its interactive position. Nothing may float: a lamp hangs from a cord, a wire hangs from hooks or posts, a device rests on a stand or an arm.

## Application identifiers

Android, iOS, macOS and Linux use `fr.skyost.fivelittlekillerstories`. The Android APK published in 0.1.0 used `fr.skyost.fivelittlekillerstories.side`. Android installs the two packages separately and keeps each package’s saved games in its own storage.

## Checking a change

`flutter analyze` and `flutter test` cover the rules, the saves, the translations and the campaign played through the interface. The tests play in English: `test/flutter_test_config.dart` sets the language for the whole suite, so interface tests find buttons by their English caption, and only the tests about switching language use French. `test/prowler_test.dart` checks the lantern and the prowler without widgets, and `test/support.dart` sets up the window and the reduced animations of the interface tests. `test/side_view_test.dart` checks, among other things, the doors, the hitboxes, the reading of a dark scene and the continuity of footsteps. For a visual change, also look at the place in a small landscape window and in a tall window, in both languages.

To check sound and real disk writes, run `flutter test integration_test/device_test.dart -d linux` on an isolated virtual display. The test uses its own save key. The full native playthrough runs with `flutter test integration_test/campaign_test.dart -d linux`. On the Web, serve `build/web` over HTTP and play in a headless browser. Until Flutter paints its first frame, `web/index.html` shows a loading screen, and `web/flutter_bootstrap.js` reports each startup step and any failure to it; block `main.dart.js` to see the retry button.

Version 1 saves accept an optional `sideX` abscissa, in backdrop pixels. Older checkpoints use the cell and the last discovery made there. Entering through a door records the position of the opposite threshold.
