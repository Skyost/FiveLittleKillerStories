part of '../game_app.dart';

/// The finger, arrow keys and large chevrons move the same pointer.
/// Confirmation is separate so that listening and scrubbing are reversible.
class _EvidenceSelector extends StatelessWidget {
  const _EvidenceSelector({required this.proof, required this.index, required this.select, required this.confirm, required this.label, required this.content, required this.action});
  final FireProof proof;
  final int index;
  final ValueChanged<int> select;
  final VoidCallback confirm;
  final String label;
  final Widget content;
  final String action;

  @override
  Widget build(BuildContext context) {
    final int count = proof.count;
    void move(int delta) => select((index + delta) % count);
    return Focus(
      onKeyEvent: (_, event) {
        final LogicalKeyboardKey key = event.logicalKey;
        if (key == LogicalKeyboardKey.arrowLeft || key == LogicalKeyboardKey.arrowRight) {
          if (event is! KeyUpEvent) {
            move(key == LogicalKeyboardKey.arrowLeft ? -1 : 1);
          }
          return KeyEventResult.handled;
        }
        if (key == LogicalKeyboardKey.keyE && event is KeyDownEvent) {
          confirm();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: AspectRatio(
              aspectRatio: proof == FireProof.recording ? 4.1 : 2.4,
              child: LayoutBuilder(
                builder: (context, box) {
                  // Map back into the painter's native columns, including its margin.
                  void point(double x) {
                    final double column = 360 * x / box.maxWidth;
                    final int i = switch (proof) {
                      FireProof.portrait => ((column - 51) / 63).round(),
                      FireProof.staircase => ((column - 36) / 24).round(),
                      _ => (count * x / box.maxWidth).floor(),
                    };
                    select(i.clamp(0, count - 1));
                  }

                  return MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      key: ValueKey('inspect-${proof.name}'),
                      behavior: HitTestBehavior.opaque,
                      excludeFromSemantics: true,
                      onTapUp: (details) => point(details.localPosition.dx),
                      onHorizontalDragUpdate: (details) => point(details.localPosition.dx),
                      child: IgnorePointer(child: content),
                    ),
                  );
                },
              ),
            ),
          ),
          Row(
            children: [
              _Tool(strings.vigil.previous, Icons.chevron_left, () => move(-1)),
              Expanded(
                child: Semantics(
                  liveRegion: true,
                  child: Text(
                    label,
                    style: _display(18, color: _ember),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              _Tool(strings.vigil.following, Icons.chevron_right, () => move(1)),
            ],
          ),
          _Button(action, proof == FireProof.recording ? Icons.volume_up_outlined : Icons.touch_app_outlined, confirm, primary: true, autofocus: true),
        ],
      ),
    );
  }
}
