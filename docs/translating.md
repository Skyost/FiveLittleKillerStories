# Translating

The game is available in English and French. Each locale has the same files and keys under `assets/languages/<locale>/`. [Slang](https://pub.dev/packages/slang) compiles them into Dart.

## Where the text is

Each file is a Slang namespace, and its name is the first part of the key in the code: `title.json` holds `strings.title.*`.

| File | Contains |
| --- | --- |
| `common.json`, `menu.json`, `settings.json`, `credits.json`, `errors.json` | Shared labels, menus, settings, credits and error messages |
| `title.json`, `prologue.json`, `guide.json` | The title screen, the prologue of a new game and “How to play” |
| `camp.json`, `broadcast.json`, `endings.json` | The campfire, the questions to friends, the radio interruption and the endings |
| `explore.json`, `bag.json`, `journal.json`, `travel.json`, `chapters.json` | Exploration, the bag, the notebook, travelling and “Tales heard” |
| `device.json`, `rails.json`, `direction.json`, `juggling.json` | Mechanism panels and their accessible descriptions |
| `staging.json` | Short spoken reactions, named voices and film controls |
| `vigil.json` | The joke on the road, friends’ changing replies, objections to guesses, the alley reconstruction and film controls |
| `inquiry.json` | Interview openings, evidence, objections, responses to later visits, reactions to documents, folded pages, audio descriptions and the five exchanges after the tales |
| `encounter.json`, `duel.json`, `response.json` | Confrontations: rules, controls and feedback |
| `stories/<tale>.json` | One tale: title, opening, ending, rooms, discoveries, witnesses, puzzles, items, recipes and objectives |

In `inquiry.returns` each tale has four entries in order. Write the opening line, the action label, the first reaction and the last reply. Keep the action neutral so the player can choose where to point. In `vigil`, keep the objections in prop order, the three captions in chronological order and the five replies in storyteller order. In `inquiry.papers` keep the visible half first and the folded half second. Check the paper against the discovery’s full text. Preserve the order of evidence details and recording passages across languages.

The Web loading screen is shown before Flutter and its translations load, so its five lines live in `translations` inside `web/index.html`.

The tale files share the `StoryText` interface declared in `slang.yaml`, so the rules can read any tale the same way (`taleTexts()` in `lib/adventure/story.dart`).

## Adding a language

1. Copy any existing locale folder to `assets/languages/<locale>/` (for example `assets/languages/de/`) and translate every value.
2. Run `dart run slang` to regenerate `lib/i18n/`.
3. Add the language’s own name to `languageNames` in `lib/platform/language.dart`. It appears in the settings, written in that language.
4. For iOS and macOS, add the locale to `CFBundleLocalizations` in `ios/Runner/Info.plist` and `macos/Runner/Info.plist`.
5. Add the lines of the Web loading screen to `translations` in `web/index.html`.
6. Run `flutter test test/localization_test.dart`, then play a tale in the new language in a small landscape window.

## Rules for translators

- **Keep every key and every `${parameter}`.** Parameters can move within the sentence.
- **Keep list lengths.** Puzzle `labels`, `positions` and `replies`, the camp `asides` and `names` are matched by index with the rules.
- Give each speaker a separate line. Write the words they say without surrounding quotation marks or directions. Gestures are performed in the scene. The notebook can describe what happened. Keep quotation marks when a character quotes an inscription.
- In `staging.openingSpeakers` and `staging.closingSpeakers`, keep one name per non-empty subtitle line, in story order. An empty name marks a narrative caption. Dawn has a separate ending panel.
- **Translate the values of `items` and `recipes`, never their keys.** Those keys are item keys stored in saves, such as `"litTorch": "Lit torch"`.
- **Keep the leading line breaks** of the ending fragments under `endings` (`reflections` and `farewell`). The bus ending appends these to its last paragraph.
- Keep the inscriptions under `explore` in sync with the corresponding discoveries in `stories/`. The journal keeps their full transcriptions. Preserve the order of the stations, landmarks, symbols and lines on each document.
- **Keep the puzzles solvable.** Some clues spell out a rule that the player applies to the controls: the forest sign’s initials (A for the alder, B for the birch, C for the cedar), the order of words in a bulletin, the names on the greasepaint tins. If a translation changes an initial or a name, change the matching clue and control labels together.
- **Keyboard hints** such as `guide.walkKeys` describe the default layout of the language’s keyboards (“A D” in English, “Q D” in French). Both layouts work in game.
- Use the typographic conventions of the language: curly quotes and apostrophes in English, guillemets and non-breaking spaces in French.

## How languages are chosen

At first launch, the game uses the first of the device’s preferred languages that it speaks, and English otherwise (`deviceLanguage()` in `lib/platform/language.dart`). The settings offer “Same as device” and every language by its own name. The choice is stored apart from the campaign, under `<save key>.language`, so starting a new game keeps it. The Web loading screen reads the same stored choice before the game starts.

Switching language reloads the tales and hands them to the running session (`Session.retell`). Saves only store keys, so a game started in one language resumes in another.

`test/localization_test.dart` checks that the files, keys, list lengths and parameters match across locales and that a save carries over when the player switches languages.
