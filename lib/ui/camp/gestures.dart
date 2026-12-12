part of '../game_app.dart';

/// Gestures belong to an exchange, never to the spelling of a translated line.
enum _CampGesture {
  room,
  burr,
  breakfast,
  cup,
  curtain,
  scar,
  trick,
  ferry,
  clap,
  listen,
  emptyHands,
  count,
  twig,
  holdCoin,
  sleeves,
  spool,
  turnAway,
  log,
  lake,
  tremble,
  knocks,
}

_CampGesture? _campGesture(int chapter, int seat, String? reply) {
  if (reply != null) {
    return switch (reply) {
      'noir.lake' => _CampGesture.count,
      'noir.rain' => _CampGesture.twig,
      'noir.umbrella' => _CampGesture.holdCoin,
      'noir.spool' => _CampGesture.spool,
      'stage.applause' || 'circus.umbrella' => _CampGesture.turnAway,
      'forest.mother' => _CampGesture.log,
      'forest.boat' => _CampGesture.lake,
      'circus.emile' => _CampGesture.emptyHands,
      'circus.puppet' => _CampGesture.tremble,
      'circus.laugh' => _CampGesture.listen,
      _ => null,
    };
  }
  return switch ((chapter, seat)) {
    (0, 1) => _CampGesture.room,
    (0, 2) => _CampGesture.burr,
    (0, 3) => _CampGesture.breakfast,
    (1, 2) => _CampGesture.cup,
    (1, 4) => _CampGesture.curtain,
    (2, 1) => _CampGesture.scar,
    (2, 3) => _CampGesture.trick,
    (2, 4) => _CampGesture.ferry,
    (3, 1) => _CampGesture.clap,
    (3, 4) => _CampGesture.sleeves,
    (4, 1) => _CampGesture.turnAway,
    (4, 2) => _CampGesture.listen,
    (4, 3) => _CampGesture.emptyHands,
    _ => null,
  };
}

/// Seat offsets move the entire figure, including the shadow. The path
/// grid and log stay fixed while Billy slides along the bench.
Offset _shift(_CampGesture? gesture, int i, int tick) {
  final double t = _part(tick.toDouble(), 2, 9);
  return switch ((gesture, i)) {
    (_CampGesture.room, 1) => Offset((-12 * t).roundToDouble(), (3 * t - 10 * t * (1 - t)).roundToDouble()),
    (_CampGesture.cup, 2) => Offset(-3 * t, 2 * t),
    (_CampGesture.tremble, 1) when tick < 12 => Offset(tick.isOdd ? 1 : -1, 0),
    (_CampGesture.trick, 1) when tick >= 6 && tick <= 10 => const Offset(0, -3),
    (_CampGesture.clap, 1) when tick < 12 => Offset(0, tick % 4 == 0 ? -2 : 0),
    (_CampGesture.knocks, 0) when tick >= 8 && tick < 17 => Offset(0, tick.isEven ? 2 : -2),
    _ => Offset.zero,
  };
}

class _CampProps extends CustomPainter {
  const _CampProps(this.gesture, this.tick, this.seats);
  final _CampGesture gesture;
  final int tick;
  final List<Offset> seats;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint ink = Paint()..isAntiAlias = false;
    void box(Offset at, num x, num y, num w, num h, Color c) => canvas.drawRect(Rect.fromLTWH((at.dx + x).roundToDouble(), (at.dy + y).roundToDouble(), w.toDouble(), h.toDouble()), ink..color = c);
    void shine(Offset at) {
      box(at, -3, 0, 7, 1, _lampLight);
      box(at, 0, -3, 1, 7, _paper);
    }

