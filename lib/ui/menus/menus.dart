part of '../game_app.dart';

/// One topic of the guide: an icon, a heading, a paragraph and its keys.
class _Lesson extends StatelessWidget {
  const _Lesson(this.icon, this.title, this.text, {this.keys = const []});
  final IconData icon;
  final String title;
  final String text;
  final List<(String, String)> keys;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 18),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Icon(icon, color: _ember, size: 22),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title.toUpperCase(), style: _label(size: 15)),
              const SizedBox(height: 4),
              Text(text, style: _prose(16)),
              if (keys.isNotEmpty && _hasKeyboard(context)) ...[
                const SizedBox(height: 8),
                Wrap(
                  spacing: 14,
                  runSpacing: 6,
                  children: [
                    for (final (key, action) in keys)
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _Keycap(key),
                          const SizedBox(width: 6),
                          Text(action, style: _prose(14, color: _quiet)),
                        ],
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    ),
  );
}

Future<void> _guide(BuildContext context) => _sheet<void>(
  context,
  strings.common.guide,
  kicker: strings.guide.lake,
  Builder(
    builder: (context) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Lesson(Icons.auto_stories_outlined, strings.guide.principleTitle, strings.guide.principle),
        _Lesson(
          Icons.directions_walk,
          strings.guide.walkTitle,
          _hasKeyboard(context) ? strings.guide.walkKeyboard : strings.guide.walk,
          keys: [('← →', strings.guide.walkKey), (strings.guide.walkKeys, strings.guide.walkKey), ('M', strings.guide.locationsKey), (strings.guide.escapeKey, strings.common.menu)],
        ),
        _Lesson(
          Icons.search,
          strings.guide.inspectTitle,
          _hasKeyboard(context) ? strings.guide.inspectKeyboard : strings.guide.inspect,
          keys: [('E ↑', strings.guide.inspectKey), ('1–5', strings.guide.reachKey)],
        ),
        _Lesson(
          Icons.backpack_outlined,
          strings.guide.itemsTitle,
          strings.guide.items,
          keys: [('I', strings.guide.bagKey)],
        ),
        _Lesson(
          Icons.menu_book_outlined,
          strings.common.journal,
          strings.guide.journal,
          keys: [('J', strings.guide.journalKey)],
        ),
        _Lesson(
          Icons.visibility_off_outlined,
          strings.guide.chaseTitle,
          strings.guide.chase,
          keys: [('↓', strings.guide.hideKey)],
        ),
        _Lesson(
          Icons.flashlight_on_outlined,
          strings.guide.lanternTitle,
          strings.guide.lantern,
          keys: [('F', strings.guide.lanternKey)],
        ),
        _Lesson(
          Icons.local_fire_department_outlined,
          strings.guide.duelsTitle,
          strings.guide.duels,
          keys: [('1–5', strings.guide.gesturesKey), (strings.guide.spaceKey, strings.guide.waitKey)],
        ),
        _Lesson(Icons.save_outlined, strings.guide.saveTitle, strings.guide.save),
      ],
    ),
  ),
);

