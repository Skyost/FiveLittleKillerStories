part of '../game_app.dart';

class _Device extends StatefulWidget {
  const _Device(this.puzzle, this.session, this.cue);
  final ValueChanged<String> cue;
  final Session session;
  final Puzzle puzzle;
  @override
  State<_Device> createState() => _DeviceState();
}

/// A device answers as soon as it is set right, like the object it depicts.
///
/// There is no submit button: the right configuration plays a short success
/// beat and closes the panel. A complete but wrong sequence or deduction says
/// so at once, and the next press starts a new attempt.
class _DeviceState extends State<_Device> with SingleTickerProviderStateMixin {
  late final Mechanism m = Mechanism(widget.puzzle);
  late final AnimationController release = AnimationController(vsync: this, duration: const Duration(milliseconds: 750))
    ..addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        Navigator.pop(context, true);
      }
    });
  String feedback = '';
  int audition = 0;

  /// The last witness answer, kept on screen while the player weighs a
  /// deduction, so the panel does not jump and the clue stays readable.
  String testimony = '';

  @override
  void dispose() {
    release.dispose();
    super.dispose();
  }

  void _press(int i) {
    if (release.isAnimating || release.isCompleted) {
      return;
    }
    setState(() {
      m.press(i);
      final Puzzle p = m.puzzle;
      if (p.kind == PuzzleKind.interview && i < p.labels.length) {
        testimony = m.detail;
      }
      if (p.kind == PuzzleKind.receiver && i < p.grid.length) {
        audition++;
        widget.cue('callsign-$i');
      }
      final String? reply = (p.kind == PuzzleKind.sequence || p.kind == PuzzleKind.contact) && p.answer.length == 1 && p.replies.length == p.labels.length ? p.replies[i] : null;
      if (m.solved) {
        feedback =
            reply ??
            switch (p.kind) {
              PuzzleKind.interview => strings.device.responsesAgree,
              PuzzleKind.receiver => strings.device.heardCall,
              PuzzleKind.path => strings.device.pathFound,
              PuzzleKind.mosaic => strings.device.imageRestored,
              PuzzleKind.rails => strings.device.routeComplete,
              PuzzleKind.roll => strings.device.rollPlays,
              PuzzleKind.shunt => strings.device.trainReady,
              _ => strings.device.opens,
            };
        release.forward(from: MediaQuery.disableAnimationsOf(context) ? 1 : 0);
      } else if (p.kind == PuzzleKind.receiver && i == p.grid.length) {
        feedback = strings.device.noReply;
      } else if ((p.kind == PuzzleKind.sequence || p.kind == PuzzleKind.contact) && m.values.length == p.answer.length || p.kind == PuzzleKind.roll && !m.values.contains(-1)) {
        feedback = reply ?? strings.device.wrong;
      } else if (p.kind == PuzzleKind.shunt && m.line.isEmpty && m.yard.isEmpty) {
        feedback = strings.device.wrongTrain;
      } else if (p.kind == PuzzleKind.interview && i >= p.labels.length && m.heard.length >= 2) {
        feedback = strings.device.wrongDeduction;
      } else {
        feedback = p.kind == PuzzleKind.interview ? '' : m.detail;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final Puzzle p = m.puzzle;
    final Widget device = switch (p.kind) {
      PuzzleKind.contact => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (int i = 0; i < p.labels.length; i++)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: _Press(
                p.labels[i],
                () => _press(i),
                glyph: SizedBox(width: 84, height: 48, child: _Art('assets/puzzles/circus-proof-$i.png', fit: BoxFit.fill)),
              ),
            ),
        ],
      ),
      PuzzleKind.receiver => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Keys(p.labels.take(p.grid.length).toList(), _press, lit: (i) => m.station == i),
          if (m.station >= 0) ...[
            const SizedBox(height: 12),
            _CarrierLamp(key: ValueKey(audition), marks: p.grid[m.station], caption: p.positions[m.station]),
            const SizedBox(height: 10),
            _Press(p.labels.last, () => _press(p.grid.length)),
          ],
        ],
      ),
      PuzzleKind.mosaic => _Mosaic(m: m, image: 'assets/puzzles/${p.image}.png', press: _press),
      PuzzleKind.interview => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(strings.device.questions, style: _label(color: _quiet)),
          const SizedBox(height: 8),
          _Keys(p.labels, _press, mark: m.heard.contains),
          if (testimony.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 14),
              child: _Frame(
                fill: const Color(0xff22333b),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(10, 6, 10, 8),
                  child: Text(testimony, style: _prose(17).copyWith(fontStyle: FontStyle.italic)),
                ),
              ),
            ),
          if (m.heard.length >= 2) ...[
            const SizedBox(height: 16),
            Text(strings.device.deduction, style: _label()),
            const SizedBox(height: 8),
            _Keys(p.positions, (i) => _press(p.labels.length + i), lit: (i) => m.values.firstOrNull == i),
          ],
        ],
      ),
      PuzzleKind.measure => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (int i = 0; i < 2; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                children: [
                  SizedBox(
                    width: 92,
                    child: Text(
                      strings.device.measureTitle(vessel: i == 0 ? 'A' : 'B'),
                      style: _label(color: _paper),
                    ),
                  ),
                  Expanded(
                    child: Semantics(
                      label: strings.device.measureLabel(vessel: i == 0 ? 'A' : 'B'),
                      value: strings.common.countOf(done: m.values[i], total: p.start[i]),
                      child: SizedBox(height: 26, child: CustomPaint(painter: _Vessel(m.values[i], p.start[i]))),
                    ),
                  ),
                  SizedBox(
                    width: 52,
                    child: Text(
                      '${m.values[i]} / ${p.start[i]}',
                      textAlign: TextAlign.end,
                      style: _display(18, color: _ember),
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 4),
          _Keys(p.labels, _press),
        ],
      ),
      PuzzleKind.dials || PuzzleKind.coupled => Wrap(
        spacing: 18,
        runSpacing: 12,
        children: [for (int i = 0; i < p.labels.length; i++) _Wheel(label: p.labels[i], value: p.positions[m.values[i]], index: m.values[i], count: p.positions.length, press: () => _press(i))],
      ),
      PuzzleKind.lights => Wrap(
        spacing: 22,
        runSpacing: 12,
        children: [for (int i = 0; i < p.labels.length; i++) _Lamp(label: p.labels[i], on: m.values[i] == 1, press: () => _press(i))],
      ),
      PuzzleKind.carousel => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Sockets([
            for (final i in m.values) [strings.device.moon, strings.device.sun, strings.device.rain][i],
          ]),
          const SizedBox(height: 14),
          _Keys(p.labels.take(2).toList(), _press),
        ],
      ),
      PuzzleKind.rails => _Rails(m: m, press: _press),
      PuzzleKind.vanes => Wrap(
        spacing: 18,
        runSpacing: 12,
        children: [for (int i = 0; i < p.labels.length; i++) _Vane(key: ValueKey('control-$i'), label: p.labels[i], heading: m.values[i], press: () => _press(i))],
      ),
      PuzzleKind.roll => _Roll(m: m, press: _press),
      PuzzleKind.shunt => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Siding(strings.device.terminus, m.values, p.positions),
          _Siding(strings.device.siding, m.yard.reversed.toList(), p.positions),
          _Siding(strings.device.incoming, m.line, p.positions),
          const SizedBox(height: 6),
          _Keys(p.labels, _press, keyed: true),
        ],
      ),
      PuzzleKind.path => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Trail(m),
          const SizedBox(height: 10),
          Text(
            strings.device.checkpoints(done: m.passed, total: p.answer.length),
            style: _label(color: _paper),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            children: [
              for (final (int i, int glyph) in const [(3, 3), (0, 2), (2, 0), (1, 1)]) _Press('', () => _press(i), glyph: _ArrowGlyph(glyph), tooltip: p.labels[i]),
            ],
          ),
        ],
      ),
      PuzzleKind.sequence => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Sockets([
            for (int i = 0; i < p.answer.length; i++)
              if (i < m.values.length) p.labels[m.values[i]] else null,
          ]),
          const SizedBox(height: 14),
          _Keys(p.labels, _press),
        ],
      ),
    };
    // Trail controls also answer to the arrow keys.
    final Widget controls = p.kind != PuzzleKind.path
        ? device
        : CallbackShortcuts(
            bindings: {
              const SingleActivator(LogicalKeyboardKey.arrowUp): () => _press(0),
              const SingleActivator(LogicalKeyboardKey.arrowRight): () => _press(1),
              const SingleActivator(LogicalKeyboardKey.arrowDown): () => _press(2),
              const SingleActivator(LogicalKeyboardKey.arrowLeft): () => _press(3),
            },
            child: Focus(autofocus: true, child: device),
          );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(p.prompt, style: _prose(18)),
        Padding(
          padding: const EdgeInsets.only(top: 6),
          child: TextButton.icon(
            style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 4), alignment: Alignment.centerLeft),
            onPressed: () => _notes(context, widget.session, widget.cue),
            icon: const Icon(Icons.menu_book_outlined, size: 16),
            label: Text(strings.device.readNotes),
          ),
        ),
        const SizedBox(height: 20),
        AnimatedBuilder(
          animation: release,
          builder: (context, child) => DecoratedBox(
            position: DecorationPosition.foreground,
            decoration: BoxDecoration(
              border: Border.all(color: _ember.withValues(alpha: math.sin(release.value * math.pi)), width: 3),
            ),
            child: child,
          ),
          child: _Plate(child: controls),
        ),
        const SizedBox(height: 12),
        if (feedback.isNotEmpty)
          Semantics(
            liveRegion: true,
            child: Text(feedback, style: _prose(16, color: m.solved ? _paper : _ember)),
          ),
        const Divider(height: 28),
        _Press(strings.device.restart, () {
          if (release.isAnimating || release.isCompleted) {
            return;
          }
          setState(() {
            m.reset();
            feedback = '';
            testimony = '';
          });
        }),
      ],
    );
  }
}

