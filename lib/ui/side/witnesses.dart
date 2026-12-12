part of '../game_app.dart';

/// One actor may leave their usual mark in a room. Both the hit area and
/// proximity checks use the moving feet. The route belongs to this visit.
class _WitnessWalk {
  _WitnessWalk(this.actor, this.x, this.end, {this.delay = 0, this.escort = false});
  final String actor;
  double x;
  final double end;
  int delay;
  final bool escort;
  int stride = 0;
  bool moving = false;
  bool get done => delay == 0 && x == end;
  int get direction => x < end ? 1 : 3;

  static _WitnessWalk? entrance(StageRoom room, Set<String> seen) {
    if (room.backdrop == 'noir-alley' && !seen.any(const {'blanc', 'lieutenant', 'ticket', 'phone'}.contains)) {
      return _WitnessWalk('blanc', room.residents['lieutenant']!.x - 37, room.residents['blanc']!.x, delay: 62);
    }
    if (room.backdrop == 'circus-photoTent' && !seen.contains('photographer')) {
      return _WitnessWalk('photographer', room.doors[7]!.x - 17, room.residents['photographer']!.x, delay: 11);
    }
    return null;
  }

  /// A guide walks a few paces, waits and looks back until we follow.
  static _WitnessWalk? guide(StageRoom room, String discovery, double from) {
    final (String, double)? route = switch ((room.backdrop, discovery)) {
      ('noir-depot', 'rose') => ('rose', room.doors[7]!.x + 30),
      ('stage-foyer', 'voice') => ('usher', room.spots['bell']!.x - 36),
      ('stage-seamstress', 'seam') => ('seam', room.doors[8]!.x - 64),
      ('forest-quay', 'ferry') => ('ferry', room.doors[7]!.x - 33),
      ('circus-photoTent', 'photographer') => ('photographer', room.doors[7]!.x - 32),
      ('radio-cuttingRoom', 'curfew') => ('engineer', room.doors[7]!.x - 38),
      _ => null,
    };
    return route == null ? null : _WitnessWalk(route.$1, from, route.$2, delay: 6, escort: true);
  }

  StageSpot at(StageSpot mark) => StageSpot([x, mark.y, mark.extra]);

  /// The lieutenant questions Blanc across the bins. They break off when
  /// Freddy approaches, even if he has not yet picked up the ticket.
  String? get speaker => actor != 'blanc' || delay <= 4 || delay > 40
      ? null
      : delay >= 23
      ? 'lieutenant'
      : delay < 20
      ? 'blanc'
      : null;
  double get curtain => actor == 'photographer' && !escort ? (delay / 9).clamp(0, 1) : 0;

  void advance(double player, bool addressed) {
    moving = false;
    if (actor == 'blanc' && (addressed || player > x - 36)) {
      delay = 0;
    }
    if (addressed || done) {
      return;
    }
    if (delay > 0) {
      delay--;
      return;
    }
    if (escort && (x - player).abs() > 59 && (end - x).sign == (x - player).sign) {
      return;
    }
    moving = true;
    stride++;
    x += (end - x).clamp(-5, 5);
  }
}

/// Speech that can be interrupted, overheard or missed. It never gives
/// the answer to an investigation or acquires a discovery.
class _Overheard extends StatelessWidget {
  const _Overheard(this.speaker, this.lens, this.at);
  final String speaker;
  final _Lens lens;
  final double at;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final Offset position = lens.at(at, Stage.floor - 58);
      final double width = math.min(200, box.maxWidth - 12);
      if (position.dx < 0 || position.dx > box.maxWidth || width < 100 || position.dy < 80) {
        return const SizedBox.shrink();
      }
      return Stack(
        children: [
          Positioned(
            left: (position.dx - width / 2).clamp(6, box.maxWidth - width - 6),
            bottom: box.maxHeight - position.dy,
            width: width,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: _Frame(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: Text(speaker == 'blanc' ? strings.staging.denial : strings.staging.question, style: _display(16), textAlign: TextAlign.center),
                ),
              ),
            ),
          ),
        ],
      );
    },
  );
}
