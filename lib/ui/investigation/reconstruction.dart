part of '../game_app.dart';

Future<void> _reconstruct(BuildContext context, ValueChanged<String> cue) => showDialog<void>(
  context: context,
  builder: (ctx) => Dialog.fullscreen(
    backgroundColor: _ink,
    child: SafeArea(child: _Reconstruction(cue)),
  ),
);

/// Three photos, two minutes. Interpolated action is deliberately identified
/// as Freddy's reconstruction. The original stills remain in the notebook.
class _Reconstruction extends StatefulWidget {
  const _Reconstruction(this.cue);
  final ValueChanged<String> cue;
  @override
  State<_Reconstruction> createState() => _ReconstructionState();
}

class _ReconstructionState extends State<_Reconstruction> with SingleTickerProviderStateMixin {
  static const int end = 59;
  late final AnimationController film = AnimationController(vsync: this, duration: const Duration(milliseconds: 7500), animationBehavior: AnimationBehavior.preserve)
    ..addListener(_advance)
    ..addStatusListener((_) => setState(() {}));
  int frame = 0;
  bool first = true;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      film.stop();
    } else if (first) {
      film.forward();
    }
    first = false;
  }

  void _advance() {
    final int next = (film.value * end).round();
    if (next == frame) {
      return;
    }
    if (film.isAnimating && frame < 40 && next >= 40) {
      widget.cue('shutter');
    }
    setState(() => frame = next);
  }

  void _seek(int at) {
    setState(() {
      film.stop();
      film.value = at.clamp(0, end) / end;
    });
  }

  void _toggle() {
    if (film.isAnimating) {
      _seek(frame);
    } else {
      film.forward(from: frame == end ? 0 : film.value);
    }
  }

  @override
  void dispose() {
    film.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final int index = frame ~/ 20;
    final bool still = MediaQuery.disableAnimationsOf(context);
    return Focus(
      autofocus: true,
      onKeyEvent: (node, event) {
        if (event is KeyUpEvent) {
          return KeyEventResult.ignored;
        }
        final LogicalKeyboardKey key = event.logicalKey;
        if (key == LogicalKeyboardKey.arrowLeft || key == LogicalKeyboardKey.arrowRight) {
          _seek(frame + (key == LogicalKeyboardKey.arrowLeft ? -1 : 1));
        } else if (node.hasPrimaryFocus && key == LogicalKeyboardKey.space && event is KeyDownEvent) {
          _toggle();
        } else {
          return KeyEventResult.ignored;
        }
        return KeyEventResult.handled;
      },
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              children: [
                Expanded(child: Text(strings.vigil.closeUp, style: _display(22))),
                _Tool(strings.common.close, Icons.close, () => Navigator.pop(context)),
              ],
            ),
          ),
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 2,
                child: LayoutBuilder(
                  builder: (context, box) => GestureDetector(
                    onTap: _toggle,
                    onHorizontalDragUpdate: (details) {
                      if (box.maxWidth > 0) {
                        _seek((details.localPosition.dx / box.maxWidth * end).round());
                      }
                    },
                    child: FittedBox(child: SizedBox(width: 256, height: 128, child: _AlleyTake(frame, still))),
                  ),
                ),
              ),
            ),
          ),
          Text(strings.vigil.moment[index], textAlign: TextAlign.center, style: _display(19)),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Row(
              children: [
                _Tool(strings.vigil.back, Icons.skip_previous, () => _seek((index - 1) * 20)),
                _Tool(film.isAnimating ? strings.vigil.pause : strings.vigil.run, film.isAnimating ? Icons.pause : Icons.play_arrow, _toggle),
                Expanded(
                  child: Slider(
                    value: frame.toDouble(),
                    max: end.toDouble(),
                    divisions: end,
                    activeColor: _ember,
                    semanticFormatterCallback: (v) => strings.staging.times[v.toInt() ~/ 20],
                    onChanged: (v) => _seek(v.round()),
                  ),
                ),
                _Tool(strings.vigil.ahead, Icons.skip_next, () => _seek(math.min(2, index + 1) * 20)),
              ],
            ),
          ),
          Wrap(
            alignment: WrapAlignment.center,
            children: [
              for (int i = 0; i < 3; i++)
                TextButton(
                  onPressed: () => _seek(i * 20),
                  child: Text(strings.staging.times[i], style: _display(18, color: index == i ? _ember : _quiet)),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AlleyTake extends StatelessWidget {
  const _AlleyTake(this.frame, this.still);
  final int frame;
  final bool still;
  @override
  Widget build(BuildContext context) {
    final double t = frame.toDouble();
    final double fall = _part(t, 19, 32);
    final double approach = _part(t, 25, 40);
    final double focus = _part(t, 43, 56);
    return ClipRect(
      child: Transform.scale(
        scale: 1 + 1.35 * focus,
        alignment: const Alignment(.27, .12),
        child: Stack(
          fit: StackFit.expand,
          children: [
            const _Art('assets/exploration/rooms/noir-alley-without-ticket.png'),
            Positioned(
              left: 63 + 12 * _part(t, 0, 13),
              top: 39,
              width: 44,
              height: 66,
              child: _Actor.side(
                'rose',
                1,
                frame < 13
                    ? 6 + frame % 4
                    : frame < 20
                    ? 0
                    : 4,
              ),
            ),
            // The ferrule stays on the pavement as the handle slips.
            // Rose's resting hand is 21 pixels from her sprite's left edge.
            Positioned(
              left: 78 + 12 * _part(t, 0, 13) + 35 * fall,
              top: 71 + 25 * (1 - math.cos(fall * math.pi / 2)) - 3 * fall,
              width: 12,
              height: 30,
              child: Transform.rotate(
                alignment: const Alignment(0, -.8),
                angle: fall * math.pi / 2,
                child: const CustomPaint(painter: _FoldedUmbrella()),
              ),
            ),
            if (approach > 0) Positioned(left: 255 - 116 * approach, top: 39, width: 44, height: 66, child: _Actor.side('blanc', 3, frame >= 40 ? 4 : 6 + frame % 4)),
            if (frame >= 40) Positioned(left: 151, top: 68, width: 10, height: 10, child: _Art(itemIcon('blancBadge'))),
            if (frame >= 40 && frame < 45 && !still) ColoredBox(color: _paper.withValues(alpha: .58 * (45 - frame) / 5)),
            const ColoredBox(color: Color(0x20b63b31)),
          ],
        ),
      ),
    );
  }
}
