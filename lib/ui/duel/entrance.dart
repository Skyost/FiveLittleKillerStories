part of '../game_app.dart';

/// Hold the investigation's camera until the attack. The controls live
/// above this insert. Taking a turn immediately cuts to the new position.
class _DuelEntrance extends StatelessWidget {
  const _DuelEntrance(this.session, this.room, this.tick, this.controls);
  final Session session;
  final StageRoom room;
  final int tick;
  final double controls;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final Duel duel = session.encounter.duel;
      final double t = tick / 10;
      final double x = session.sideX ?? room.spawn;
      final double scale = math.max(box.maxWidth / room.width, box.maxHeight / Stage.height);
      final double view = box.maxWidth / scale;
      final double camera = (x - view / 2).clamp(0, math.max(0.0, room.width - view));
      final double top = (box.maxHeight - scale * Stage.height) / 2;
      final double lift = math.max(0, top + scale * Stage.floor - (box.maxHeight - controls - 6));
      final _Lens lens = _Lens(scale, camera, top - lift * _part(t, 0, .7));
      final String? name = _residentFor(session.place, session.story.transition.id)?.sprite;
      final double rival = room.residents[name]?.x ?? x + 24;
      final int facing = rival > x ? 3 : 1;
      final double side = facing == 3 ? 1 : -1;
      final int stride = 6 + tick % 4;
      final double pull = _part(t, .36, .86);
      final double hero = x - side * (duel == Duel.noir ? 5 : 10) * pull;
      final String backdrop = room.image(session.seen);
      return Stack(
        key: const ValueKey('duel-entrance'),
        fit: StackFit.expand,
        children: [
          lens.place(0, 0, room.width.toDouble(), Stage.height.toDouble(), _Art(backdrop, fit: BoxFit.fill)),
          CustomPaint(painter: _Lamps(room, lens, tick, trembling: tick > 5)),
          if (duel == Duel.noir)
            lens.figure(
              rival,
              _Actor.side(
                tick < 3 ? 'blanc' : 'blanc-camera',
                facing,
                tick < 3
                    ? 0
                    : tick < 6
                    ? 4
                    : 5,
              ),
            )
          else if (duel == Duel.stage)
            lens.place(rival - 24, Stage.floor - 45, 48, 48, _Actor.vignette(0, (3 * math.sin(math.pi * t)).round()))
          else if (duel == Duel.forest)
            lens.figure(rival + side * tick * 2, _Actor.side('shadow', tick < 5 ? (facing == 1 ? 3 : 1) : facing, tick < 3 || tick > 6 ? stride : 0))
          else if (duel == Duel.circus) ...[
            lens.figure(rival, _Actor.side('clown', facing, tick < 4 ? 4 : 5)),
            lens.place(
              ui.lerpDouble(rival, hero, t)! - 3,
              83 - 112 * t * (1 - t),
              6,
              6,
              const DecoratedBox(
                decoration: BoxDecoration(shape: BoxShape.circle, color: _ember),
              ),
            ),
          ] else
            lens.figure(rival, Opacity(opacity: _part(t, 0, .75) * .74, child: _Actor.side('radio', facing, tick.isEven ? 3 : 0))),
          lens.figure(
            hero,
            _Actor.side(
              session.story.id,
              4 - facing,
              duel == Duel.radio
                  ? (tick.isEven ? 3 : 0)
                  : tick >= 6
                  ? 5
                  : 0,
            ),
          ),
          CustomPaint(painter: _SideWeather(room, lens, duel == Duel.noir ? math.min(6, tick) : tick, null, 0)),
        ],
      );
    },
  );
}

/// A successful turn gets a short response on the actual playing field
/// before cutting to the location of the closing shot.
class _StrikeSet extends CustomPainter {
  const _StrikeSet(this.duel, this.tick);
  final Duel duel;
  final int tick;

  @override
  void paint(Canvas canvas, Size size) {
    final double t = _part(tick.toDouble(), 8, 20);
    final Paint ink = Paint()..isAntiAlias = false;
    switch (duel) {
      case Duel.stage:
        for (final int sign in [-1, 1]) {
          final double edge = (size.width / 2 + 1) * t;
          final double left = sign < 0 ? 0 : size.width - edge;
          canvas.drawRect(Rect.fromLTWH(left, 0, edge, size.height), ink..color = _wine);
          for (double dx = 0; dx < edge; dx += 38) {
            canvas.drawRect(Rect.fromLTWH(left + dx, 0, 9, size.height), ink..color = _ink.withValues(alpha: .44));
          }
        }
      case Duel.radio:
        final double half = (1 - t) * size.height / 2;
        for (final int sign in [-1, 1]) {
          canvas.drawRect(Rect.fromLTWH(0, sign == 1 ? size.height / 2 + half : 0, size.width, size.height / 2 - half), ink..color = _ink);
        }
        if (tick >= 16) {
          canvas.drawRect(Rect.fromCenter(center: size.center(Offset.zero), width: size.width * (1 - t), height: 3), ink..color = _moonLight);
        }
      case Duel.forest:
        final double r = (1 - t) * size.longestSide * .75;
        canvas.drawPath(
          Path()
            ..fillType = PathFillType.evenOdd
            ..addRect(Offset.zero & size)
            ..addOval(Rect.fromCircle(center: size.center(Offset.zero), radius: r)),
          ink..color = _ink,
        );
      case Duel.noir:
        canvas.drawRect(Offset.zero & size, ink..color = _paper.withValues(alpha: t * .8));
      case Duel.circus:
        final double radius = size.longestSide * (1 - t) + 1;
        canvas.drawRect(Offset.zero & size, ink..shader = ui.Gradient.radial(size.center(Offset.zero), radius, [_ink.withValues(alpha: 0), _ink.withValues(alpha: t)]));
    }
  }

  @override
  bool shouldRepaint(_StrikeSet oldDelegate) => oldDelegate.tick != tick || oldDelegate.duel != duel;
}
