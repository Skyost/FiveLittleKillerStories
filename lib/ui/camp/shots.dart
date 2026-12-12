part of '../game_app.dart';

/// Use the same 144-row sets and foot line as the playable rooms. A
/// portrait crop can be as narrow as the space between the two leads.
class _Tableau extends StatelessWidget {
  const _Tableau({required this.chapter, required this.shot, required this.time, this.walking = true, this.facing = 1});
  final bool walking;
  final int facing;
  final int chapter;
  final _Shot shot;
  final double time;

  static const _entrances = ['noir-alley', 'stage-curtainCall', 'forest-ford', 'circus-boxOffice-without-coin', 'radio-studio'];
  static const _past = ['noir-depot', 'stage-modelShop', 'forest-quay', 'circus-photoTent', 'radio-cuttingRoom'];
  static const _revelations = ['noir-studio', 'stage-rehearsal', 'forest-refuge', 'circus-railway', 'radio-messages'];

  @override
  Widget build(BuildContext context) {
    if (shot == _Shot.crossing && chapter == 0) {
      return _Negative(time, walking, facing);
    }
    final bool leaving = shot == _Shot.closing;
    final bool arriving = shot == _Shot.opening;
    final double t = time;
    final bool crossing = shot == _Shot.crossing;
    final bool reveal = shot == _Shot.restore;
    final String room = switch (shot) {
      _Shot.opening => _entrances[chapter],
      _Shot.closing => const ['noir-alley-without-ticket', 'stage-curtainCall', 'forest-ford', 'circus-ring', 'radio-studio'][chapter],
      _Shot.crossing => _past[chapter],
      _Shot.restore => _revelations[chapter],
      _Shot.road => 'dawn-road',
      _Shot.trapped => 'dawn-rescue',
    };
    final double entry = crossing ? _part(t, 0, .7) : _part(t, .22, .73);
    final double pan = arriving
        ? (1 - entry) * .16
        : crossing
        ? (.5 - t) * .24
        : 0;
    final Alignment anchor = Alignment(switch (room) {
      'circus-boxOffice-without-coin' => -.38,
      'stage-curtainCall' => .96,
      'dawn-road' => 1,
      'noir-depot' => .87,
      _ => pan,
    }, 0);
    final int stride = 6 + (t * 22).floor() % 4;
    Widget actor(String who, double x, {double feet = 112, int facing = 0, int pose = 0, double height = 48, double opacity = 1}) => Positioned(
      left: 144 + x - height / 3,
      top: feet - height * 45 / 48,
      width: height * 2 / 3,
      height: height,
      child: Opacity(
        opacity: opacity,
        child: _Actor.side(who, facing, pose),
      ),
    );
    Widget guest(int role, int pose, double x, {double feet = 112, double opacity = 1, double scale = 1}) => Positioned(
      left: 144 + x - 24 * scale,
      top: feet - 45 * scale,
      width: 48 * scale,
      height: 48 * scale,
      child: Opacity(opacity: opacity, child: _Actor.vignette(role, pose)),
    );
    int bow(double start, double end) => (3 * math.sin(math.pi * _part(t, start, end))).round();
    final Widget set = Stack(
      fit: StackFit.expand,
      children: [
        _Art('assets/exploration/rooms/$room.png', alignment: anchor),
        if (arriving && chapter == 0) ...[
          actor('noir', -5, facing: 1, pose: t < .78 ? 2 : 0),
          actor('lieutenant', 80 - 55 * entry, facing: 3, pose: entry == 1 ? 3 : stride),
        ],
        if (arriving && chapter == 1) guest(0, bow(.52, .9), 0, feet: 131 - 19 * _part(t, .3, .50)),
        if (arriving && chapter == 2) ...[
          actor('shadow', 17, feet: 88, height: 33, opacity: _part(t, .2, .6), pose: t < .72 ? 4 : 0),
          actor('forest', -21, feet: 125, facing: 2, pose: t > .6 ? 5 : 0),
        ],
        if (arriving && chapter == 3) actor('circus', -64 + 48 * entry, facing: 1, pose: entry == 1 ? 4 : stride),
        if (arriving && chapter == 4) actor('dawn', -20, facing: 1, pose: t < .67 ? 4 : 5),
        if (crossing) actor(chapterIds[chapter], -25 + 25 * entry, facing: facing, pose: !walking || entry == 1 ? (t > .86 ? 5 : 0) : 6 + (entry * 12).floor() % 4),
        if (reveal && chapter == 0) ...[
          actor('rose', 18, facing: 3, pose: t < .55 ? 0 : 4),
          actor('radio', -36 + 45 * entry, height: 33, facing: 1, pose: entry == 1 ? 4 : stride, opacity: entry),
          if (entry > .78)
            Positioned(
              left: 147,
              top: 87,
              width: 15 * _part(entry, .78, 1),
              height: 5,
              child: const ColoredBox(color: Color(0xff565063)),
            ),
        ],
        if (reveal && chapter == 1) ...[
          actor(
            'stage',
            -22 + 15 * _part(t, 0, .2) - 25 * _part(t, .29, .45) + 32 * _part(t, .54, .73),
            pose: t >= .73 ? 4 : stride,
            facing: t < .2
                ? 1
                : t < .45
                ? 3
                : t < .73
                ? 1
                : 0,
          ),
          actor('mask', 25, pose: 5, opacity: 1 - _part(t, .32, .72)),
          if (t > .52) guest(1, bow(.55, .93), 21, opacity: _part(t, .52, .73)),
        ],
        if (reveal && chapter == 3) ...[
          actor('clown', 15, pose: t < .36 ? 0 : 4, facing: 3),
          actor('radio', -28 + 30 * entry, height: 30, facing: 1, pose: entry == 1 ? 4 : stride, opacity: entry),
        ],
        if (reveal && chapter == 4 && t > .72) actor('radio', -10 + 12 * _part(t, .72, .90), height: 39, pose: t > .9 ? 3 : stride, facing: t > .9 ? 0 : 1, opacity: _part(t, .72, .90)),
        if (leaving && chapter == 0) ...[
          actor('noir', -22, pose: t < .42 ? 4 : 5, facing: 1),
          actor('lieutenant', 19, pose: t < .42 ? 0 : 4, facing: 3),
          Positioned(
            left: 127 + 21 * _part(t, .13, .48),
            top: 83,
            width: 15,
            height: 12,
            child: const CustomPaint(painter: _SchoolPortrait(false, true, 1)),
          ),
        ],
        if (leaving && chapter == 1) ...[
          actor('stage', -17, pose: 4, opacity: 1 - _part(t, .58, .88)),
          guest(1, bow(.05, .79), 16),
        ],
        if (leaving && chapter == 2) ...[
          actor('forest', -22 + 13 * entry, facing: 1, pose: entry == 1 ? 4 : stride),
          guest(2, (entry * 3).round(), 11, opacity: 1 - _part(t, .5, .92)),
          actor('shadow', 60 - 42 * entry, feet: 93, height: 37, opacity: entry),
        ],
        if (leaving && chapter == 3) ...[
          actor('circus', -18, facing: 1, pose: 5),
          actor('clown', 18, facing: 3, pose: 4, opacity: 1 - _part(t, .37, .53)),
          actor('circus', 18, facing: 3, opacity: _part(t, .37, .53)),
        ],
        if (leaving && chapter == 4) ...[
          actor('dawn', -16, facing: 1, pose: 3, opacity: 1 - entry),
          actor('radio', -16, facing: 1, height: 35, pose: 3, opacity: entry),
        ],
        if (shot == _Shot.trapped) actor('dawn', 0, pose: 3),
        if (shot == _Shot.road) actor('dawn', -61 + 64 * entry, facing: 1, pose: stride, opacity: 1 - _part(t, .65, .76)),
        if (arriving && chapter == 0 && t < .42) ...[
          ColoredBox(color: _ink.withValues(alpha: 1 - _part(t, .29, .42))),
          Positioned(
            left: 84,
            top: 44,
            width: 120,
            height: 33,
            child: Opacity(opacity: 1 - _part(t, .28, .39), child: _Actor.campStrip('handoff', (_part(t, .01, .27) * 9).round(), columns: 10)),
          ),
        ],
        CustomPaint(painter: _Effects(chapter, shot, t)),
        if (arriving && chapter == 1 && t < .29) guest(3, const [0, 1, 2, 3, 0, 1, 2, 3, 2, 1, 0, 0, 0, 0][(t * 48).round().clamp(0, 13)], 0, scale: 1.75, feet: 124, opacity: 1 - _part(t, .19, .28)),
      ],
    );
    // Cut to the listener or the decisive detail, keeping both figures
    // inside a narrow portrait crop. The zoom is independent of the walk.
    final (double zoom, double focusX, double focusY) = switch (shot) {
      _Shot.crossing when t < .22 => (1.28 - .28 * t / .22, 119.0, 86.0),
      _Shot.opening when chapter == 4 && t < .36 => (1.9, 144.0, 45.0),
      _Shot.opening when chapter == 0 && t > .63 => (1.30, 154.0, 85.0),
      _Shot.opening when chapter == 2 && t > .52 && t < .78 => (1.65, 161.0, 76.0),
      _Shot.opening when chapter == 3 && t < .36 => (1.75, 115.0, 79.0),
      _Shot.restore when t > .44 && t < .90 => (chapter == 2 ? 1.26 : 1.55, 144.0, chapter == 2 ? 72.0 : 82.0),
      _Shot.closing when t > .29 && t < .76 => (1.56, 145.0, 85.0),
      _Shot.trapped when t > .42 => (1.42, 144.0, 77.0),
      _ => (1.0, 144.0, 72.0),
    };
    return ClipRect(
      child: LayoutBuilder(
        builder: (context, box) =>
            // Fit the action between the title and subtitles. A very wide
            // window has dark wings, so the far ends of the set never repeat.
            ColoredBox(
              color: _ink,
              child: Center(
                child: SizedBox(
                  width: math.min(box.maxWidth, box.maxHeight * (chapter == 4 ? 2.45 : 3.18)),
                  height: math.min(box.maxHeight, box.maxWidth / .58),
                  child: ClipRect(
                    child: FittedBox(
                      fit: BoxFit.cover,
                      alignment: Alignment(0, chapter == 4 ? 0 : .46),
                      child: SizedBox(
                        width: 288,
                        height: 144,
                        child: Transform.scale(scale: zoom, alignment: Alignment((focusX - 144) / 65, (focusY - 72) / 34), child: set),
                      ),
                    ),
                  ),
                ),
              ),
            ),
      ),
    );
  }
}