    final double t = _part(tick.toDouble(), 2, 10);
    final Offset jason = seats[2];
    final Offset michael = seats[3];
    final Offset adrian = seats[4];
    switch (gesture) {
      case _CampGesture.burr:
        final Offset burr = jason + Offset(-7 - 11 * t, -5 + 10 * t - 32 * t * (1 - t));
        box(burr, -3, -2, 7, 5, _rim);
        box(burr, -2, -4, 1, 9, _emberDeep);
        box(burr, 2, -3, 1, 8, _emberDeep);
        box(burr, -1, -1, 3, 2, _lampLight);
      case _CampGesture.cup:
        final Offset cup = jason + Offset(-10 + 8 * t, -17 + 14 * t);
        box(cup, 3, -2, 4, 4, _paper);
        box(cup, 4, -1, 2, 2, _ink);
        box(cup, -4, -4, 8, 8, _moonLight);
        box(cup, -3, -4, 6, 2, _wine);
        for (int i = 0; i < 3; i++) {
          box(cup, (tick + i) % 3 - 2, -7 - 3 * i, 2, 2, _paper);
        }
      case _CampGesture.curtain:
        final Offset cloth = adrian + const Offset(-27, 4);
        box(cloth, 0, 0, 16 * t, 1, _lampLight);
        for (final double side in [0, 15]) {
          box(cloth, side, 0, 1, 11 * t, _ember);
          box(cloth, side == 0 ? 1 : 12, 1, 3, 6 * t, _emberDeep);
        }
      case _CampGesture.scar:
        box(seats[1], 6, -5, 4, 8, _emberDeep);
        box(seats[1], 7, -4, 2, 4, _paper);
      case _CampGesture.trick:
        final Offset coin = Offset.lerp(seats[1] + const Offset(7, -6), michael + const Offset(8, -16), t)! + Offset(38 * t * (1 - t), -70 * t * (1 - t));
        box(coin, -3, -3, 6, 6, _ink);
        box(coin, -2, -2, 5, 5, _emberDeep);
        box(coin, -1, -2, 3, 4, _lampLight);
        if (t == 1) {
          shine(coin);
        }
      case _CampGesture.count:
        for (int i = 0; i < math.min(6, tick ~/ 3); i++) {
          box(jason, -17 + i * 5, 9, 3, 2, _moonLight);
        }
      case _CampGesture.twig:
        if (t < 1) {
          final Offset twig = Offset.lerp(seats[0], michael, t)! - Offset(0, 13 + 88 * t * (1 - t));
          box(twig, 0, 0, 7, 2, _emberDeep);
          box(twig, 3, -2, 2, 2, _lampLight);
        }
      case _CampGesture.sleeves:
        // Michael still has his coin. The sound comes from Adrian’s empty cuffs.
        for (final int side in [-1, 1]) {
          final Offset hand = adrian + Offset(side * (6 + t * 5), -12 - 3 * t);
          box(hand, -3, -2, 7, 5, _ink);
          box(hand, -2, -1, 5, 3, _wine);
          box(hand, -2, 1, 5, 1, _emberDeep);
        }
        if (tick >= 3 && tick < 11 || tick == 21) {
          shine(adrian + const Offset(-15, -20));
        }
      case _CampGesture.spool:
        box(adrian, -14, -16, 7, 8, _wine);
        box(adrian, -15, -17, 9, 2, _parchment);
        box(adrian, -15, -10, 9, 2, _parchment);
        box(adrian, -12, -12, 1, 20 - 10 * t, _safeLight);
      case _CampGesture.knocks:
        final Offset log = seats[0] + const Offset(0, 5);
        for (int i = 0; i < 4; i++) {
          if (tick >= i * 2 + 9) {
            box(log, i * 7 - 12, 0, 4, 3, _paper);
          }
        }
        if (tick >= 15) {
          final Offset ring = adrian + const Offset(-10, -16);
          box(ring, -3, -3, 6, 6, _lampLight);
          box(ring, -2, -2, 4, 4, _ink);
          shine(ring + const Offset(3, -3));
        }
      case _CampGesture.listen:
        if (tick < 20) {
          for (int i = 0; i < 3; i++) {
            box(jason, 11 + i * 4, -31 - i * 2, 2, 2 + (tick + i) % 5, _moonLight);
          }
        }
      default:
        break;
    }
  }

  @override
  bool shouldRepaint(_CampProps oldDelegate) => oldDelegate.tick != tick || oldDelegate.gesture != gesture || !listEquals(oldDelegate.seats, seats);
}