/// The light has the same mark and gap durations as the keyed carrier.
class _CarrierLamp extends StatelessWidget {
  const _CarrierLamp({required this.marks, required this.caption, super.key});
  final String marks;
  final String caption;

  @override
  Widget build(BuildContext context) {
    final List<(int, int)> pulses = [];
    int ms = 0;
    for (final String mark in marks.split('')) {
      final int start = ms;
      ms += mark == '.' ? 140 : 420;
      pulses.add((start, ms));
      ms += 120;
    }
    return Semantics(
      liveRegion: true,
      child: Row(
        children: [
          TweenAnimationBuilder<double>(
            duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : Duration(milliseconds: ms),
            tween: Tween(begin: 0, end: ms.toDouble()),
            builder: (_, elapsed, _) {
              final bool on = pulses.any((pulse) => elapsed >= pulse.$1 && elapsed < pulse.$2);
              return Icon(Icons.radio_button_checked, color: on ? _ember : _quiet);
            },
          ),
          const SizedBox(width: 8),
          Flexible(child: Text(caption, style: _prose(17))),
        ],
      ),
    );
  }
}

class _Mosaic extends StatelessWidget {
  const _Mosaic({required this.m, required this.image, required this.press});
  final Mechanism m;
  final String image;
  final ValueChanged<int> press;
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (ctx, box) {
      // The reference print sits beside the frame when there is room, above it otherwise.
      final bool side = box.maxWidth >= 480;
      final double w = (math.min(side ? 330 : 360, side ? box.maxWidth - 160 : box.maxWidth - 6) / 3).floorToDouble();
      final double h = w * .72;
      final Widget reference = SizedBox(
        width: side ? 132 : 120,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(strings.device.referencePhoto, style: _label(color: _quiet)),
            const SizedBox(height: 6),
            SizedBox(
              width: side ? 132 : 120,
              height: (side ? 132 : 120) * .72,
              child: ColoredBox(
                color: _ink,
                child: Padding(
                  padding: const EdgeInsets.all(3),
                  child: _Art(image, fit: BoxFit.fill),
                ),
              ),
            ),
          ],
        ),
      );
      final Widget board = Container(
        color: _ink,
        padding: const EdgeInsets.all(3),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (int row = 0; row < 3; row++)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (int col = 0; col < 3; col++)
                    SizedBox(
                      width: w,
                      height: h,
                      child: Builder(
                        builder: (ctx) {
                          final int cell = row * 3 + col;
                          final int tile = m.values[cell];
                          if (tile == 0) {
                            return const ColoredBox(color: Color(0xff070d11));
                          }
                          return Semantics(
                            key: ValueKey('mosaic-$cell'),
                            label: strings.device.fragment(tile: tile),
                            button: true,
                            child: InkWell(
                              onTap: () => press(cell),
                              splashFactory: NoSplash.splashFactory,
                              child: Padding(
                                padding: const EdgeInsets.all(1),
                                child: ClipRect(
                                  child: Stack(
                                    clipBehavior: Clip.hardEdge,
                                    children: [
                                      Positioned(
                                        left: -((tile - 1) % 3) * w,
                                        top: -((tile - 1) ~/ 3) * h,
                                        width: w * 3,
                                        height: h * 3,
                                        child: _Art(image, fit: BoxFit.fill),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                ],
              ),
          ],
        ),
      );
      return side
          ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [board, const SizedBox(width: 16), reference])
          : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [reference, const SizedBox(height: 12), board]);
    },
  );
}

/// An enamel measure drawn as one cell per unit of capacity.
class _Vessel extends CustomPainter {
  const _Vessel(this.level, this.capacity);
  final int level;
  final int capacity;
  @override
  void paint(Canvas canvas, Size size) {
    final Paint p = Paint()..isAntiAlias = false;
    const double gap = 3;
    final double w = math.min(46, (size.width - gap * (capacity - 1)) / capacity);
    for (int i = 0; i < capacity; i++) {
      final Rect r = Rect.fromLTWH(i * (w + gap), 0, w, size.height);
      p.color = _ink;
      canvas.drawRect(r, p);
      p.color = _rim;
      canvas.drawRect(r.deflate(1), p);
      p.color = i < level ? _ember : _night;
      canvas.drawRect(r.deflate(3), p);
      if (i < level) {
        p.color = const Color(0xffffe0b0);
        canvas.drawRect(Rect.fromLTWH(r.left + 3, r.top + 3, r.width - 6, 2), p);
      }
    }
  }

  @override
  bool shouldRepaint(_Vessel old) => level != old.level || capacity != old.capacity;
}

/// The trail seen from above: pale slabs to stand on, dark brush around them,
/// lettered markers, the way out and the player.
class _Trail extends StatelessWidget {
  const _Trail(this.m);
  final Mechanism m;
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final List<String> rows = m.puzzle.grid;
      final double side = math.min(48, box.maxWidth / rows.first.length).floorToDouble();
      return Semantics(
        label: strings.device.trail(done: m.passed, total: m.puzzle.answer.length),
        child: SizedBox(
          width: side * rows.first.length,
          height: side * rows.length,
          child: CustomPaint(painter: _TrailPainter(rows, m.spot, m.puzzle.answer.take(m.passed).map((n) => 'ABC'[n - 1]).toSet())),
        ),
      );
    },
  );
}

