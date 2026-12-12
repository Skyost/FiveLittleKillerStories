part of '../game_app.dart';

/// A finding or a line of dialogue, shown above the scene so that the player
/// and whoever speaks stay visible on the floor below. The words of [voice]
/// are quoted, unless the body narrates a scene with them ([spoken] false).
Future<void> _note(BuildContext context, String title, String body, {Resident? voice, bool spoken = true, Widget? illustration, Widget? document, String? tag, (String, VoidCallback)? passage}) =>
    _sheet<void>(
      context,
      title,
      alignment: Alignment.topCenter,
      kicker: voice == null ? tag : strings.explore.witness,
      Builder(
        builder: (ctx) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (document != null)
              Semantics(label: body, child: document)
            else if (voice != null)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomPaint(
                    painter: const _PixelFrame(fill: _night, shadow: false),
                    child: Padding(
                      padding: const EdgeInsets.all(6),
                      child: SizedBox(width: 60, height: 70, child: _SceneClock(builder: (tick) => _Actor.portrait(voice.sprite, _expression(tick, voice.poseOffset, speaking: true)))),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(spoken ? strings.explore.quotation(speech: body) : body, style: _prose(18)),
                  ),
                ],
              )
            else
              Text(body, style: _prose(18)),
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
