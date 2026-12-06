# Art direction and asset sources

The tales are cutaway sets. Rooms are 144 pixels tall and the characters’ feet rest on row 112. The camera follows the player horizontally. The same backdrop is used for exploration and for the thumbnail in the “Places” menu. Changes caused by a discovery, such as Rose’s shutters closing, are described in the tale’s stage file.

Freddy’s office has three versions of the class photograph. Removing the red clip leaves the print in its mount. Taking the print leaves the backing exposed. Rose’s copy shows the sixth child that is missing from Freddy’s print, and the smallest portrait on the landing has the matching sailor collar.

| Shipped asset | Origin and use |
| --- | --- |
| `assets/side/rooms/` | Sets drawn by `tool/draw_side_rooms.py`. Walls, floors, skies and weather are drawn room by room in `tool/side/<tale>.py`; furniture, doors, lamps and far silhouettes come from `tool/side/props.py`. Colour ramps give each tale its identity. The moss floor is used for Jason’s board. |
| `assets/side/actors/` | Sheets drawn by `tool/draw_side_people.py`. Each character has ten poses in four directions, in 32 × 48 pixel cells. |
| `assets/camp/clearing.png` | Original illustration of the clearing made with ImageGen. The campers, the fire, the embers and their shadows are added in game. |
| `assets/figures/` | Characters of the campfire and of Jason’s board, drawn by `tool/draw_people.py` in 48 × 56 pixel cells. |
| `assets/portraits/` | The same script reads the tales’ conversations and draws the six front-facing expressions used in dialogues. Each cell is 48 × 56 pixels. |
| `assets/puzzles/` | The depot illustration, made with ImageGen, is cut into tiles for Freddy’s photo puzzle. The three frames of Émile’s negative are composed from the circus characters. |
| `assets/items/` | 16 × 16 pixel icons drawn by `tool/draw_items.py` in a shared palette with a dark outline. The variants distinguish, among others, the two states of the viewer and the magnet before and after assembly. |
| `assets/audio/` | Ambiences for the tales and the camp, footsteps per floor type and sound effects. `tool/draw_foley.py` also synthesises the three radio call signs from the pulses in the script. |
| `assets/fonts/` | Barlow Condensed and Spectral, with their SIL Open Font License texts. |
| Application icons | A 32 × 32 campfire drawn by `tool/draw_app_icon.py`, which writes the launcher, window and Web icons of every platform (`android/`, `ios/`, `macos/`, `windows/`, `linux/`, `web/`) `docs/icon.png`, and the bare fire of the Web loading screen (`web/icons/campfire.png`). Sizes that are a multiple of 32 keep sharp pixels; macOS gets a rounded tile. |

Every set, prop and icon is drawn by the scripts in `tool/`, which run from a public checkout. No third-party tiles are used. The 2023 scenario and other working files are kept out of the public repository, in `__private_resources/`. The Flutter bundle contains the game assets declared in `pubspec.yaml`.

Lamps, rain, mist and hiding places are rendered above the backdrop. The prowler’s sound is doubled with a visual cue. The three call signs of the message office also have an indicator light and a transcription.

Dimensions, the scripts to rerun and the mapping between a place and its objects are detailed in the [development guide](development.md).

In the prologue, the hat handoff and Freddy’s bareheaded poses are drawn by `opening_props()` in `tool/draw_people.py`, with the same palettes and the same felt hat as the seated characters.