double _part(double t, double start, double end) => ((t - start) / (end - start)).clamp(0, 1);

/// Pixel effects painted in front of the actors, in set coordinates.
class _Effects extends CustomPainter {
  const _Effects(this.chapter, this.shot, this.t);
  final int chapter;
  final _Shot shot;
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint ink = Paint()..isAntiAlias = false;
    void box(num x, num y, num w, num h, Color c) => canvas.drawRect(Rect.fromLTWH(x.roundToDouble(), y.roundToDouble(), w.roundToDouble(), h.roundToDouble()), ink..color = c);
    void curtain(double fraction, Color fabric) {
      final double edge = (144 * fraction).roundToDouble();
      for (int i = 0; i < edge; i += 6) {
        final double w = math.min(6, edge - i);
        for (final double x in [i.toDouble(), 288 - i - w]) {
          box(x, 0, w, 144, fabric);
          box(x, 0, 1, 144, _ink.withValues(alpha: .5));
          box(x + 1, 0, 1, 144, _paper.withValues(alpha: .09));
        }
      }
    }

    void rain() {
      for (int i = 0; i < 83; i++) {
        final double y = (i * 41 + t * 440) % 144;
        box((i * 37 - 54 * t) % 288, y, 1, 3 + i % 5, _rain);
      }
    }

