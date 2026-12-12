part of '../game_app.dart';

/// The last bus is seen from the other side of its doors. The clearing
/// moves more slowly than the trees against the window.
class _MorningCoach extends StatelessWidget {
  const _MorningCoach(this.s, this.tick);
  final Session s;
  final int tick;
  @override
  Widget build(BuildContext context) {
    final double t = tick.toDouble();
    if (tick < 25) {
      final double climb = _part(t, 14, 22);
      return Stack(
        fit: StackFit.expand,
        children: [
          const Positioned(right: 0, top: 0, width: 448, height: 144, child: _Art('assets/exploration/rooms/dawn-road.png', fit: BoxFit.fill)),
          Positioned(
            left: 87 + 55 * _part(t, 1, 21),
            top: 70 - 14 * climb,
            width: 32,
            height: 48,
            child: Opacity(opacity: 1 - _part(t, 19, 23), child: _Actor.side('dawn', 1, 6 + tick % 4)),
          ),
          if (tick >= 21)
            Positioned(
              left: 149,
              top: 71,
              width: 17 * _part(t, 21, 24),
              height: 38,
              child: const ColoredBox(color: _night),
            ),
        ],
      );
    }
    final double settle = Curves.easeInOut.transform(_part(t, 26, 47));
    final double travel = _part(t, 38, 95);
    final double gaze = _part(t, 51, 58) * (1 - _part(t, 91, 97));
    final double reflection = _part(t, 55, 72) * (1 - _part(t, 91, 109));
    return Stack(
      key: const ValueKey('morning-coach'),
      fit: StackFit.expand,
      children: [
        const ColoredBox(color: _panel),
        Positioned(
          left: 58,
          top: 22,
          width: 213,
          height: 72,
          child: ClipRect(
            child: Stack(
              fit: StackFit.expand,
              children: [
                // The stop and coach are painted on the right half of this set.
                const Positioned(left: -7, top: -32, width: 448, height: 144, child: _Art('assets/exploration/rooms/dawn-road.png', fit: BoxFit.fill)),
                Positioned(left: -137 + travel * 383, top: -131, width: 400, height: 266, child: const _CampWorld(0, vacant: true)),
                CustomPaint(painter: _Pines(tick)),
                const ColoredBox(color: Color(0x5d1e3549)),
                for (int i = 0; i < 5; i++)
                  if (s.memories.contains(chapterIds[i]) && reflection > 0)
                    Positioned(
                      key: ValueKey('glass-${chapterIds[i]}'),
                      left: 16 + i * 36,
                      top: 6,
                      width: 33,
                      height: 54,
                      child: Opacity(
                        opacity: reflection * .89 * _part(t, 55 + i * 3, 63 + i * 3),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            _Actor.side(const ['rose', 'stage', 'forest', 'photographer', 'radio'][i], 0, 4),
                            Positioned(
                              left: 9,
                              top: i == 3 ? 24 : 32,
                              width: 15,
                              height: 12,
                              child: CustomPaint(painter: _Memento(i)),
                            ),
                          ],
                        ),
                      ),
                    ),
                if (tick >= 123)
                  Positioned(
                    left: 86,
                    top: 16,
                    width: 34,
                    height: 51,
                    child: Opacity(opacity: _part(t, 123, 136) * .53, child: _Actor.side('radio', 0, tick % 13 == 0 ? 1 : 0)),
                  ),
              ],
            ),
          ),
        ),
        CustomPaint(painter: _Interior(tick, s.understood)),
        Positioned(left: 1, top: 42, width: 54, height: 81, child: _Actor.side('driver', tick >= 91 && tick < 98 ? 1 : 3, tick >= 90 && tick < 96 ? 4 : 0)),
        Positioned(
          left: 48 + 60 * settle,
          top: 46 + 13 * settle,
          width: 50,
          height: 75,
          child: _Actor.side(
            'dawn',
            settle < 1
                ? 1
                : gaze > .5
                ? 2
                : 3,
            settle < 1
                ? 6 + tick % 4
                : s.understood && tick > 105 && tick < 119
                ? 4
                : 0,
          ),
        ),
        CustomPaint(painter: _Upholstery(tick, s.understood)),
      ],
    );
  }
}

class _Pines extends CustomPainter {
  const _Pines(this.tick);
  final int tick;
  @override
  void paint(Canvas canvas, Size size) {
    final Paint ink = Paint()..isAntiAlias = false;
    for (int i = 0; i < 5; i++) {
      final double x = ((tick - 38).clamp(0, 120) * 9 + i * 89) % 445 - 25;
      final double width = 5 + i % 3 * 3;
      ink.color = const Color(0xff141e25);
      canvas.drawRect(Rect.fromLTWH(x, 0, width, 72), ink);
      for (int j = 0; j < 4; j++) {
        canvas.drawRect(Rect.fromLTWH(x - 6 - j * 4, j * 5, 12 + width + 8 * j, 5), ink);
      }
    }
  }

  @override
  bool shouldRepaint(_Pines old) => old.tick != tick;
}