Future<void> _credits(BuildContext context) => _sheet<void>(
  context,
  strings.common.credits,
  kicker: strings.common.app,
  Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(strings.credits.author.toUpperCase(), style: _label(color: _quiet)),
      const SizedBox(height: 4),
      Text('Skyost', style: _display(30)),
      for (final (heading, credit) in [
        (strings.credits.artAndSound, strings.credits.artAndSoundCredits),
        (strings.credits.fonts, strings.credits.fontCredits),
      ]) ...[
        const SizedBox(height: 18),
        Text(heading.toUpperCase(), style: _label(color: _quiet)),
        const SizedBox(height: 4),
        Text(credit, style: _prose(16)),
      ],
      Text(strings.credits.fontLicense, style: _prose(14, color: _quiet)),
      const _Ornament(),
      Text(strings.credits.dedication, style: _prose(17)),
      const SizedBox(height: 16),
      Builder(
        builder: (ctx) => Wrap(
          spacing: 12,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            _Button(strings.common.back, Icons.arrow_back, () => Navigator.pop(ctx), primary: true),
            TextButton(onPressed: () => _licenses(ctx), child: Text(strings.settings.licenses)),
          ],
        ),
      ),
    ],
  ),
);
Future<void> _preferences(BuildContext context, Session s, String audioError, AppLocale? language, Future<void> Function(AppLocale?) speak) => _sheet<void>(
  context,
  strings.common.settings,
  ListenableBuilder(
    listenable: s,
    builder: (ctx, _) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(strings.settings.language.toUpperCase(), style: _label(color: _quiet)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final AppLocale? choice in [null, ...AppLocale.values])
              ChoiceChip(
                key: ValueKey('language-${choice?.languageCode ?? 'device'}'),
                label: Text(choice == null ? strings.settings.deviceLanguage(language: languageNames[deviceLanguage()]!) : languageNames[choice]!),
                selected: choice == language,
                onSelected: (_) {
                  if (choice != language) {
                    speak(choice);
                  }
                },
              ),
          ],
        ),
        const SizedBox(height: 8),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(strings.settings.audio),
          value: s.sound,
          onChanged: (v) => s.settings(audio: v),
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(strings.settings.markers),
          value: s.markers,
          onChanged: (v) => s.settings(hotspots: v),
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(strings.settings.chase),
          subtitle: Text(strings.settings.chaseDescription),
          value: s.chase,
          onChanged: (v) => s.settings(pursuit: v),
        ),
        if (audioError.isNotEmpty) Text(audioError),
        if (s.storageMessage.isNotEmpty) Text(s.storageMessage),
        const Divider(),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _Button(strings.common.guide, Icons.gamepad_outlined, () => _guide(ctx)),
            _Button(strings.settings.licenses, Icons.description_outlined, () => _licenses(ctx)),
          ],
        ),
      ],
    ),
  ),
);
Future<void> _licenses(BuildContext context) => _sheet<void>(
  context,
  strings.settings.licenses,
  FutureBuilder<List<LicenseEntry>>(
    future: LicenseRegistry.licenses.toList(),
    builder: (ctx, snapshot) {
      if (snapshot.hasError) {
        return Text(strings.settings.licensesFailed);
      }
      final List<LicenseEntry>? entries = snapshot.data;
      if (entries == null) {
        return LinearProgressIndicator(semanticsLabel: strings.settings.loadingLicenses);
      }
      final List<String> packages = entries.expand((entry) => entry.packages).toSet().toList()..sort();
      return Column(
        children: [
          for (final name in packages)
            ListTile(
              title: Text(name),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _sheet<void>(
                ctx,
                name,
                SelectableText(entries.where((entry) => entry.packages.contains(name)).expand((entry) => entry.paragraphs).map((paragraph) => paragraph.text).join('\n\n')),
              ),
            ),
        ],
      );
    },
  ),
);
Future<int?> _chapters(BuildContext context, Session s, Map<String, Stage> stages) => _sheet<int>(
  context,
  strings.common.stories,
  Builder(
    builder: (ctx) => Column(
      children: [
        for (int i = 0; i < s.heardCount; i++)
          ListTile(
            contentPadding: const EdgeInsets.symmetric(vertical: 6),
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: SizedBox(width: 68, height: 48, child: _Art(stages[s.stories[i].id]!.rooms.first.image())),
            ),
            title: Text(s.stories[i].title),
            subtitle: Text(
              s.stories[i].clues.isEmpty ? s.stories[i].time : strings.chapters.clues(time: s.stories[i].time, found: s.cluesFound(s.stories[i]), total: s.stories[i].clues.length),
            ),
            trailing: Icon(
              s.memories.contains(s.stories[i].id) ? Icons.bookmark : Icons.chevron_right,
              color: _ember,
            ),
            onTap: () => Navigator.pop(ctx, i),
          ),
        const Divider(),
        Text(strings.chapters.mementos(count: s.memories.length), style: _label()),
      ],
    ),
  ),
);