class _TrailPainter extends CustomPainter {
  const _TrailPainter(this.rows, this.spot, this.reached);
  final List<String> rows;
  final int spot;
  final Set<String> reached;
  @override
  void paint(Canvas canvas, Size size) {
    final int width = rows.first.length;
    final double side = size.width / width;
    final double u = side / 12;
    final Paint p = Paint()..isAntiAlias = false;
    void box(double x, double y, double w, double h, Color color) => canvas.drawRect(Rect.fromLTWH(x, y, w, h), p..color = color);
    for (int y = 0; y < rows.length; y++) {
      for (int x = 0; x < width; x++) {
        final String cell = rows[y][x];
        final double left = x * side;
        final double top = y * side;
        if (cell == '#') {
          box(left, top, side, side, const Color(0xff10242b));
          box(left + 2 * u, top + 3 * u, 3 * u, u, const Color(0xff1d3d44));
          box(left + 7 * u, top + 8 * u, 3 * u, u, const Color(0xff1d3d44));
          continue;
        }
        box(left, top, side, side, const Color(0xff2a3a35));
        box(left + u, top + u, side - 2 * u, side - 2 * u, _ink);
        box(left + 2 * u, top + 2 * u, side - 4 * u, side - 4 * u, const Color(0xffb8ad94));
        box(left + 2 * u, top + side - 4 * u, side - 4 * u, 2 * u, const Color(0xff8a8070));
        box(left + 3 * u, top + 3 * u, 2 * u, u, const Color(0xffd9cfb4));
        if ('ABC'.contains(cell)) {
          final TextPainter letter = TextPainter(
            text: TextSpan(
              text: cell,
              style: _display(side * .5, color: reached.contains(cell) ? _emberDeep : _ink),
            ),
            textDirection: TextDirection.ltr,
          )..layout();
          letter.paint(canvas, Offset(left + (side - letter.width) / 2, top + (side - letter.height) / 2 - u));
        }
        if (cell == 'E') {
          box(left + 4 * u, top + 2 * u, u, 8 * u, _ink);
          box(left + 5 * u, top + 2 * u, 4 * u, 3 * u, _ember);
        }
      }
    }
    final double cx = (spot % width) * side;
    final double cy = (spot ~/ width) * side;
    for (int row = -4; row <= 4; row++) {
      final double half = 4.5 - row.abs();
      box(cx + (6 - half) * u, cy + (6 + row - .5) * u, half * 2 * u, u, _ink);
    }
    for (int row = -3; row <= 3; row++) {
      final double half = 3.5 - row.abs();
      box(cx + (6 - half) * u, cy + (6 + row - .5) * u, half * 2 * u, u, _ember);
    }
  }

