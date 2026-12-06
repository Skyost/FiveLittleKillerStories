# Five Little Killer Stories

## Priorities

Follow the explicit request first, then this guide, local conventions and Dart and Flutter practice.

## Organisation

- lib/main.dart assembles the application. lib/adventure holds the rules, the saves and content loading. lib/ui presents the scenes, the inventory and the puzzles. lib/platform handles storage, the language preference and native sound.
- Game text and dialogue are localised with Slang in assets/languages/[locale]/, one file per namespace and one per tale in stories/. French is the reference and every other language keeps exactly the same files, keys, list lengths and parameters. Any new text goes into every locale. Check the canon and the writing rules in [the story bible](docs/story-bible.md) before writing any game text. The rules and geography of the tales live in assets/stories. Identifiers, item keys, file names and tests are in English. Keep the published IDs that appear in saves. Adapt the reader and test a migration if their meaning changes.
- Keep the originals in __private_resources, which is not published. Declare shipped assets explicitly in pubspec.yaml and document their origin in docs/art.md.
- Compose widgets and isolate their ephemeral state. Keep the resolution rules independent of Flutter and platform services. Prefer immutable objects for content.
- Give types and variables explicit names. Document public APIs and surprising behaviour. Handle read and write errors. Centralise colours and typography.
- Every essential interaction must work with a keyboard, a pointer and touch. Give every sound cue a visual equivalent. Plan for small windows and portrait screens.
- All six tales are played from the side. `assets/side/stages/` maps doors, objects and witnesses onto the backdrops in `assets/side/rooms/`. The campfire and Jason’s board have their own presentation. Keep place and discovery IDs, as well as the room order used in saves.
- Releases are made with `dart run release` and built by `.github/workflows/release.yml`. The application icons of every platform come from `tool/draw_app_icon.py`.
- The sources of a place and the commands that regenerate it are given in [the development guide](docs/development.md). Scenes and menus reuse the same illustrations. The documentation in docs/ is written in English and must follow behaviour changes.

## Dependencies and validation

Use flutter pub add and check flutter pub outdated during migrations. Apply the strict rules of analysis_options.yaml. Format with dart format, run flutter analyze and flutter test. Cover the narrative paths, combined items, errors, resumes, endings and both languages. Check platform changes on the available targets and state which targets actually ran.

## Visual checks

Run desktop checks in an isolated virtual display and Web checks in a headless browser. Test both orientations of the game and, for text changes, both languages. Check that the backdrop covers the whole surface and that the camera and the footstep cycle stay continuous while a direction is held.
