# Game asset generators

The game loads the finished art and audio from `assets/`. Run these scripts when changing a set, an icon, a character or a sound. Each command overwrites its own output files. Run the examples from the project root.

| Command | What it builds | Output |
| --- | --- | --- |
| `python tool/draw_people.py` | Seated and standing campers, the forest shadow, witness portraits and Freddy’s hat handoff | `assets/figures/`, `assets/portraits/`, and the two handoff sheets in `assets/camp/` |
| `python tool/draw_side_people.py` | Side-view actors, including their walking and interaction poses | `assets/exploration/actors/` |
| `python tool/draw_side_rooms.py --all` | The backdrops and hiding poses of all six tales, the five generated stage layouts, Jason’s board floor and the circus photo proofs | `assets/exploration/rooms/`, `assets/exploration/covers/`, `assets/exploration/stages/` (except `noir.json`), `assets/puzzles/` |
| `python tool/draw_performances.py` | Playable gestures, running, working witnesses, Jason feeding the fire and the cast of the cinematic scenes | `assets/exploration/motion/{gestures,work,firewood,vignettes}.png` |
| `python tool/draw_set_motion.py` | Moving scenery, its timing and the three loose pickups, from the finished rooms | Other strips and `sets.json` in `assets/exploration/motion/` |
| `python tool/draw_items.py` | The 16 × 16 bag icons | `assets/items/` |
| `python tool/draw_app_icon.py` | The camp’s flame animation and the application icons | `android/`, `ios/`, `macos/`, `windows/`, `linux/` and `web/` icons, `docs/icon.png` and the Web loading fire, plus `assets/camp/flame.png` |
| `python tool/draw_camp_motion.py` | The map of the clearing’s pines and lake for the wind shader | `assets/camp/clearing-motion.png` |
| `python tool/draw_foley.py` | Two footsteps per surface, discovery, doorway and telephone sounds, the five opening effects and the coastal radio callsigns | `assets/audio/*.wav` |
| `python tool/music/render.py --soundfont /path/to/FluidR3_GM.sf2` | The six instrumental tale scores from the MIDI files in `tool/music/` | `assets/audio/{noir,stage,forest,circus,radio,dawn}.mp3` |

## Setup

Use Python 3.10 or later. The foley generator uses the Python standard library. The art generators also use Pillow. To install Pillow in a local environment on Linux or macOS, run

```sh
python -m venv .venv
source .venv/bin/activate
python -m pip install Pillow
```

On Windows, activate the environment in PowerShell with `.\.venv\Scripts\Activate.ps1`. Each script accepts `--help`.

## Changing a character

Start with `PEOPLE` in [people_art.py](people_art.py). It defines the palette, clothing, hair and props shared by the camp and side-view sprites. For a costume change, run `draw_people.py`, `draw_side_people.py` and `draw_performances.py` in that order. For a change to the side-view walk alone, run the side-view generator.

The camp uses eight 48 × 56 frames per direction. Camp and side-view figures use the same head and clothing drawings at the same pixel scale. The extra space in the camp cells accommodates bent knees and hand-held props. Dialogue portraits use six front-facing poses at close-up scale. Side-view actors use ten 32 × 48 frames per direction, with the four walking poses in columns 6–9 (counting from zero). The camp generator reads the stories in [assets/stories/](../assets/stories/) to select witnesses who speak in a field note.

## Changing a sound

[draw_foley.py](draw_foley.py) writes mono, 16-bit WAV files at 22,050 Hz. Footsteps use a fixed seed for each surface and foot. The receiver puzzle’s `grid` in [radio.json](../assets/stories/radio.json) supplies the dots and dashes for each callsign. After changing a pattern, rerun the sound generator to keep the recording in step with the in-game indicator.

The camp MP3 and the two illustrations made with ImageGen (the clearing and the depot puzzle) are supplied ready to use.

## Changing a tale's music

Open the tale's `.mid` file from [music/](music/) in a sequencer. Each file contains one complete loop, with named instrument tracks, a tempo map and section markers. Keep the end of the last bar when exporting, including any rests. MIDI channel 10 carries percussion.

