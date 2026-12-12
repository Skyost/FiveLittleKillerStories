# Story format

Each of the six chapters is described by two JSON files and a translation table:

| File | Describes |
| --- | --- |
| `assets/stories/<tale>.json` | The rules: rooms, what can be examined, what it requires and gives, puzzles, recipes, the hunt |
| `assets/exploration/stages/<tale>.json` | The picture: where each door, object, witness, hiding place and lamp sits in the side-view backdrop |
| `assets/languages/<locale>/stories/<tale>.json` | Every word shown to the player |

The tales are `noir`, `stage`, `forest`, `circus`, `radio` and `dawn`, in campaign order. **Place IDs, discovery IDs, item keys and the order of rooms are stored in players’ saves.** Never rename or reorder them; add new ones instead. Item keys are English camelCase identifiers, such as `litTorch`.

## Tale file

```json
{
  "id": "noir",
  "hunt": { "from": "badge", "until": "restore", "rooms": ["office", "kitchen"] },
  "rooms": [ … ],
  "recipes": [ { "parts": ["Torche vide", "Pile"], "result": "Torche allumée" } ],
  "milestones": [ { "id": "phone" }, { "id": "door" } ],
  "talks": [ { "id": "crockery", "camper": 0, "clue": "crockery" } ]
}
```

| Key | Meaning |
| --- | --- |
| `hunt` | Optional. The discovery that wakes the monster (`from`), the one after which it stops (`until`) and the rooms it may enter. Absent from `dawn` |
| `rooms` | The places, in the order used by saves and by the travel menu |
| `recipes` | Two item keys and the item they make |
| `milestones` | The discoveries shown as objectives, in story order. Their captions are under `objectives` in the translation |
| `talks` | Questions asked at the next fire. `camper` is the friend’s seat (0 Freddy to 4 Adrian); `clue` optionally names the discovery that unlocks the question |

### Room

```json
{
  "id": "office",
  "gate": "",
  "surface": "wood",
  "actions": [ … ],
  "residents": [ … ],
  "world": { "rows": [ … ], "spawn": 231, "targets": { "map": 69 }, "passages": { "0": [247, 248] } }
}
```

| Key | Meaning |
| --- | --- |
| `gate` | The discovery that opens the way to this room, or `""` |
| `surface` | Floor material for footsteps: `wood` (default), `stone`, `earth` or `metal` |
| `actions` | The discoveries made here |
| `residents` | The witnesses present |
| `world` | The original top-down grid. `#` is an obstacle and `.` open ground; `spawn`, `targets` (discovery → cell) and `passages` (room index → threshold cells) are cell indices. It still identifies targets and doorways in saves |

### Discovery

| Key | Meaning |
| --- | --- |
| `id` | Stable save key |
| `needs` | Discoveries required first. The translation’s `hint` explains what is missing |
| `tool` / `tools` | An item key, or several accepted ones, to hold in hand |
| `item` | The item key received |
| `brief` | Show the first discovery as a short notice while walking instead of a field note. Use only for simple pickups. The notebook and subsequent inspections keep the full text |
| `offerTool` | Offer to take a single matching key from the bag when the player reaches the lock and all other prerequisites are met. Leave unset for deduction puzzles |
| `puzzle` | A mechanism to solve, see below |
| `clue` | An optional unsettling detail, kept between tales |
| `cameo` | The tale’s optional meeting with the Prompter, kept between tales. It is not a clue and does not change the ending |
| `evidence` | The bag lists the discovery under evidence, so the player can handle its document again |
| `secret` | The tale’s personal keepsake |
| `finish` | Success opens the duel or the final choice. The discovery text leads into the next scene. If this is the resident’s first interaction, their greeting follows the text before the duel rules |
| `escape` | The player reaches the safe ending (dawn only) |

The scene caption uses the discovery’s translated `name`. Supply a translated `target` in both languages when the name describes the solution. For example, the paper on the floor can be recognised before the player works out how to read it.

The ferrywoman’s `passenger`, the tailor’s `convoy` and the engineer’s `curfew` interviews are milestones. Each needs its witness’s first conversation and the supporting evidence. The following mechanism and the final discovery both require the interview so a player who solved the mechanism in an older save can still return for the missing testimony. A missing interview supplies its own hint before the mechanism’s hint.

### Puzzle

| Key | Meaning |
| --- | --- |
| `kind` | One of the `PuzzleKind` values in `lib/adventure/story.dart`: `sequence`, `interview`, `measure`, `dials`, `coupled`, `lights`, `carousel`, `mosaic`, `path`, `rails`, `vanes`, `roll`, `shunt`, `contact`, `receiver` |
| `answer` | The configuration, order or choice that solves it |
| `testimony` | For interviews, the question indices the player must hear before bringing out evidence |
| `exhibit` | Index of the one detail in `inquiry.cases` that supports the deduction |
| `samples` | Indices the player must inspect before presenting a detail. Empty for single comparisons. The two recordings require all three passages |
| `start` | The initial configuration, when it matters |
| `grid` | Rows of a trail, a track plan or a punched roll |
| `image` | The picture of a `mosaic`, in `assets/puzzles/` |
| `onSet` | Play a `sequence` with the actors in the room, like an interview, instead of on a device sheet |

