part of '../game_app.dart';

/// Speech that waits for a decision, at the fire or in an interview. It
/// shares [_BubbleCard] with the bubbles on the set; a longer exchange is
/// split into pages before it gets here.
class _ExchangeBubble extends StatefulWidget {
  const _ExchangeBubble({required this.name, required this.text, required this.at, this.gutter = 47, this.next, super.key});
  final String name;
  final String text;
  final double at;
  final double gutter;
  final VoidCallback? next;
  @override
  State<_ExchangeBubble> createState() => _ExchangeBubbleState();
}

class _ExchangeBubbleState extends State<_ExchangeBubble> {
  final ScrollController scroll = ScrollController();

  @override
  void dispose() {
    scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final double gap = widget.gutter;
      final double width = math.min(_BubbleCard.maxWidth, math.max(100, box.maxWidth - 2 * gap));
      final double at = widget.at;
      final double left = (at - width * .5).clamp(gap, math.max(gap, box.maxWidth - width - gap));
      return GestureDetector(
        onTap: widget.next,
        child: MouseRegion(
          cursor: widget.next == null ? MouseCursor.defer : SystemMouseCursors.click,
          child: Padding(
            padding: EdgeInsets.only(left: left, right: math.max(0, box.maxWidth - left - width)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Flexible(
                  // Same card as on the set. The scroll view only matters in a
                  // very short window, where the choices keep their place.
                  child: Focus(
                    onKeyEvent: (_, event) => _scrollProse(scroll, event),
                    child: Scrollbar(
                      controller: scroll,
                      child: SingleChildScrollView(
                        controller: scroll,
                        child: Semantics(
                          liveRegion: true,
                          child: _BubbleCard(name: widget.name, text: widget.text, more: widget.next != null),
                        ),
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment(((at - left) / width * 2 - 1).clamp(-.94, .94), 0),
                  child: const SizedBox(width: 12, height: 8, child: CustomPaint(painter: _BubbleTail())),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