To render a score, install the FluidSynth shared library, the FluidR3 GM SoundFont and FFmpeg with `libmp3lame`. Install the Python packages in your local environment. The example below renders Freddy and Adrian.

```sh
python -m pip install mido numpy pyfluidsynth
python tool/music/render.py --soundfont /usr/share/soundfonts/FluidR3_GM.sf2 noir radio
```

Omit the tale IDs to render all six. The renderer plays a full pass before recording so reverberation carries over the loop boundary. It applies a constant gain to keep the themes close to the camp's level. The game ships the recordings and the [instrument bank's licence](../assets/audio/FluidR3-LICENSE.txt).

## Changing a set

Each tale has a module in [side/](side/). Its `ROOMS` table maps the place IDs of the tale to drawing functions. The floor is at pixel row 112.

- [tiles.py](side/tiles.py) holds the colour ramps and draws walls, wallpaper and floors. `tint` maps a grey piece onto the active tale’s ramp.
- [props.py](side/props.py) draws the shared pieces: doors, furniture, lamps, windows, frames, crates, the hollow trunk and the far silhouettes. Each piece is drawn in grey levels, where `tone(n)` lands on step `n` of the twelve-step ramp, and `glow(n)` on the warm accent when the piece is stamped with `warm=True`. Keep a piece’s size when redrawing it: the stage files place doors, objects and hiding places against it.
- [scenery.py](side/scenery.py) provides outdoor scenery and the placement helpers (`door`, `spot`, `resident`, `hide`, `light`).
- [hiding.py](side/hiding.py) draws the hiding strips. Paint the shelter on the surface returned by `with hide(room, x, width, motion) as front:`. In the hand-placed noir rooms use `with room.foreground(motion) as front:` in the same order as the room’s `hides` list. Select `duck`, `crawl`, `brush`, `fabric`, `sidestep`, `wardrobe` or `shadow` to fit the painted object. The chapter generator writes the two approach directions for each shelter into `assets/exploration/covers/`.

For Freddy’s tale, edit the drawing in [noir.py](side/noir.py) and the interactive positions in [noir.json](../assets/exploration/stages/noir.json), which is maintained by hand. In the other modules, `AMBIENCE` lists the small animations of each room (see the [stage format](../docs/story-format.md)). For the other tales, set each prop, witness and doorway in its room function: rebuilding writes the PNGs under `assets/exploration/rooms/` and the matching JSON under `assets/exploration/stages/`. The room order comes from [assets/stories/](../assets/stories/) and is used in saved games, so keep it.

Pass chapter IDs to rebuild only those tales, for example `python tool/draw_side_rooms.py stage circus`. The IDs are `noir`, `stage`, `forest`, `circus`, `radio` and `dawn`; with no argument, Freddy’s tale is rebuilt. Rebuilding `circus` composes the three photo proofs from `assets/exploration/actors/`, so run `python tool/draw_side_people.py` first after a costume change.

Finish with `python tool/draw_set_motion.py` after rebuilding the backdrops. Coordinates in that script are in room pixels, with an exclusive right and bottom edge. Align the hand positions in `lib/ui/side/performance.dart` with the gesture sheet if the pickup poses change.

## Changing a bag icon

[draw_items.py](draw_items.py) draws every icon on a 16 × 16 grid, either as rows of palette letters (`drawn`) or as shapes outlined automatically (`sketch`). Variants of one object share a drawing. The output file name is the item key used in the tale files and in saves, so never rename one.

Rose’s UV lamp uses the same drawing on her filing cabinet and in the bag. After changing `uv_lamp()`, run both `python tool/draw_items.py` and `python tool/draw_side_rooms.py noir`.

## Changing the application icon

The clearing uses the eight poses from `flame()` and a second set for the dying fire. The icon pairs one of those frames with the stone ring from `assets/camp/clearing.png`. The README and Web loading screen show it on transparency. Launchers get a night background. Preview the sizes, then rebuild the strip and icons together.

```sh
python tool/draw_app_icon.py --preview /tmp/icon.png
python tool/draw_app_icon.py
```

The script reads the iOS and macOS sizes from their asset catalogues, so a new Xcode size is picked up automatically.
