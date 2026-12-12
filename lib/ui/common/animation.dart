part of '../game_app.dart';

/// Pixel performances change at eight frames a second. Only the changing layer rebuilds.
class _SceneClock extends StatefulWidget {
  const _SceneClock({super.key, required this.builder, this.lastTick, this.onTick, this.cue});
  final Widget Function(int tick) builder;
  final int? lastTick;
  final ValueChanged<int>? onTick;

  /// Play once on crossing the mark, including on a slow first frame.
  final (int, VoidCallback)? cue;
  @override
  State<_SceneClock> createState() => _SceneClockState();
}

class _SceneClockState extends State<_SceneClock> with SingleTickerProviderStateMixin {
  late final Ticker clock = createTicker((elapsed) {
    final int next = elapsed.inMilliseconds ~/ 125;
    if (tick != next) {
      if (widget.cue case (final int mark, final VoidCallback sound) when !played && next >= mark) {
        played = true;
        sound();
      }
      setState(() => tick = next);
      widget.onTick?.call(next);
      if (widget.lastTick case final int end when next >= end) {
        clock.stop();
      }
    }
  });
  bool played = false;
  int tick = 0;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context) || !TickerMode.valuesOf(context).enabled) {
      clock.stop();
      tick = 0;
    } else if (!clock.isActive && (widget.lastTick == null || tick < widget.lastTick!)) {
      clock.start();
    }
  }

  @override
  void dispose() {
    clock.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => RepaintBoundary(child: widget.builder(tick));
}

int _look(Offset from, Offset to) {
  final Offset delta = to - from;
  return delta.dx.abs() > delta.dy.abs() ? (delta.dx > 0 ? 1 : 3) : (delta.dy > 0 ? 0 : 2);
}

int _expression(int tick, int seed, {bool speaking = false}) {
  final int beat = tick + seed * 13;
  final int gesture = beat % ((speaking ? 34 : 61) + seed % 9);
  if (gesture < 9 && tick >= 3) {
    return const [4, 4, 5, 5, 5, 5, 4, 4, 4][gesture];
  }
  if (beat % 37 == 0) {
    return 1;
  }
  if (speaking) {
    return const [3, 3, 0, 3, 0, 0, 2, 0][beat % 8];
  }
  return beat % 13 < 5 ? 2 : 0;
}

/// A pixel speech bubble. Paper over the person speaking, ember over a
/// friend who has something new to answer.
class _SpeechMark extends StatelessWidget {
  const _SpeechMark({this.pending = false});
  final bool pending;
  @override
  Widget build(BuildContext context) => IgnorePointer(child: CustomPaint(painter: _SpeechPixels(pending ? _ember : _paper)));
}

class _SpeechPixels extends CustomPainter {
  const _SpeechPixels(this.fill);
  final Color fill;
  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 13, size.height / 10);
    final Paint ink = Paint()..isAntiAlias = false;
    void box(int x, int y, int w, int h, Color c) => canvas.drawRect(Rect.fromLTWH(x.toDouble(), y.toDouble(), w.toDouble(), h.toDouble()), ink..color = c);
    box(1, 0, 11, 7, _night);
    box(0, 1, 13, 5, _night);
    box(3, 6, 3, 3, _night);
    box(2, 8, 2, 2, _night);
    box(1, 1, 11, 5, fill);
    box(4, 5, 2, 2, fill);
    box(3, 7, 1, 1, fill);
    for (final x in [3, 6, 9]) {
      box(x, 3, 1, 1, _night);
    }
  }

  @override
  bool shouldRepaint(_SpeechPixels oldDelegate) => oldDelegate.fill != fill;
}
