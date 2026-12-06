part of '../game_app.dart';

/// Colours of the metal, wood and paper the machines are made of.
const _steel = Color(0xff9aa7ad);
const _sleeper = Color(0xff3a2a1e);
const _bed = Color(0xff16242a);
const _card = Color(0xffe8dcc0);

/// A plan of tracks or lines, with points that the player throws.
///
/// The route the current points give is traced in ember from the start, so
/// every throw shows at once where the tram or the signal now goes.
class _Rails extends StatelessWidget {
  const _Rails({required this.m, required this.press});
  final Mechanism m;
  final ValueChanged<int> press;
  @override
  Widget build(BuildContext context) {
    final Puzzle p = m.puzzle;
    final List<String> rows = p.grid;
    final int width = rows.first.length;
    final Itinerary route = m.route;
    String station(int stop) => stop - 1 < p.positions.length ? p.positions[stop - 1] : 'ABCD'[stop - 1];
    final String trip =
        '${[
          strings.rails.departure,
          ...route.stops.map(station),
        ].join(' → ')}${route.arrived ? strings.rails.arrival : strings.rails.interrupted}';
    return LayoutBuilder(
      builder: (context, box) {
        final double side = math.min(46, box.maxWidth / width).floorToDouble();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Semantics(
              label: strings.rails.plan(trip: trip),
              child: SizedBox(
                width: side * width,
                height: side * rows.length,
                child: Stack(
                  children: [
                    Positioned.fill(child: CustomPaint(painter: _RailsPainter(rows, [...m.values], route))),
                    for (int y = 0; y < rows.length; y++)
                      for (int x = 0; x < width; x++)
                        if (int.tryParse(rows[y][x]) case final int points)
                          Positioned(
                            left: x * side,
                            top: y * side,
                            width: side,
                            height: side,
                            child: _Handle(
                              key: ValueKey('control-$points'),
                              label: strings.rails.switchTrack(label: p.labels[points], branch: m.values[points] == 0 ? strings.rails.branchUp : strings.rails.branchDown),
                              onTap: () => press(points),
                              child: const SizedBox.expand(),
                            ),
                          ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 12,
              runSpacing: 4,
              children: [
                for (int i = 0; i < p.positions.length; i++)
                  Text(
                    strings.rails.station(code: 'ABCD'[i], name: p.positions[i]),
                    style: _label(color: route.stops.contains(i + 1) ? _ember : _quiet),
                  ),
              ],
            ),
            const SizedBox(height: 6),
            Text(trip, style: _prose(16, color: route.arrived ? _paper : _quiet)),
          ],
        );
      },
    );
  }
}

class _RailsPainter extends CustomPainter {
  const _RailsPainter(this.rows, this.values, this.route);
  final List<String> rows;
  final List<int> values;
  final Itinerary route;

  static const _dx = [0, 1, 0, -1];
  static const _dy = [-1, 0, 1, 0];

