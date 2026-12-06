<p align="center">
  <img src="docs/icon.png" alt="" width="96">
</p>

<h1 align="center">Five Little Killer Stories</h1>

<p align="center">
  <em>Six friends around a campfire. Five killer stories. One seat left by the fire.</em>
</p>

<p align="center">
  <img src="docs/screenshots/title.png" alt="Title screen: six friends around a campfire by a lake, seen from above, beside the game’s title." width="820">
</p>

<p align="center">
  <a href="https://fivelittlekillerstories.skyost.eu/"><strong>Play in your browser »</strong></a>
</p>

<p align="center">
  <a href="https://github.com/Skyost/FiveLittleKillerStories/releases/latest">Download</a> ·
  <a href="docs/playing.md">How to play</a> ·
  <a href="docs/README.md">Documentation</a> ·
  <a href="CONTRIBUTING.md">Contributing</a> ·
  <a href="LICENSE">License</a>
</p>

---

**Five Little Killer Stories** is a pixel-art horror adventure made with Flutter. On the shore of Bluestock Lake, six friends meet around a fire to tell killer stories. You’re the new one, and the rule says the new one doesn’t just listen: each storyteller lends you their part. You step into their tale, search it room by room, solve its mechanisms and face its monster. By the time it’s your turn, there are hardly any embers left.

- **Five tales and a finale**, each with its own look: silver for the film noir, velvet for the theatre, moss for the forest, sepia for the circus, deep water for the radio station, ash pink for dawn.
- **56 places seen in cutaway**, like a doll’s house, with rain, fog, lamps and pitch-dark rooms you cross by lantern light.
- **An investigation in every tale**: witnesses to question, objects to combine, a notebook that keeps every clue, and fifteen kinds of mechanism, from tram points to a punched music roll.
- **A monster that hunts you**, at the moment of the story when it has a reason to. Hide in a wardrobe, behind a curtain, or slip out of the room.
- **A confrontation per tale**, turn-based, with its own rules: freeze between camera flashes, mirror a masked dancer, outwalk a shadow on a grid, catch falling juggling balls, out-tune a voice on the radio.
- **The campfire between tales**, where your friends’ answers don’t always match what you saw. Find all fifteen unsettling details to discover another ending at dawn.
- **English and French**, switchable at any time. Keyboard, mouse and touch all work, every sound has a visual cue, and the game saves as you go.

## Screenshots

| | |
| --- | --- |
| ![Freddy, a detective in a trench coat and felt hat, stands in a rainy alley beside two policemen.](docs/screenshots/noir-alley.png) | ![Six friends sit on logs around the fire; Billy has the floor.](docs/screenshots/campfire.png) |
| *Screams from the Past: the alley where Rose fell.* | *Back at the fire, Billy takes the floor.* |
| ![The detective’s office with a red-tinted screen edge: Blanc has come in and the player stands near a hiding place.](docs/screenshots/noir-hunt.png) | ![A pitch-dark landing lit only by the detective’s lantern and a chandelier.](docs/screenshots/noir-dark-landing.png) |
| *Blanc is looking for his badge. Hide, or leave the room.* | *Dark rooms are crossed by lantern light.* |
| ![A tram track plan with four sets of points to throw.](docs/screenshots/noir-junction-puzzle.png) | ![The field notes listing every observation made so far.](docs/screenshots/field-notes.png) |
| *Mechanisms react to every move.* | *The notebook keeps every clue.* |
| ![A plywood moon hangs over a cardboard town on a purple-lit stage.](docs/screenshots/stage.png) | ![Billy faces the masked figure on stage, under a follow spot.](docs/screenshots/stage-confrontation.png) |
| *The Mask of Darkness: the stage of the stars.* | *Mirror the Mask’s phrase, swapping sides.* |
| ![Jason by a misty river ford at night, a footbridge overhead.](docs/screenshots/forest.png) | ![Michael under a striped big top, beside a carousel of stools and a swinging pendulum.](docs/screenshots/circus.png) |
| *A Shadow in the Bluestock Forest.* | *The Clown’s Smile.* |

## Play

The latest version can be [played in your browser](https://fivelittlekillerstories.skyost.eu/), with nothing to install. Each [release](https://github.com/Skyost/FiveLittleKillerStories/releases/latest) also has downloads for:

| Platform | File | To start |
| --- | --- | --- |
| Android | `five-little-killer-stories-android.apk` | Open the file on the device and allow the installation. |
| Windows | `five-little-killer-stories-windows-x64.zip` | Extract the folder and run `five_little_killer_stories.exe`. |
| macOS | `five-little-killer-stories-macos.dmg` | Drag the game into Applications. The app isn’t notarised: the first time, right-click it and choose **Open**. |
| Linux | `five-little-killer-stories-linux-x64.tar.gz` | Extract the folder and run `five_little_killer_stories`. Sound needs GStreamer, installed on most desktops. |

### From source

You need Flutter 3.50 or later, with Dart 3.14. From the project folder:

```sh
flutter pub get
flutter run -d linux        # or macos, windows, chrome, or a device from `flutter devices`
```

The game runs on Android, iOS, Linux, macOS, Windows and the Web. It plays in landscape; on phones and tablets the screen stays sideways. See [How to play](docs/playing.md) for the controls and the rules.

## Build

```sh
flutter build linux --release
flutter build apk --release
flutter build web --release --no-web-resources-cdn
```

Serve the contents of `build/web` with any HTTP server; the build above also bundles the Web renderer. The Linux bundle runs with its `data` and `lib` folders. Apple builds need Xcode on macOS, and the Windows build needs Visual Studio with the C++ workload.

## Check

```sh
dart format --output=none --set-exit-if-changed lib test integration_test
flutter analyze
flutter test
```

The tests play the whole campaign twice, once through the rules and once through the interface, and check saves, translations, puzzles, the hunt and both endings. `integration_test/` replays the campaign natively and checks sound and storage on a real device, for example with `flutter test integration_test/campaign_test.dart -d linux`.

## Documentation

| Guide | |
| --- | --- |
| [How to play](docs/playing.md) | Controls, the hunt, dark rooms, confrontations and clues |
| [Architecture](docs/architecture.md) | How the code is organised |
| [Story bible](docs/story-bible.md) | The canon and the rules for writing game text |
| [Story format](docs/story-format.md) | The tale and stage files |
| [Translating](docs/translating.md) | Adding or correcting a language |
| [Development guide](docs/development.md) | Common changes, step by step |
| [Art and asset sources](docs/art.md) | Where every image, sound and font comes from |

## Contributing

Bug reports, translations, fixes and ideas are welcome. Please read the [contributing guide](CONTRIBUTING.md) before opening a pull request.

## License

The source code is released under the [GNU General Public License v3.0](LICENSE).

The sets, characters, portraits, bag icons, application icon and sound effects drawn by the generators in `tool/` are released under the same licence. The fonts, Barlow Condensed and Spectral, are under the SIL Open Font License; their licences are in `assets/fonts/`. See [Art and asset sources](docs/art.md) for the origin of every asset.
