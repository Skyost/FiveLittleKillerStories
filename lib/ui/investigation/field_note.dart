part of '../game_app.dart';

/// What the hero sees or learns, shown above the scene so that the player
/// stays visible on the floor below. Spoken words use bubbles instead.
Future<void> _note(BuildContext context, String title, String body, {Widget? illustration, Widget? document, String? tag, (String, VoidCallback)? passage}) => _sheet<void>(
  context,
  title,
  alignment: Alignment.topCenter,
  kicker: tag,
  Builder(
    builder: (ctx) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (document != null) Semantics(label: body, child: document) else Text(body, style: _prose(18)),
        if (illustration != null) ...[const SizedBox(height: 10), illustration],
        if (passage != null) ...[
          const SizedBox(height: 14),
          Row(
            children: [
              const Icon(Icons.lock_open, size: 16, color: _ember),
              const SizedBox(width: 6),
              Flexible(
                child: Text(strings.explore.unlocked(place: passage.$1), style: _label(size: 15)),
              ),
            ],
          ),
        ],
        const SizedBox(height: 18),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _Button(strings.common.proceed, Icons.arrow_forward, () => Navigator.pop(ctx), primary: true, autofocus: true),
            if (passage != null)
              _Button(passage.$1, Icons.directions_walk, () {
                Navigator.pop(ctx);
                passage.$2();
              }),
          ],
        ),
      ],
    ),
  ),
);