  @override
  void paint(Canvas canvas, Size size) {
    final int width = rows.first.length;
    final double side = size.width / width;
    final double u = side / 12;
    final Paint fill = Paint()..isAntiAlias = false;
    void box(double x, double y, double w, double h, Color c) => canvas.drawRect(Rect.fromLTWH(x, y, w, h), fill..color = c);
    String at(int x, int y) => x < 0 || y < 0 || x >= width || y >= rows.length ? '.' : rows[y][x];
    Offset centre(int x, int y) => Offset((x + .5) * side, (y + .5) * side);
    Offset edge(int x, int y, int side4) => centre(x, y) + Offset(_dx[side4] * side / 2, _dy[side4] * side / 2);

    /// One piece of track from side [a] to side [b] of a cell, straight when
    /// they face each other and curved around their shared corner otherwise.
    Path piece(int x, int y, int a, int b, {double offset = 0}) {
      final Path path = Path();
      if ((a - b).abs() == 2) {
        final Offset normal = Offset(_dy[a].toDouble(), -_dx[a].toDouble()) * offset;
        path
          ..moveTo(edge(x, y, a).dx + normal.dx, edge(x, y, a).dy + normal.dy)
          ..lineTo(edge(x, y, b).dx + normal.dx, edge(x, y, b).dy + normal.dy);
        return path;
      }
      final Offset corner = centre(x, y) + Offset((_dx[a] + _dx[b]) * side / 2, (_dy[a] + _dy[b]) * side / 2);
      return path..addArc(Rect.fromCircle(center: corner, radius: side / 2 + offset), 0, math.pi * 2);
    }

    void lay(int x, int y, int a, int b, {double alpha = 1}) {
      final Rect cell = Rect.fromLTWH(x * side, y * side, side, side);
      canvas
        ..save()
        ..clipRect(cell);
      final Paint stroke = Paint()
        ..style = PaintingStyle.stroke
        ..isAntiAlias = false;
      canvas.drawPath(
        piece(x, y, a, b),
        stroke
          ..color = _sleeper.withValues(alpha: alpha)
          ..strokeWidth = 5 * u,
      );
      for (final double rail in [-1.4 * u, 1.4 * u]) {
        canvas.drawPath(
          piece(x, y, a, b, offset: rail),
          stroke
            ..color = _steel.withValues(alpha: alpha)
            ..strokeWidth = u,
        );
      }
      canvas.restore();
    }

    bool joins(int x, int y, int towards) {
      final String next = at(x + _dx[towards], y + _dy[towards]);
      return next != '.' && !(next == '-' && towards.isEven) && !(next == '|' && towards.isOdd);
    }

    box(0, 0, size.width, size.height, _bed);
    for (int y = 0; y < rows.length; y++) {
      for (int x = 0; x < width; x++) {
        box(x * side + side / 2 - u / 2, y * side + side / 2 - u / 2, u, u, const Color(0xff213239));
      }
    }
    for (int y = 0; y < rows.length; y++) {
      for (int x = 0; x < width; x++) {
        final String mark = rows[y][x];
        final int points = int.tryParse(mark) ?? -1;
        if (mark == '.') {
          continue;
        }
        if (mark == '/' || mark == '\\' || points >= 0) {
          // Points show both branches, the thrown one solid.
          for (final int state in [0, 1]) {
            final bool slash = points >= 0 ? state == 0 : mark == '/';
            if (points < 0 && state == 1) {
              continue;
            }
            final bool thrown = points >= 0 && values[points] == state;
            final double alpha = points >= 0 && !thrown ? .28 : 1;
            // A curve that leads nowhere is only drawn while the points send
            // the route into it, so that a derailment stays visible.
            for (final (int from, int to) in [(3, slash ? 0 : 2), (1, slash ? 2 : 0)]) {
              if (thrown || joins(x, y, from) && joins(x, y, to)) {
                lay(x, y, from, to, alpha: alpha);
              }
            }
          }
          if (points >= 0) {
            box(x * side + side / 2 - 2.5 * u, y * side + side / 2 - 2.5 * u, 5 * u, 5 * u, _ink);
            box(x * side + side / 2 - 1.5 * u, y * side + side / 2 - 1.5 * u, 3 * u, 3 * u, _rim);
            final TextPainter number = TextPainter(
              text: TextSpan(
                text: '${points + 1}',
                style: _label(color: _paper).copyWith(fontSize: math.max(9, 3.4 * u)),
              ),
              textDirection: TextDirection.ltr,
            )..layout();
            number.paint(canvas, Offset(x * side + u * .6, y * side + u * .2));
          }
          continue;
        }
        final bool across = mark == '-' || mark != '|' && (joins(x, y, 1) || joins(x, y, 3) || mark == 'S' || mark == 'E');
        final bool along = mark == '|' || mark != '-' && (joins(x, y, 0) || joins(x, y, 2)) && mark != 'S' && mark != 'E';
        if (mark == '#') {
          for (final int d in [0, 1, 2, 3]) {
            if (joins(x, y, d)) {
              lay(x, y, d, (d + 2) % 4);
            }
          }
          box(x * side + 3 * u, y * side + 3 * u, 6 * u, 6 * u, _ink);
          box(x * side + 4 * u, y * side + 4 * u, 4 * u, 4 * u, _blood);
          continue;
        }
        if (across) {
          lay(x, y, 3, 1);
        }
        if (along) {
          lay(x, y, 0, 2);
        }
      }
    }
    // The current route, laid in ember over the tracks.
    final Paint glow = Paint()
      ..style = PaintingStyle.stroke
      ..isAntiAlias = false
      ..strokeWidth = 2 * u
      ..color = _ember;
    final List<int> cells = route.cells;
    for (int i = 0; i < cells.length; i++) {
      final int x = cells[i] % width;
      final int y = cells[i] ~/ width;
      int side4(int other) {
        final int ox = other % width - x;
        final int oy = other ~/ width - y;
        return ox == 1 ? 1 : (ox == -1 ? 3 : (oy == 1 ? 2 : 0));
      }

      final int? into = i > 0 ? side4(cells[i - 1]) : null;
      final int? out = i + 1 < cells.length ? side4(cells[i + 1]) : (route.stopped != null ? side4(route.stopped!) : null);
      canvas
        ..save()
        ..clipRect(Rect.fromLTWH(x * side, y * side, side, side));
      if (into != null && out != null) {
        canvas.drawPath(piece(x, y, into, out), glow);
      } else if (into != null || out != null) {
        final Offset from = centre(x, y);
        canvas.drawLine(from, edge(x, y, into ?? out!), glow);
      }
      canvas.restore();
    }
    if (route.stopped case final int stop) {
      final double x = (stop % width) * side;
      final double y = (stop ~/ width) * side;
      for (int k = 0; k < 6; k++) {
        box(x + (3 + k) * u, y + (3 + k) * u, u * 1.2, u * 1.2, _blood);
        box(x + (8 - k) * u, y + (3 + k) * u, u * 1.2, u * 1.2, _blood);
      }
    }
    // Stations, the start and the terminus sit above the line.
    for (int y = 0; y < rows.length; y++) {
      for (int x = 0; x < width; x++) {
        final String mark = rows[y][x];
        final double left = x * side;
        final double top = y * side;
        if ('ABCD'.contains(mark)) {
          final bool passed = route.stops.contains('ABCD'.indexOf(mark) + 1);
          box(left + 2.5 * u, top + 2.5 * u, 7 * u, 7 * u, _ink);
          box(left + 3.5 * u, top + 3.5 * u, 5 * u, 5 * u, passed ? _ember : _paper);
          final TextPainter letter = TextPainter(
            text: TextSpan(
              text: mark,
              style: _display(4.6 * u, color: _ink),
            ),
            textDirection: TextDirection.ltr,
          )..layout();
          letter.paint(canvas, Offset(left + (side - letter.width) / 2, top + (side - letter.height) / 2));
        } else if (mark == 'S') {
          box(left + 2 * u, top + 3 * u, 8 * u, 6 * u, _ink);
          box(left + 3 * u, top + 4 * u, 6 * u, 4 * u, _ember);
          box(left + 4 * u, top + 5 * u, 1.5 * u, 1.5 * u, const Color(0xfffff0c8));
          box(left + 6.5 * u, top + 5 * u, 1.5 * u, 1.5 * u, const Color(0xfffff0c8));
        } else if (mark == 'E') {
          for (int r = 0; r < 4; r++) {
            box(left + (6 - r - 1) * u, top + (2 + r) * u, (2 * r + 2) * u, u, _ink);
          }
          box(left + 2 * u, top + 6 * u, 8 * u, 4 * u, _ink);
          box(left + 3 * u, top + 6 * u, 6 * u, 3 * u, route.arrived ? _ember : _rim);
          box(left + 5 * u, top + 7 * u, 2 * u, 2 * u, _ink);
        }
      }
    }
  }

