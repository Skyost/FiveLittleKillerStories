# Art direction and asset sources

The tales are cutaway sets. Rooms are 144 pixels tall and the characters’ feet rest on row 112. The camera follows the player horizontally. The same backdrop is used for exploration and for the thumbnail in the “Places” menu. Changes caused by a discovery, such as Rose’s shutters closing, are described in the tale’s stage file.

The ticket in the gutter, the coin below the circus till and the metal reel on the pier each have a second version of the set after collection. The booth’s blue bulbs frame the jointed puppet and the brass register. The station has two windows on its facade and a third in the water, where the boy speaks into a microphone. Both the facade and the reflection lead to the same observation.

Freddy’s office has three versions of the class photograph. Removing the red clip leaves the print in its mount. Taking the print leaves the backing exposed. Rose’s copy shows the fifth child that is missing from Freddy’s print, and the smallest portrait on the landing has the matching sailor collar.

Interview close-ups reuse the current backdrop and actor sheets. The negatives and height marks share the notebook artwork. Flutter paints the other evidence, traces, staircase and transmitter in `investigation/exhibits.dart` and `camp/return.dart`. The return to the fire reuses the class portrait, the stage and circus actors and the pierced coin.

| Shipped asset | Origin and use |
| --- | --- |
| `assets/exploration/rooms/` | Sets drawn by `tool/draw_side_rooms.py`. Walls, floors, skies and weather are drawn room by room in `tool/side/<tale>.py`; furniture, doors, lamps and far silhouettes come from `tool/side/props.py`. Colour ramps give each tale its identity. The moss floor is used for Jason’s board. |
| `assets/exploration/actors/` | Sheets drawn by `tool/draw_side_people.py`. Each character has ten poses in four directions, in 32 × 48 pixel cells. |
| `assets/exploration/motion/` | `tool/draw_performances.py` draws the playable gestures, running strides and working witnesses on a 48 × 48 grid. The four rows of `vignettes.png` show the Mask, Lise, the ranger and Billy. Jason’s firewood sheet uses the camp’s 48 × 56 grid. `tool/draw_set_motion.py` paints small strips over the original room art and extracts the ticket, coin and spool by comparing the sets before and after each pickup. |
| `assets/exploration/covers/` | One sheet per tale, drawn by `tool/side/hiding.py` from the playable character and the foreground of each hiding place. Each row has seven 48 × 48 pixel frames. The room painter supplies the actual furniture, fabric or foliage that obscures the actor. |
| `assets/camp/clearing-motion.png` | `tool/draw_camp_motion.py` marks the pines in red and the open water in green. `shaders/clearing.frag` shifts only those pixels, one row or column at a time, so the pines lean in the wind and the lake moves. Rerun the script after repainting the clearing. |
| `assets/camp/clearing.png` | The lakeside clearing, painted with ImageGen and fitted to the camp sprites at 600 × 400 pixels. The stone ring is part of the painting. The game adds the campers, their shadows, the flame and drifting sparks. The coach, moving headlamps, dust, road and backpack are drawn on the same grid in `lib/ui/camp/arrival.dart`. |
| `assets/figures/` | Camp and forest board figures in 48 × 56 pixel cells. They share the tale actors’ heads, torsos and pixel scale. Seated knees and hand-held props are posed separately. |
| `assets/portraits/` | `tool/draw_people.py` reads the tales’ conversations and draws the six front-facing expressions used in dialogues. Each cell is 48 × 56 pixels. |
| `assets/puzzles/` | The depot illustration, made with ImageGen, is cut into tiles for Freddy’s photo puzzle. The three frames of Émile’s negative are composed from the circus characters. |
| `assets/items/` | 16 × 16 pixel icons drawn by `tool/draw_items.py` in a shared palette with a dark outline. The variants distinguish, among others, the two states of the viewer and the magnet before and after assembly. |
| `assets/audio/` | The camp ambience, six original tale scores, footsteps and effects. The drop, handclaps, wind, coin, static, tram brakes, replayed footsteps, shutter, receiver and cut-off applause are synthesised by `scene_cue` in `tool/draw_foley.py`. The instrumental recordings use Frank Wen’s FluidR3 GM SoundFont (MIT). The editable scores are in [tool/music/](../tool/music/). `tool/draw_foley.py` synthesises the office telephone’s two bells and the three radio call signs from the pulses in the script. |
| `assets/audio/board.wav`, `bell.wav`, `spin.wav`, `knocks.wav`, `far-clap.wav`, `embers-radio.wav` | Original effects generated with seeded noise, decaying partials and filtered impulses by `signatures()` in `tool/draw_foley.py`. The fourth knock adds a short chime. Freddy reuses the camera shutter. |
| `assets/audio/comparison-0.wav` through `comparison-2.wav` | Original paired samples synthesised in `tool/draw_foley.py`. Each plays the copy followed by the wax original. Filtered noise, breaths, knocks and a ringing decay correspond to the visible traces in `investigation/exhibits.dart`. |
| `assets/fonts/` | Barlow Condensed and Spectral, with their SIL Open Font License texts. |
| `assets/camp/flame.png` and application icons | `tool/draw_app_icon.py` draws eight flame poses at two intensities. It combines one bright frame with the painted stone ring for the transparent README and Web loading icons. Launcher and window icons use a night background. |

Every set, prop and icon is drawn by the scripts in `tool/`, which run from a public checkout. No third-party tiles are used. The 2023 scenario and other working files are kept out of the public repository, in `__private_resources/`. The Flutter bundle contains the game assets declared in `pubspec.yaml`.