/// Rose and Émile keep their prints. The flower, folded map and spool
/// occupy their own places even when an adjacent souvenir is absent.
class _Memento extends CustomPainter {
  const _Memento(this.index);
  final int index;
  @override
  void paint(Canvas canvas, Size size) {
    final Paint ink = Paint()..isAntiAlias = false;
    void box(double x, double y, double w, double h, Color c) => canvas.drawRect(Rect.fromLTWH(x, y, w, h), ink..color = c);
    switch (index) {
      case 0:
      case 3:
        box(0, 1, 15, 10, _paper);
        box(2, 2, 11, 7, _ink);
        for (int i = 0; i < (index == 0 ? 3 : 2); i++) {
          box(3 + i * 3, 4, 2, 4, _quiet);
        }
      case 1:
        box(7, 4, 1, 8, _quiet);
        box(5, 1, 5, 8, _blood);
        box(3, 3, 9, 4, _paper);
        box(6, 4, 3, 2, _ember);
      case 2:
        box(0, 2, 15, 9, _paper);
        for (int i = 0; i < 3; i++) {
          box(1 + i * 5, 7 - i * 2, 4, 1, _emberDeep);
          box(4 + i * 5, 3, 1, 8, _rim);
        }
      case 4:
        box(0, 1, 15, 10, _night);
        for (final double x in [2.0, 9.0]) {
          box(x, 3, 4, 5, _rim);
          box(x + 1, 4, 2, 3, _night);
        }
    }
  }

  @override
  bool shouldRepaint(_Memento old) => old.index != index;
}

class _Interior extends CustomPainter {
  const _Interior(this.tick, this.understood);
  final int tick;
  final bool understood;
  @override
  void paint(Canvas canvas, Size size) {
    final Paint ink = Paint()..isAntiAlias = false;
    void box(double x, double y, double w, double h, Color c) => canvas.drawRect(Rect.fromLTWH(x, y, w, h), ink..color = c);
    box(0, 0, 288, 16, _ink);
    box(0, 16, 288, 2, _rim);
    box(0, 22, 47, 63, _line);
    box(51, 19, 7, 84, _ink);
    box(58, 19, 214, 3, _ink);
    box(271, 19, 6, 80, _ink);
    box(0, 94, 288, 5, _ink);
    box(0, 99, 288, 2, _emberDeep);
    for (final double x in [65.0, 208.0]) {
      box(x, 23, 2, 70, const Color(0x26fff5de));
      box(x + 3, 23, 1, 70, const Color(0x26fff5de));
    }
    for (final double x in [38.0, 143.0, 213.0]) {
      box(x, 81, 18, 40, _ink);
      box(x + 2, 83, 14, 36, const Color(0xff63353a));
      box(x + 2, 83, 14, 4, _parchment);
      box(x - 32, 116, 48, 13, _ink);
      box(x - 30, 116, 45, 7, _wine);
    }
    box(22, 9, 24, 7, _line);
    if (tick >= 95) {
      box(24, 11, 20, 5, _lampLight);
      for (int j = 0; j < 34; j++) {
        box(24 - j * 1.6, 16 + j * 3, 20 + j * 4, 3, _lampLight.withValues(alpha: .21 - j * .005));
      }
    }
    if (understood && tick >= 100) {
      box(1, 74, 14, 9, _ink);
      box(3, 76, 10, 3, _ember);
    }
    if (tick >= 123) {
      for (int i = 0; i < 4; i++) {
        if (tick >= 123 + i * 2) {
          box(14 + i * 6, 39 - i % 2 * 4, 3, i == 3 ? 11 : 5, i == 3 ? _lampLight : _paper);
        }
      }
    }
  }

  @override
  bool shouldRepaint(_Interior old) => old.tick != tick || old.understood != understood;
}

class _Upholstery extends CustomPainter {
  const _Upholstery(this.tick, this.understood);
  final int tick;
  final bool understood;
  @override
  void paint(Canvas canvas, Size size) {
    final Paint ink = Paint()..isAntiAlias = false;
    void box(double x, double y, double w, double h, Color c) => canvas.drawRect(Rect.fromLTWH(x, y, w, h), ink..color = c);
    // Dashboard, wheel and the cord of the driver's lamp.
    box(0, 84, 18, 30, _ink);
    box(0, 85, 16, 3, _rim);
    box(6, 79, 3, 10, _ink);
    box(3, 77, 12, 3, _ink);
    box(4, 76, 11, 1, _ember);
    final double pull = 5 * math.sin(math.pi * _part(tick.toDouble(), 90, 98));
    box(41, 16, 1, 44 + pull, _rim);
    box(40, 58 + pull, 3, 4, _ember);
    if (tick > 89 && tick < 98) {
      box(36, 65, 6, 6, _line);
      box(39, 59 + pull, 4, 6, _parchment);
    }
    box(0, 118, 288, 26, _ink);
    for (final double x in [0.0, 63.0, 113.0, 183.0, 253.0]) {
      box(x, 112, 43, 32, _ink);
      box(x + 2, 114, 39, 30, const Color(0xff4b2930));
      box(x + 2, 114, 39, 3, _wine);
      box(x + 9, 114, 26, 8, _rim);
      box(x + 9, 114, 26, 2, _parchment);
    }
    if (understood) {
      box(182, 85, 2, 27, _emberDeep);
      box(177, 83, 7, 2, _ember);
      box(177, 85, 2, 3, _ember);
      for (int i = 0; i < 7; i++) {
        box(176.0 + i, 91.0 + i * 3, 14.0 - i * 2, 3, _lampLight);
      }
      final int slack = (tick - 107).clamp(0, 12);
      if (slack < 9) {
        box(176, 96.0 + slack, 13, 2, _blood);
      }
      for (int i = 0; i < 9; i++) {
        box(176 - i * (1 + slack / 5), 96 + slack + math.sin(i * 1.2) * 2, 4, 2, _blood);
      }
    }
  }

  @override
  bool shouldRepaint(_Upholstery old) => old.tick != tick || old.understood != understood;
}
