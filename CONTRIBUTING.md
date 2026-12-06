# Contributing to Five Little Killer Stories

Thanks for helping improve the game. Bug reports, translations, focused fixes, documentation improvements and well-scoped features are all welcome.

Please keep discussions constructive and follow these guidelines. An issue or pull request that lacks the information needed to review it might be closed until it can be completed.

## Before you start

- Search the [existing issues](https://github.com/Skyost/FiveLittleKillerStories/issues) before opening a new one.
- For a bug, say which platform and language you played on, which tale and room you were in, and what you did just before. A screenshot helps a lot.
- For a substantial feature, a new puzzle or a change to the story, open an issue and wait for maintainer feedback before investing in an implementation.
- If you plan to fix an existing issue, leave a comment so work is not duplicated.

Please don’t post spoilers in issue titles: other players read them too.

## Development setup

Install Flutter 3.50 or later (Dart 3.14), fork [the repository](https://github.com/Skyost/FiveLittleKillerStories), clone your fork and fetch the dependencies:

```sh
git clone https://github.com/YOUR_ACCOUNT/FiveLittleKillerStories.git
cd FiveLittleKillerStories
flutter pub get
flutter run -d linux
```

Create a focused branch from `main`:

```sh
git switch main
git pull --ff-only
git switch -c fix/short-description
```

The [architecture overview](docs/architecture.md) explains how the code is organised, and the [development guide](docs/development.md) walks through the most common changes.

### Assets

Everything needed to build and play the game is in the repository. The generators in [`tool/`](tool/README.md) draw every character, portrait, set, bag icon and sound effect, and run from a public checkout with Python 3.10 and Pillow. To change an image, change its generator and commit both the script and the regenerated files.

## Making changes

- Keep each pull request focused on one fix or feature.
- Match the existing architecture, naming and formatting. Keep game rules in `lib/adventure/`, independent of Flutter widgets.
- **Never rename or reorder** place IDs, discovery IDs, item keys or rooms: they are stored in players’ saves. Add new ones instead, or adapt the save reader and test the migration.
- Put every piece of player-facing text in the matching file of **every** language under `assets/languages/`, then run `dart run slang`. If you don’t speak one of the languages, copy the English text into it and say so in the pull request.
- Every interaction must work with a keyboard, a pointer and touch, and every sound cue needs a visual equivalent.
- Add or update tests for behaviour changes and bug fixes. A change to a tale usually means updating its route in `test/walkthrough.dart`.
- Update the documentation in `docs/` when behaviour changes.
- Don’t bump the version unless a maintainer asks you to.

### Translations

Corrections to an existing translation are very welcome. To add a language, follow [Translating](docs/translating.md). The tests check that it is complete, but please also play at least the first tale in it to check that the text fits on screen and that the puzzles stay solvable.

## Quality checks

Before opening a pull request, run:

```sh
dart format --output=none --set-exit-if-changed lib test integration_test
flutter analyze
flutter test
```

For a visual change, also look at the scene in a small landscape window and in a tall window, in both languages. Add any narrower platform or integration check relevant to the files you changed, for example `flutter test integration_test/device_test.dart -d linux` for sound or storage. If a check can’t run in your environment, explain why in the pull request.

## Pull requests

Open the pull request against `main` and:

- explain the problem and the chosen solution;
- link the related issue with `Fixes #123` when applicable;
- describe the tests you ran and the platforms and languages you played on;
- call out any effect on existing saves, translations or asset licensing;
- add screenshots for visual changes;
- keep review follow-up commits on the same branch.

Pull request titles must use a [Conventional Commits](https://www.conventionalcommits.org/) type:

- `fix:` for bug fixes;
- `feat:` for new features;
- `i18n:` for translations;
- `docs:` for documentation;
- `test:` for tests;
- `refactor:` for behaviour-preserving restructuring;
- `perf:` for performance work;
- `build:`, `ci:` or `chore:` for maintenance;
- `revert:` for reverts.

A maintainer may ask for changes before merging. Keep pushing to the pull request branch; the pull request updates automatically.

## License

By contributing, you agree that your contributions are licensed under the [GNU General Public License v3.0](LICENSE).