    void coin(double x, double y) {
      final double w = 1 + 3 * math.cos(10 * math.pi * t).abs();
      box(x - w, y - 4, 2 * w, 8, _emberDeep);
      box(x - w, y - 3, 2 * w, 5, _lampLight);
      box(x - w, y - 3, 1, 3, _paper);
    }

    void signal() {
      for (int i = 0; i < 47; i++) {
        final double h = (2 + 10 * math.sin(t * 21 + i * .25).abs() * math.sin(i * 7.7 + t * 52).abs()) * math.sin(i * math.pi / 47);
        box(98 + i * 2, 60 - h, 1, 2 * h + 1, _lampLight);
      }
    }

    void printFrame(double open) {
      final double w = 44 + 112 * open;
      box(0, 0, 144 - w, 144, _ink);
      box(144 + w, 0, 144 - w, 144, _ink);
      for (final double x in [144 - w - 6, 144 + w + 2]) {
        for (int y = 0; y < 148; y += 9) {
          box(x, y, 4, 5, _rim);
        }
      }
      box(144 - w, 0, 2 * w, 144, _safeLight.withValues(alpha: .38 * (1 - open)));
    }

    void branches(double open) {
      for (int i = 0; i < 22; i++) {
        final double w = (170 + 20 * math.sin(i * 23 + t * 10)) * (1 - open);
        final Color c = i.isEven ? const Color(0xff102721) : const Color(0xff0a1a1b);
        for (int j = 0; j < 8; j++) {
          box(0, i * 7 + j, w - j * 4, 1, c);
          box(288 - w + 4 * j, i * 7 + j, w - j * 4, 1, c);
        }
      }
    }

