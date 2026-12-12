part of '../game_app.dart';

Future<void> _travel(BuildContext context, Session s, Stage stage, {required bool Function() permitted}) async {
  final int? target = await _sheet<int>(
    context,
    strings.common.locations,
    Builder(
      builder: (ctx) => Column(
        children: [
          if (!permitted()) Text(strings.travel.danger, style: _prose(17)),
          for (int i = 0; i < s.story.rooms.length; i++)
            if (s.accessible(i))
              ListTile(
                contentPadding: const EdgeInsets.symmetric(vertical: 4),
                leading: SizedBox(
                  width: 62,
                  height: 43,
                  child: _Art(stage.rooms[i].image(s.seen)),
                ),
                title: Text(s.story.rooms[i].name),
                subtitle: s.room == i ? Text(strings.travel.youAreHere) : null,
                trailing: Icon(i == s.room ? Icons.my_location : Icons.chevron_right, color: _ember),
                enabled: permitted(),
                onTap: permitted() ? () => Navigator.pop(ctx, i) : null,
              ),
          if (!s.story.rooms.indexed.every((entry) => s.accessible(entry.$1)))
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(strings.travel.unlockHint, style: const TextStyle(color: _quiet)),
            ),
        ],
      ),
    ),
  );
  if (target != null && permitted()) {
    s.travel(target);
  }
}

Future<void> _notes(BuildContext context, Session s, ValueChanged<String> cue) => _sheet<void>(
  context,
  strings.common.fieldNotes,
  Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(strings.journal.current, style: _label()),
      const SizedBox(height: 6),
      Text(s.objective, style: _prose(19)),
      const SizedBox(height: 18),
      Text(strings.journal.understood, style: _label()),
      const SizedBox(height: 6),
      for (final EvidenceKind kind in EvidenceKind.values)
        if (s.insights.any((entry) => entry.kind == kind)) ...[
          Padding(
            padding: const EdgeInsets.only(top: 6, bottom: 4),
            child: Text(strings.journal.groups[kind.index], style: _display(20)),
          ),
          for (final Insight insight in s.insights.where((entry) => entry.kind == kind))
            Padding(
              key: ValueKey('insight-${insight.name}'),
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 4, right: 8),
                    child: Icon([Icons.visibility_outlined, Icons.compare_arrows, Icons.help_outline][kind.index], size: 16, color: _ember),
                  ),
                  Expanded(child: Text(strings.journal.insights[insight.name]!, style: _prose(16))),
                ],
              ),
            ),
        ],
      const SizedBox(height: 12),
      if (s.hunting) ...[
        Text(strings.journal.hunt, style: _label()),
        const SizedBox(height: 6),
        Text(s.story.hunt!.start, style: _prose(16)),
        const SizedBox(height: 18),
      ],
      if (s.seen.isEmpty) Text(strings.journal.empty),
      for (final id in s.seen.toList().reversed)
        ExpansionTile(
          tilePadding: EdgeInsets.zero,
          title: Text(s.story.discoveries[id]!.name),
          children: [
            for (final person in s.story.rooms.expand((room) => room.residents).where((person) => person.action == id))
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Text(
                  strings.explore.quotation(speech: person.greeting),
                  style: _prose(16, color: _ember),
                ),
              ),
            if (_hasScene(s, id))
              TextButton.icon(icon: const Icon(Icons.replay), label: Text(strings.explore.replayScene), onPressed: () => _showDiscovery(context, s.chapter, s.story.discoveries[id]!, cue, null)),
            if (_document(s, id, cue) case final Widget document) Padding(padding: const EdgeInsets.only(bottom: 14), child: document),
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Text(s.story.discoveries[id]!.text, style: _prose(16)),
            ),
          ],
        ),
      if (s.clues.isNotEmpty || s.remarks.isNotEmpty) ...[
        const Divider(),
        Text(strings.journal.remarks, style: _label()),
        for (final story in s.stories)
          for (final clue in story.clues)
            if (s.clues.contains(story.clueKey(clue)))
              ExpansionTile(
                tilePadding: EdgeInsets.zero,
                leading: const Icon(Icons.help_outline),
                title: Text(clue.name),
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: Text(clue.text, style: _prose(16)),
                  ),
                ],
              ),
        for (final talk in s.remarks)
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.forum_outlined),
            title: Text(_campers[talk.camper]),
            subtitle: Text(talk.note, style: _prose(16)),
          ),
      ],
      if (s.cameos.isNotEmpty) ...[
        const Divider(),
        Text(
          strings.journal.prompter(met: s.cameos.length, total: s.prompted.length),
          style: _label(),
        ),
        for (final story in s.prompted.where((story) => s.cameos.contains(story.id)))
          ExpansionTile(
            tilePadding: EdgeInsets.zero,
            leading: const Icon(Icons.edit_note),
            title: Text(story.title),
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: Text(story.cameo!.text, style: _prose(16)),
              ),
            ],
          ),
      ],
      if (s.radioWitness case final RadioWitness witness)
        ListTile(contentPadding: EdgeInsets.zero, title: Text(strings.broadcast.title), subtitle: Text('${_campers[witness.index]}\n${witness.testimony}\n\n${strings.broadcast.note}')),
      if (s.memories.isNotEmpty) ...[
        const Divider(),
        Text(strings.journal.keepsakes, style: _label()),
        for (final story in s.stories.where((story) => s.memories.contains(story.id)))
          ListTile(contentPadding: EdgeInsets.zero, leading: const Icon(Icons.bookmark_border), title: Text(story.memento)),
      ],
    ],
  ),
);