  @override
  bool shouldRepaint(_TrailPainter old) => spot != old.spot || reached.length != old.reached.length || rows != old.rows;
}

/// Recessed sockets that receive the tokens of a sequence, in order.
class _Sockets extends StatelessWidget {
  const _Sockets(this.values);
  final List<String?> values;
  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8,
    runSpacing: 8,
    children: [
      for (final v in values)
        CustomPaint(
          painter: _SocketPainter(filled: v != null),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 54, minHeight: 40),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 11, 12, 9),
              child: Text(
                v ?? '',
                textAlign: TextAlign.center,
                style: _display(17, color: _ink),
              ),
            ),
          ),
        ),
    ],
  );
}

class _SocketPainter extends CustomPainter {
  const _SocketPainter({required this.filled});
  final bool filled;
  @override
  void paint(Canvas canvas, Size size) {
    final Paint p = Paint()..isAntiAlias = false;
    void box(double x, double y, double w, double h, Color c) => canvas.drawRect(Rect.fromLTWH(x, y, w, h), p..color = c);
    box(0, 0, size.width, size.height, _ink);
    box(2, 2, size.width - 4, size.height - 4, const Color(0xff0f191e));
    box(2, 2, size.width - 4, 3, const Color(0xff060c10));
    if (filled) {
      box(5, 6, size.width - 10, size.height - 10, _emberDeep);
      box(5, 6, size.width - 10, size.height - 13, const Color(0xffe8c08a));
      box(7, 8, size.width - 14, 2, const Color(0xfffff0d2));
    } else {
      box(size.width / 2 - 5, size.height / 2 - 1, 10, 2, _line);
    }
  }