    void staticNoise(double strength) {
      for (int i = 0; i < 120; i++) {
        box((i * 137 + t * 854) % 288, (i * 51 + 340 * t) % 144, 20 + i % 84, 1, _moonLight.withValues(alpha: strength * .5));
      }
    }

    if (shot == _Shot.opening) {
      switch (chapter) {
        case 0:
          if (t > .32) {
            rain();
          }
          final double drop = _part(t, .26, .5);
          if (drop < 1) {
            box(140, 64 + 53 * drop * drop, 2, 4, _moonLight);
          } else if (t < .69) {
            final double ripple = _part(t, .5, .69) * 23;
            box(140 - ripple, 117, 2 * ripple, 1, _moonLight);
            box(140 - ripple / 2, 120, ripple, 1, _rain);
          }
        case 1:
          for (int row = 0; row < 2; row++) {
            for (int i = 0; i < 11; i++) {
              final int x = 4 + 28 * i - row * 12;
              box(x, 108 + row * 14, 25, 26, _ink);
              box(x + 2, 110 + row * 14, 21, 24, const Color(0xff431b35));
            }
          }
          curtain(1 - _part(t, .23, .48), const Color(0xff672444));
        case 2:
          branches(_part(t, .04, .48));
          if (t > .57) {
            final double r = (t - .57) * 60;
            box(159 - r, 93, r * 2, 1, _line);
            box(159 - r * .7, 96, r * 1.4, 1, _quiet);
          }
        case 3:
          final double u = _part(t, .04, .68);
          coin(113 + 49 * u, 108 - 58 * math.pow(1 - u, 2).toDouble() - (1 - u) * math.sin(u * math.pi * 3).abs() * 17);
        case 4:
          signal();
          if (t < .45) {
            staticNoise(1 - _part(t, .1, .45));
          }
          box(122, 26, 44, 17, _ink);
          const digits = [
            '111101101101111',
            '010110010010111',
            '111001111100111',
            '111001111001111',
            '101101111001001',
            '111100111001111',
            '111100111101111',
            '111001010010010',
            '111101111101111',
            '111101111001111',
          ];
          for (final (int i, int n) in const [2, 3, 5, 9].indexed) {
            for (int j = 0; j < 15; j++) {
              if (digits[n][j] == '1') {
                box(126 + i * 9 + (i >= 2 ? 3 : 0) + j % 3 * 2, 29 + j ~/ 3 * 2, 2, 2, _ember);
              }
            }
          }
          if ((t * 12).floor().isEven) {
            box(143, 31, 2, 2, _ember);
            box(143, 36, 2, 2, _ember);
          }
      }
    } else if (shot == _Shot.crossing) {
      final double open = _part(t, .05, .72);
      switch (chapter) {
        case 1:
          curtain(1 - open, const Color(0xff562440));
        case 2:
          rain();
          branches(open);
        case 3:
          curtain(1 - open, const Color(0xff923831));
        case 4:
          staticNoise(1 - open);
          signal();
      }
    } else if (shot == _Shot.restore) {
      if (chapter == 0 || chapter == 3) {
        printFrame(.08);
        final double at = chapter == 0 ? .68 : .67;
        if (t >= at && t < at + .13) {
          box(91, 0, 106, 144, _paper.withValues(alpha: .58 * (1 - _part(t, at, at + .13))));
        }
      } else if (chapter == 2) {
        // The float meets the water line, then the path appears on the map.
        box(101, 39, 86, 66, _ink);
        box(104, 42, 80, 60, const Color(0xffd0b886));
        box(104, 79, 80, 23, const Color(0xff597277));
        box(110, 44 + 34 * _part(t, 0, .42), 5, 11, _emberDeep);
        for (int i = 0; i < 60 * _part(t, .42, .84); i++) {
          box(113 + i, 78 - i * .4 + math.sin(i * .22) * 5, 2, 2, const Color(0xff842e26));
        }
        if (t > .84) {
          box(168, 44, 10, 9, _wine);
          box(166, 52, 14, 2, _wine);
          box(172, 55, 3, 2, _wine);
          box(171, 42, 4, 2, _wine);
        }
      } else if (chapter == 4) {
        if (t < .75) {
          signal();
        }
        for (int i = 0; i < 4; i++) {
          if (t > (i + 1) * .18) {
            box(127 + i * 10, 74, 5, 5, i == 3 ? _lampLight : _paper);
          }
        }
      }
    } else if (shot == _Shot.closing) {
      if (chapter == 0) {
        rain();
      } else if (chapter == 1) {
        curtain(_part(t, .63, .96), const Color(0xff632446));
      } else if (chapter == 2) {
        rain();
      } else if (chapter == 3) {
        coin(144 + 12 * t, 36 + 80 * t * t);
      } else {
        signal();
        staticNoise(t);
      }
      box(0, 0, 288, 144, _ink.withValues(alpha: _part(t, .85, 1)));
    } else if (shot == _Shot.trapped) {
      signal();
      staticNoise(_part(t, .25, .96));
    } else {
      for (int i = 0; i < 56; i++) {
        box(123 - i * 3, 98 - i * .25, 3, 5 + i * .6, _lampLight.withValues(alpha: (56 - i) / 145 * _part(t, .1, .68)));
      }
    }
  }

  @override
  bool shouldRepaint(_Effects oldDelegate) => oldDelegate.t != t || oldDelegate.chapter != chapter || oldDelegate.shot != shot;
}

class _Tram extends CustomPainter {
  const _Tram();
  @override
  void paint(Canvas canvas, Size size) {
    final Paint ink = Paint()..isAntiAlias = false;
    void box(double x, double y, double w, double h, Color c) => canvas.drawRect(Rect.fromLTWH(x, y, w, h), ink..color = c);
    canvas.scale(size.width / 250, size.height / 72);
    box(1, 6, 248, 57, _panel);
    box(6, 2, 238, 5, _line);
    box(2, 42, 247, 16, _wine);
    box(2, 42, 247, 2, _ember);
    for (int i = 0; i < 8; i++) {
      final double x = 9 + i * 30;
      box(x, 12, 22, 25, _ink);
      box(x + 1, 13, 20, 20, _blueInk);
      box(x + 1, 13, 20, 3, _rim);
      box(x + 3, 17, 1, 16, _quiet);
    }
    for (final x in [20.0, 42.0, 206.0, 228.0]) {
      canvas.drawCircle(Offset(x, 64), 7, ink..color = _night);
      box(x - 2, 62, 4, 4, _rim);
    }
  }

  @override
  bool shouldRepaint(_Tram oldDelegate) => false;
}
