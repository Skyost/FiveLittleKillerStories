part of '../game_app.dart';

/// Details are selectable with the keyboard as well as by touching the
/// exhibit. The negatives, height marks and recordings share their source
/// imagery with the notebook.
class _Exhibit extends StatelessWidget {
  const _Exhibit(this.id, this.attempt, this.copy, this.inspect, {required this.short});
  final String id;
  final Mechanism attempt;
  final ExchangeText copy;
  final ValueChanged<int> inspect;
  final bool short;
  @override
  Widget build(BuildContext context) {
    final int? selected = attempt.selected;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (id == 'engineer') ...[
          _Tracks(attempt, inspect),
          if (selected != null)
            Semantics(
              liveRegion: true,
              child: Text(strings.inquiry.sounds[selected], textAlign: TextAlign.center, style: _prose(16)),
            ),
        ],
        if (id == 'passenger')
          SizedBox(
            height: short ? 64 : 112,
            child: FittedBox(
              child: SizedBox(
                width: 280,
                height: 152,
                child: Stack(
                  children: [
                    for (int i = 0; i < 2; i++)
                      AnimatedPositioned(
                        duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 330),
                        left: i * 130.0,
                        // The notch on Adrian’s post is 30 pixels lower.
                        top: i == 1 || selected == null ? 0 : const [30.0, 0.0, 60.0][selected],
                        width: 130,
                        height: 162,
                        child: CustomPaint(
                          painter: _Doorpost(i == 1),
                          child: Align(
                            alignment: Alignment(0, i == 0 ? -.89 : -.45),
                            child: Text(_campers[i == 0 ? 2 : 4], style: _prose(19)),
                          ),
                        ),
                      ),
                    if (selected == 1)
                      const Positioned(
                        left: 118,
                        top: 39,
                        child: Icon(Icons.pan_tool, size: 26, color: _lampLight),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final (i, detail) in copy.details.indexed)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: OutlinedButton(
                      key: ValueKey('detail-$i'),
                      autofocus: i == 0,
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 5),
                        backgroundColor: selected == i ? _panel : Colors.transparent,
                        side: BorderSide(color: selected == i ? _ember : _line, width: selected == i ? 2 : 1),
                      ),
                      onPressed: () => inspect(i),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (id == 'alibi') ...[
                            SizedBox(height: short ? 42 : 66, child: _NegativeFrame(i)),
                            Text(strings.staging.times[i], style: _label()),
                          ] else if (id != 'passenger' && id != 'engineer')
                            SizedBox(
                              height: short ? 26 : 42,
                              width: 108,
                              child: CustomPaint(painter: _DetailArt(id, i, selected == i)),
                            ),
                          Text(
                            detail,
                            style: _prose(short ? 14 : 16, color: selected == i ? _ember : _paper),
                            textAlign: TextAlign.center,
                          ),
                          if (id == 'engineer' && attempt.inspected.contains(i)) const Icon(Icons.check, size: 16, color: _ember),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// One playhead crosses both tracks. It passes the lead-in, four breaths
/// merged in the copy, then the knocks left on wax after the cut.
class _Tracks extends StatelessWidget {
  const _Tracks(this.attempt, this.inspect);
  final Mechanism attempt;
  final ValueChanged<int> inspect;
  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: const BoxConstraints(maxWidth: 600),
    child: Row(
      children: [
        Column(
          children: [
            Text(strings.inquiry.copy, style: _label()),
            const SizedBox(height: 8),
            Text(strings.inquiry.wax, style: _label()),
          ],
        ),
        const SizedBox(width: 8),
        Expanded(
          child: LayoutBuilder(
            builder: (context, box) {
              void seek(double x) {
                final int index = (3 * x / box.maxWidth).floor().clamp(0, 2);
                if (attempt.selected != index) {
                  inspect(index);
                }
              }

              return GestureDetector(
                onHorizontalDragUpdate: (event) => seek(event.localPosition.dx),
                onTapDown: (event) => seek(event.localPosition.dx),
                child: SizedBox(
                  height: 64,
                  child: _SceneClock(
                    key: ValueKey(attempt.selected),
                    lastTick: 16,
                    builder: (tick) {
                      final int? section = attempt.selected;
                      final bool moving = section != null && tick < 16 && !MediaQuery.disableAnimationsOf(context);
                      return CustomPaint(painter: _TakeComparison(section == null ? null : section + (moving ? (tick % 8) / 8 : .5), moving ? tick ~/ 8 : null));
                    },
                  ),
                ),
              );
            },
          ),
        ),
      ],
    ),
  );
}

class _TakeComparison extends CustomPainter {
  const _TakeComparison(this.head, this.track);
  final double? head;
  final int? track;
  @override
  void paint(Canvas canvas, Size size) {
    final Paint ink = Paint()..strokeWidth = 2;
    final double step = size.width / 90;
    for (int row = 0; row < 2; row++) {
      final double y = 16 + 32.0 * row;
      for (int i = 0; i < 90; i++) {
        final int phase = i % 30;
        final double amplitude = switch (i ~/ 30) {
          0 => phase % 6 == 0 ? 3 : 1,
          1 when row == 0 => 12 * math.exp(-.05 * (phase - 14) * (phase - 14)),
          1 => phase >= 3 && (phase - 3) % 7 < 3 ? 9 : 1,
          _ => row == 1 && phase < 28 && phase % 7 == 2 ? 11 : 1,
        };
        canvas.drawLine(Offset(i * step, y - amplitude), Offset(i * step, y + amplitude), ink..color = row == 0 ? _moonLight : _paper);
      }
    }
    if (head case final double position) {
      final double x = position * size.width / 3;
      final double top = (track ?? 0) * 32.0;
      canvas.drawLine(Offset(x, top), Offset(x, track == null ? size.height : top + 32), ink..color = _ember);
    }
  }

  @override
  bool shouldRepaint(_TakeComparison oldDelegate) => head != oldDelegate.head || track != oldDelegate.track;
}

/// Small fragments of the relevant prop, in the same order as its captions.
class _DetailArt extends CustomPainter {
  const _DetailArt(this.id, this.i, this.lit);
  final String id;
  final int i;
  final bool lit;
  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 108, size.height / 42);
    final Paint ink = Paint()..isAntiAlias = false;
    void box(num x, num y, num w, num h, Color c) => canvas.drawRect(Rect.fromLTWH(x.toDouble(), y.toDouble(), w.toDouble(), h.toDouble()), ink..color = c);
    final Color accent = lit ? _ember : _paper;
    switch (id) {
      case 'rose':
        for (int j = 0; j < 2; j++) {
          box(16 + j * 39, 6, 36, 29, _parchment);
          box(19 + j * 39, 9, 30, 23, _wine);
          box(20 + j * 39, 10, 28, 21, _parchment);
          for (int k = 0; k < 3; k++) {
            canvas.drawCircle(Offset(26.0 + j * 39 + k * 7, 20 + (i == 1 || j == 0 ? 0.0 : k * 3)), 2, ink..color = _wine);
          }
        }
      case 'testimony' || 'convoy':
        final Color c = id == 'testimony' ? const [_lampLight, _emberDeep, _quiet][i] : const [_blueInk, _lampLight, _wine][i];
        box(18, 3, 72, 36, c);
        if (id == 'testimony') {
          for (int j = 0; j < 70; j += 4) {
            box(18 + j, 4 + (j % 8), 2, 30, c == _quiet ? _paper : _rim);
          }
          for (int j = 0; j < 6; j++) {
            box(20 + j * 12, 32, 8, 2, _ink);
          }
        } else {
          box(25, 6, 58, 27, _parchment);
          for (int j = 0; j <= i; j++) {
            box(40 + j * 12, 11, 5, 16, _ink);
          }
        }
      case 'photographer':
        box(33, 2, 42, 38, _parchment);
        for (final x in [41, 61]) {
          box(x, 9, 5, 5, _ink);
        }
        box(49, 16, 10, 7, _wine);
        box(40, 28, 28, 3, _wine);
        box(38, 25, 4, 5, _wine);
        box(66, 25, 4, 5, _wine);
        canvas.drawCircle(
          Offset(i == 0 ? 44 : 54, 11 + i * 9.0),
          11,
          Paint()
            ..color = accent
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2,
        );
      case 'ferry':
        box(0, 25, 108, 13, _blueInk);
        box(0, 14, 30, 24, _evergreen);
        box(36, 21, 32, 8, _rim);
        box(11 + i * 36, 6, 10, 10, accent);
        box(9 + i * 36, 15, 14, 3, accent);
      case 'curfew':
        canvas.drawCircle(const Offset(54, 21), 18, ink..color = _parchment);
        box(53, 8, 3, 15, _ink);
        box(53 - (2 - i) * 4, 4, 3, 6, _wine);
      default:
        for (int x = 0; x < 22; x++) {
          final double height = 3 + math.sin(x * (.6 + i * .3)).abs() * 14;
          box(10 + 4 * x, 21 - height, 2, 2 * height, accent);
        }
    }
  }

  @override
  bool shouldRepaint(_DetailArt oldDelegate) => oldDelegate.id != id || oldDelegate.i != i || oldDelegate.lit != lit;
}