  @override
  bool shouldRepaint(_SocketPainter old) => filled != old.filled;
}

/// A notched brass wheel that turns one position per press.
class _Wheel extends StatelessWidget {
  const _Wheel({required this.label, required this.value, required this.index, required this.count, required this.press});
  final String label;
  final String value;
  final int index;
  final int count;
  final VoidCallback press;
  @override
  Widget build(BuildContext context) => _Handle(
    label: strings.device.advanceDial(label: label, value: value),
    onTap: press,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ColoredBox(
          color: _ink,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 56),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              child: Text(
                value,
                textAlign: TextAlign.center,
                style: _display(26, color: _ember),
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        TweenAnimationBuilder<double>(
          tween: Tween(end: index / count),
          duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 220),
          curve: Curves.easeOutBack,
          builder: (context, turn, _) => SizedBox(width: 72, height: 72, child: CustomPaint(painter: _WheelPainter(turn))),
        ),
        const SizedBox(height: 6),
        Text(label, style: _label(color: _paper)),
      ],
    ),
  );
}

class _WheelPainter extends CustomPainter {
  const _WheelPainter(this.turn);
  final double turn;
  @override
  void paint(Canvas canvas, Size size) {
    final Paint p = Paint()..isAntiAlias = false;
    final double u = size.width / 18;
    // Octagonal rim and face, drawn as rows of square pixels.
    for (int y = 0; y < 18; y++) {
      final int inset = y < 4 ? 4 - y : (y > 13 ? y - 13 : 0);
      p.color = _ink;
      canvas.drawRect(Rect.fromLTWH(inset * u, y * u, (18 - inset * 2) * u, u), p);
      if (y > 0 && y < 17) {
        final int face = inset + 1;
        p.color = y < 9 ? const Color(0xffb08a4a) : const Color(0xff8a6634);
        canvas.drawRect(Rect.fromLTWH(face * u, y * u, (18 - face * 2) * u, u), p);
      }
    }
    p.color = const Color(0xff3b2a16);
    canvas.drawRect(Rect.fromLTWH(5 * u, 5 * u, 8 * u, 8 * u), p);
    p.color = const Color(0xff5a4124);
    canvas.drawRect(Rect.fromLTWH(6 * u, 6 * u, 6 * u, 6 * u), p);
    // The pointer, snapped to whole pixels along its angle.
    final double angle = turn * math.pi * 2 - math.pi / 2;
    for (double r = 0; r <= 7; r += .5) {
      final double x = (9 + math.cos(angle) * r).floorToDouble();
      final double y = (9 + math.sin(angle) * r).floorToDouble();
      p.color = r > 5 ? _ember : _paper;
      canvas.drawRect(Rect.fromLTWH(x * u - u / 2, y * u - u / 2, u * 1.5, u * 1.5), p);
    }
  }