  @override
  bool shouldRepaint(_RailsPainter old) => !listEquals(values, old.values) || rows != old.rows;
}

/// A weather vane on a compass plate. It turns a quarter per press, and it
/// remembers whole turns so that a backward quarter never spins it round.
class _Vane extends StatefulWidget {
  const _Vane({required this.label, required this.heading, required this.press, super.key});
  final String label;

  /// North, east, south or west, from 0.
  final int heading;
  final VoidCallback press;
  @override
  State<_Vane> createState() => _VaneState();
}

class _VaneState extends State<_Vane> {
  late int turns = widget.heading;

  @override
  void didUpdateWidget(_Vane old) {
    super.didUpdateWidget(old);
    final int delta = (widget.heading - old.heading) % 4;
    turns += delta == 3 ? -1 : delta;
  }

  @override
  Widget build(BuildContext context) {
    final List<String> names = [strings.direction.north, strings.direction.east, strings.direction.south, strings.direction.west];
    return _Handle(
      label: strings.device.rotateVane(label: widget.label, heading: names[widget.heading].toLowerCase()),
      onTap: widget.press,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 76,
            height: 76,
            child: Stack(
              children: [
                const Positioned.fill(child: CustomPaint(painter: _CompassPainter())),
                Positioned.fill(
                  child: AnimatedRotation(
                    turns: turns / 4,
                    duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 260),
                    curve: Curves.easeOutBack,
                    child: const CustomPaint(painter: _ArrowPainter()),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Text(names[widget.heading].toUpperCase(), style: _display(17, color: _ember)),
          Text(widget.label, style: _label(color: _paper)),
        ],
      ),
    );
  }
}

class _CompassPainter extends CustomPainter {
  const _CompassPainter();
  @override
  void paint(Canvas canvas, Size size) {
    final Paint p = Paint()..isAntiAlias = false;
    final double u = size.width / 19;
    void box(double x, double y, double w, double h, Color c) => canvas.drawRect(Rect.fromLTWH(x * u, y * u, w * u, h * u), p..color = c);
    for (int y = 0; y < 19; y++) {
      final int inset = y < 5 ? 5 - y : (y > 13 ? y - 13 : 0);
      box(inset.toDouble(), y.toDouble(), 19 - inset * 2.0, 1, _ink);
      if (y > 0 && y < 18) {
        box(inset + 1.0, y.toDouble(), 17 - inset * 2.0, 1, y < 9 ? const Color(0xff2f4249) : const Color(0xff26363c));
      }
    }
    box(9, 1, 1, 2, _ember);
    box(9, 16, 1, 2, _rim);
    box(1, 9, 2, 1, _rim);
    box(16, 9, 2, 1, _rim);
    box(8.5, 3, 2, 1, _ember);
  }