Lamps, rain, mist, hiding places and each room’s `ambience` (dust, moths, leaves, fireflies, drips, sparks, confetti, petals, stars, birds or lightning) are rendered above the backdrop. The prowler’s sound is doubled with a visual cue. The three call signs of the message office also have an indicator light and a transcription.

## Music at the fire and in the tales

The camp has its own recording. Entering a tale starts its score, which continues between rooms and into the confrontation. Jason’s score plays more quietly so the distant bell carries. The camp ambience returns between tales until the end of Adrian’s broadcast, when the woods fall silent. At dawn the final choice and its aftermath stay with the piano theme.

| Tale | Score | Arrangement |
| --- | --- | --- |
| Freddy | Rain on the Contact Sheet | A muted trumpet phrases behind the beat over upright piano, bass and brushes. The vibraphone answers the trumpet in the middle eight. |
| Billy | Waiting for the Understudy | Pizzicato strings cue an oboe in triple time. When the stage empties, a cello takes its part. |
| Jason | The Alder on the Far Bank | A wooden flute and fingerpicked nylon strings leave space between phrases in 6/8. Low viola carries the answer across the water. |
| Michael | The Unpainted Smile | Accordion and tuba turn a crooked two-step. A music box takes over in the middle and the bassoon brings the tune back down. |
| Adrian | Return Line | An electric piano sends a phrase into a quieter echo. The bass counts three beats, then two, under gently detuned chords. The receiver’s call signs are separate effects. |
| Dawn | The First Bus | A spare piano slows down the four-note phrase from Freddy’s tale. Viola and a distant horn enter for the middle section. |

Dimensions, the scripts to rerun and the mapping between a place and its objects are detailed in the [development guide](development.md).

In Freddy’s tale, the hat handoff and Freddy’s bareheaded poses are drawn by `opening_props()` in `tool/draw_people.py`, with the same palettes and the same felt hat as the seated characters.

## Camp scale and light

Measure the visible figure at the clearing’s native resolution. A standing camper occupies 39–43 pixels from headwear to soles. The face is about 10–12 pixels wide and a jacket is 13 pixels tall from shoulder to hem. The packs beside the tent are about 15 pixels tall including their handles. The tent is roughly 60 pixels wide and 36 high, with a low entrance that a camper can crawl through. A seated camper’s knees are about ten pixels above the soles. As night falls, the friends move a few pixels closer to the fire. They turn towards the speaker in succession. Jason’s twig leaves his hand in the fourth firewood pose and sparks rise as it lands. Adrian gradually loses his idle gestures. Fit the top of each log under the thighs and keep its painted outline aligned with the walking mask in `lib/ui/camp/camp_world.dart`.

The lake and jetty are already in blue-hour light on the title screen. As the tales progress, the circle of firelight contracts. The warmest ground lies inside the seats and cools when only the coals remain. After editing the stone ring, run `python tool/draw_app_icon.py` to update the README, the Web loading screen and the platform icons from the same pixels.

## Cinematic scenes and documents

At the fire, `lib/ui/camp/gestures.dart` moves the existing seated figures and draws the cup, thread, coin and other props on the clearing’s 600 × 400 grid. The four marks on the log and the glint on Adrian’s ring accompany the replay of `comparison-2.wav`. With reduced motion the last pose shows all four marks.

The shots in `lib/ui/camp/shots.dart` use the existing side-view backdrops and sprites. The painters add the drop, film edges, curtains, branches, clock and radio signal. Michael’s red shoes belong to the side-view circus costume, including gestures, hiding and the photographic proof. His clothes at the camp are unchanged.

The ticket, tram line and printed clues in `lib/ui/investigation/evidence.dart` use the game fonts, Material pictograms and a drawn bridge stamp. Their inscriptions are typeset at runtime so each language uses the same artwork.

The school portrait and its torn piece are drawn in `lib/ui/investigation/prints.dart`. The negatives use Rose’s alley, the actors and Blanc’s badge. The tram, shifting headlights, lit stage, spectators, footsteps, radio needle and traces around the campfire are original pixel drawings painted by the game. They use the coordinate system of the existing sets and require no image export.

The photograph on the landing uses the depot backdrop. In `lib/ui/camp/negative.dart` the driver’s side-view sprite turns in the tram window and a painted fold in the print hides Freddy’s fingertips. The close-up uses Rose’s existing dialogue portrait. The two sides of the mirror reuse Billy’s actor sheet. The doorposts, unpainted portrait of Émile and tape reels are pixel drawings in `lib/ui/investigation/keepsakes.dart`. The duel entrances use the room’s own camera position, figures, light and weather. The transitions in `lib/ui/duel/entrance.dart` are painted at runtime.

The transitions in `camp/raccord.dart` combine the clearing, flame and performer sheets with painted light, hands, ripples, a spinning rim and radio noise. The lake uses the top right of the clearing twice, with the second view inverted. The silhouette crosses only the reflection. The travelling flat, forest figures, circus bows, studio window and delayed footsteps in `side/stagecraft.dart` and `side/echoes.dart` reuse the existing room and actor sheets. The makeup signs, chalk marks and reflected props are drawn at runtime.

The ending films use a 288 × 144 frame. The camera pulls back across the original 600 × 400 clearing to the prologue coach in `camp/finale.dart`. The moving trees, cabin, seats, lamp, umbrella and five miniature keepsakes in `camp/coach.dart` are original pixel drawings. The outside view crops the morning road before the painted coach. The reconstruction in `investigation/reconstruction.dart` uses Rose’s alley, the two performers, the existing badge icon and a folded umbrella painted on the same pixel grid as the contact sheet.