  @override
  bool shouldRepaint(_WheelPainter old) => turn != old.turn;
}

/// A bulb that glows when lit, with its name on a plaque below.
class _Lamp extends StatelessWidget {
  const _Lamp({required this.label, required this.on, required this.press});
  final String label;
  final bool on;
  final VoidCallback press;
  @override
  Widget build(BuildContext context) => _Handle(
    label: label,
    toggled: on,
    onTap: press,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(width: 64, height: 72, child: CustomPaint(painter: _LampPainter(on))),
        const SizedBox(height: 4),
        Text(label, style: _label(color: on ? _ember : _quiet)),
      ],
    ),
  );
}

class _LampPainter extends CustomPainter {
  const _LampPainter(this.on);
  final bool on;
  @override
  void paint(Canvas canvas, Size size) {
    final Paint p = Paint()..isAntiAlias = false;
    final double u = size.width / 16;
    void box(double x, double y, double w, double h, Color c) => canvas.drawRect(Rect.fromLTWH(x * u, y * u, w * u, h * u), p..color = c);
    if (on) {
      box(1, 1, 14, 12, _ember.withValues(alpha: .18));
      box(3, 0, 10, 14, _ember.withValues(alpha: .14));
    }
    const rows = [(5, 6), (3, 10), (2, 12), (2, 12), (2, 12), (3, 10), (4, 8), (5, 6)];
    for (int i = 0; i < rows.length; i++) {
      final (int x, int w) = rows[i];
      box(x.toDouble(), 2.0 + i, w.toDouble(), 1, _ink);
      box(x + 1.0, 2.0 + i, w - 2.0, 1, on ? (i < 3 ? const Color(0xfffff0c8) : _ember) : const Color(0xff33444b));
    }
    if (on) {
      box(5, 4, 2, 2, Colors.white);
    }
    box(5, 10, 6, 1, _ink);
    box(5, 11, 6, 3, _rim);
    box(5, 12, 6, 1, const Color(0xff5f5b4c));
    box(6, 14, 4, 2, _ink);
  }

  @override
  bool shouldRepaint(_LampPainter old) => on != old.on;
}