  @override
  bool shouldRepaint(_CompassPainter old) => false;
}

class _ArrowPainter extends CustomPainter {
  const _ArrowPainter();
  @override
  void paint(Canvas canvas, Size size) {
    final Paint p = Paint()..isAntiAlias = false;
    final double u = size.width / 19;
    void box(double x, double y, double w, double h, Color c) => canvas.drawRect(Rect.fromLTWH(x * u, y * u, w * u, h * u), p..color = c);
    // Shaft and tail feathers, outlined in ink.
    box(8, 6, 3, 10, _ink);
    box(9, 7, 1, 8, _paper);
    box(6, 13, 7, 3, _ink);
    box(7, 14, 2, 1, _rim);
    box(10, 14, 2, 1, _rim);
    // A broad ember head pointing at the heading.
    for (int r = 0; r < 4; r++) {
      box(9 - r - 1.0, 2 + r.toDouble(), 3 + 2.0 * r, 1, _ink);
      box(9 - r + .0, 2 + r.toDouble(), 1 + 2.0 * r, 1, _ember);
    }
    box(5, 6, 9, 1, _ink);
    box(8.5, 9, 2, 2, _ink);
  }

  @override
  bool shouldRepaint(_ArrowPainter old) => false;
}

/// A punched card or roll: one row per voice, one column per beat. Each
/// column takes a single hole; punching another row moves it there.
class _Roll extends StatelessWidget {
  const _Roll({required this.m, required this.press});
  final Mechanism m;
  final ValueChanged<int> press;
  @override
  Widget build(BuildContext context) {
    final Puzzle p = m.puzzle;
    final int voices = p.labels.length;
    return LayoutBuilder(
      builder: (context, box) {
        final double name = math.min(96, box.maxWidth * .3);
        final double hole = math.min(44, (box.maxWidth - name) / p.answer.length).floorToDouble();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SizedBox(width: name),
                for (int beat = 0; beat < p.answer.length; beat++)
                  SizedBox(
                    width: hole,
                    child: Text(
                      '${beat + 1}',
                      textAlign: TextAlign.center,
                      style: _label(color: _quiet),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            for (int voice = 0; voice < voices; voice++)
              Row(
                children: [
                  SizedBox(
                    width: name,
                    child: Text(
                      p.labels[voice],
                      overflow: TextOverflow.ellipsis,
                      style: _display(16, color: m.values.contains(voice) ? _ember : _paper),
                    ),
                  ),
                  for (int beat = 0; beat < p.answer.length; beat++)
                    _Handle(
                      key: ValueKey('control-${beat * voices + voice}'),
                      label: strings.device.beat(beat: beat + 1, voice: p.labels[voice]),
                      toggled: m.values[beat] == voice,
                      onTap: () => press(beat * voices + voice),
                      child: SizedBox(
                        width: hole,
                        height: hole,
                        child: CustomPaint(
                          painter: _HolePainter(punched: m.values[beat] == voice, top: voice == 0, bottom: voice == voices - 1),
                        ),
                      ),
                    ),
                ],
              ),
          ],
        );
      },
    );
  }
}

class _HolePainter extends CustomPainter {
  const _HolePainter({required this.punched, required this.top, required this.bottom});
  final bool punched;
  final bool top;
  final bool bottom;
  @override
  void paint(Canvas canvas, Size size) {
    final Paint p = Paint()..isAntiAlias = false;
    void box(double x, double y, double w, double h, Color c) => canvas.drawRect(Rect.fromLTWH(x, y, w, h), p..color = c);
    final double u = size.width / 12;
    box(0, 0, size.width, size.height, _card);
    box(0, 0, u * .6, size.height, const Color(0xffcbbd9c));
    if (top) {
      box(0, 0, size.width, u, const Color(0xffcbbd9c));
    }
    if (bottom) {
      box(0, size.height - u, size.width, u, const Color(0xffb7a682));
    }
    if (punched) {
      box(3 * u, 3 * u, 6 * u, 6 * u, _emberDeep);
      box(3.5 * u, 3.5 * u, 5 * u, 5 * u, _ink);
      box(3.5 * u, 3.5 * u, 5 * u, u, const Color(0xff1e2a30));
    } else {
      box(5.5 * u, 5.5 * u, u, u, const Color(0xffb7a682));
    }
  }