The labels, positions, replies and prompt are in the translation, under `puzzles`. Their lists must keep the same length in every language, since `answer` refers to them by index.

An interview uses one discovery ID throughout. Keep that ID unique across `inquiry.cases`. Each question has a reply. The three exhibit details have a stable order in both languages. The correct conclusion is an index into `positions`, independent of the detail index. A wrong conclusion clears the presented detail and leaves earlier testimony available. Only accepting the closing reply records the discovery.

### Resident

| Key | Meaning |
| --- | --- |
| `sprite` | The costume, from `assets/exploration/actors/` |
| `action` | The discovery opened by talking to them |
| `followUp` | Later conversations, in order, once their conditions are met |
| `leaves` | The discovery after which the witness has left |
| `curtainCall` | The witness only appears once the player has met the Prompter in every tale that has a `cameo` |
| `waitsFor` | The discovery the greeting asks for. Until it is made, talking to the witness again repeats the greeting |
| `settledBy` | Discoveries that end the witness’s part. Once all are made, they say `inquiry.after` under their sprite instead of their aside |
| `hailsAfter` | After this discovery, the witness calls the player over and the hero walks to them, until they have spoken |
| `poseOffset` | Shifts the idle animation so witnesses don’t blink in sync |

## Stage file

```json
{
  "rooms": [
    {
      "width": 416,
      "backdrop": "stage-foyer",
      "spawn": 60,
      "doors": { "1": { "x": 28 }, "2": { "x": 388, "kind": "edge" } },
      "spots": { "stub": [142, 80], "bill": [228, 40, 210, 40, 246, 82] },
      "residents": { "usher": [166, 0, 3] },
      "hides": [[86, 0, 40]],
      "lights": [[298, 48, 52], [388, 70, 30, "cold", "breaker"]]
    }
  ]
}
```

Rooms are listed in the same order as in the tale file. Positions are pixels from the left of the backdrop; rows are pixels from its top, and the floor is row 112.

| Key | Meaning |
| --- | --- |
| `width`, `backdrop` | Size and image (`assets/exploration/rooms/<backdrop>.png`) |
| `backdropsAfter` | Alternate images keyed by the discovery that changes the room |
| `spawn` | Where the player appears without using a door |
| `weather` | `rain`, `fog`, `spray`, `ash`, or `clear` (or nothing) |
| `ambience` | Small animations drawn over the room: `motes` (dust in each lamp’s glow), `moths` (around the first lamp), `sparks` (crackling at the lamps), `leaves`, `fireflies`, `drips`, `confetti`, `petals`, `stars`, `birds` and `lightning` |
| `dark`, `litBy` | Whether only lamps and the lantern show the room, and the discovery that brings the light back |
| `doors` | Keyed by the index of the room they lead to. `kind` is `back` (default), `edge`, `up` or `down`. A back door’s `style` can be `panel` (default), `glass`, `hatch`, `velvet`, `flap` or `arch`. It determines how the opening and handle move |
| `spots` | Keyed by discovery: `[x, markerRow]`, optionally followed by the left, top, right and bottom of the painted object. A further four coordinates give a separate touch area for a reflection |
| `residents` | Keyed by sprite: `[x, row, facing]`, facing 1 for right and 3 for left |
| `hides` | `[x, row, width]` of each hiding place |
| `lights` | `[x, y, radius, tint, offAfter]`: tint `warm`, `cold` or `red`, and the discovery that turns the light off |

When a destination’s `gate` is painted at the same x coordinate as its door, the two share a single focus stop and hit area. The lock responds until the gate opens, then the whole area takes the passage.

The generated file `assets/exploration/motion/sets.json` lists the moving parts of each backdrop in paint order. Each entry names a horizontal PNG strip and gives its rectangle (`x`, `y`, `width`, `height`) and number of `frames`. The scene clock counts eighths of a second. `delay` precedes the first frame, `hold` sets the duration of each frame and `gap` separates loops. A strip marked `once` ends on the original artwork unless `stay` keeps the last frame.

`after` and `until` refer to discoveries in the current tale. A `trigger` plays the strip after the first reading of that discovery closes. A `revisit` requires a return to the room. One-off strips without either condition play on the first visit only. The game tracks these visits in memory and clears them for a new campaign or chapter replay.

For five of the six tales, the stage file is written by the room generators; see the [development guide](development.md#changing-a-set). Freddy’s `noir.json` is maintained by hand.