  @override
  bool shouldRepaint(_HolePainter old) => punched != old.punched;
}

/// One track of a shunting yard and the wagons standing on it, each with its
/// colour and its name so that the colour is never the only clue.
class _Siding extends StatelessWidget {
  const _Siding(this.caption, this.wagons, this.names);
  final String caption;
  final List<int> wagons;
  final List<String> names;

  // Wagon indices belong to the puzzle. Their captions vary by locale.
  static const _colors = [Color(0xff4a78b0), Color(0xffd8b245), Color(0xffb84a3e), Color(0xff4f8a55)];

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(caption, style: _label(color: _quiet)),
        const SizedBox(height: 4),
        Semantics(
          label: strings.device.wagonList(caption: caption, wagons: wagons.isEmpty ? strings.device.emptyTrack : wagons.map((w) => names[w]).join(', ')),
          excludeSemantics: true,
          child: CustomPaint(
            painter: const _SleeperPainter(),
            child: SizedBox(
              height: 34,
              child: Row(
                children: [
                  for (final int w in wagons)
                    Padding(
                      padding: const EdgeInsets.only(left: 4, right: 2),
                      child: CustomPaint(
                        painter: _WagonPainter(w < _colors.length ? _colors[w] : _rim),
                        child: SizedBox(
                          width: 74,
                          height: 30,
                          child: Center(
                            child: Text(names[w].toUpperCase(), style: _label(color: _ink)),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

class _SleeperPainter extends CustomPainter {
  const _SleeperPainter();
  @override
  void paint(Canvas canvas, Size size) {
    final Paint p = Paint()..isAntiAlias = false;
    for (double x = 2; x < size.width; x += 9) {
      canvas.drawRect(Rect.fromLTWH(x, size.height - 9, 5, 9), p..color = _sleeper);
    }
    canvas
      ..drawRect(Rect.fromLTWH(0, size.height - 7, size.width, 2), p..color = _steel)
      ..drawRect(Rect.fromLTWH(0, size.height - 3, size.width, 2), p..color = _steel);
  }

  @override
  bool shouldRepaint(_SleeperPainter old) => false;
}

class _WagonPainter extends CustomPainter {
  const _WagonPainter(this.colour);
  final Color colour;
  @override
  void paint(Canvas canvas, Size size) {
    final Paint p = Paint()..isAntiAlias = false;
    void box(double x, double y, double w, double h, Color c) => canvas.drawRect(Rect.fromLTWH(x, y, w, h), p..color = c);
    box(0, 0, size.width, size.height - 4, _ink);
    box(2, 2, size.width - 4, size.height - 8, colour);
    box(2, 2, size.width - 4, 2, Color.lerp(colour, Colors.white, .4)!);
    for (final double x in [8, size.width - 16]) {
      box(x, size.height - 8, 8, 8, _ink);
      box(x + 2, size.height - 6, 4, 4, _rim);
    }
  }

  @override
  bool shouldRepaint(_WagonPainter old) => colour != old.colour;
}
