part of '../game_app.dart';

/// Enter and Space on a focused control. On the web, Enter asks buttons for
/// ButtonActivateIntent rather than ActivateIntent.
Map<Type, Action<Intent>> _activation(VoidCallback onTap) => {
  ActivateIntent: CallbackAction<ActivateIntent>(onInvoke: (_) => onTap()),
  ButtonActivateIntent: CallbackAction<ButtonActivateIntent>(onInvoke: (_) => onTap()),
};

/// Something on a machine that can be pressed, turned or punched.
///
/// It answers to pointer, touch, Enter and Space, and rings itself in ember
/// when it has keyboard focus.
class _Handle extends StatefulWidget {
  const _Handle({required this.label, required this.onTap, required this.child, super.key, this.toggled});
  final String label;
  final VoidCallback onTap;
  final Widget child;
  final bool? toggled;
  @override
  State<_Handle> createState() => _HandleState();
}

class _HandleState extends State<_Handle> {
  bool focused = false;
  @override
  Widget build(BuildContext context) => FocusableActionDetector(
    onShowFocusHighlight: (value) => setState(() => focused = value),
    actions: _activation(widget.onTap),
    mouseCursor: SystemMouseCursors.click,
    child: Semantics(
      button: true,
      toggled: widget.toggled,
      label: widget.label,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onTap,
        child: DecoratedBox(
          position: DecorationPosition.foreground,
          decoration: BoxDecoration(border: focused ? Border.all(color: _ember, width: 2) : null),
          child: widget.child,
        ),
      ),
    ),
  );
}

/// A row of keys, one per caption, that wraps on narrow panels.
class _Keys extends StatelessWidget {
  const _Keys(this.labels, this.press, {this.lit, this.mark, this.keyed = false});
  final List<String> labels;

  /// Receives the index of the key in [labels].
  final ValueChanged<int> press;

  /// Keys shown pressed in, such as the chosen deduction or station.
  final bool Function(int)? lit;

  /// Keys stamped with a check, such as questions already asked.
  final bool Function(int)? mark;

  /// Whether each key carries a `control-<index>` key for tests.
  final bool keyed;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8,
    runSpacing: 8,
    children: [
      for (int i = 0; i < labels.length; i++) _Press(key: keyed ? ValueKey('control-$i') : null, labels[i], () => press(i), lit: lit?.call(i) ?? false, mark: mark?.call(i) ?? false),
    ],
  );
}

/// A raised pixel key that sinks while pressed, for every device control.
///
/// It answers to pointer, touch, Enter and Space, shows keyboard focus with
/// an ember rim and keeps its [label] as visible text.
class _Press extends StatefulWidget {
  const _Press(this.label, this.onTap, {super.key, this.glyph, this.lit = false, this.tooltip, this.mark = false});
  final String label;
  final VoidCallback onTap;
  final Widget? glyph;
  final bool lit;
  final bool mark;
  final String? tooltip;
  @override
  State<_Press> createState() => _PressState();
}

class _PressState extends State<_Press> {
  bool down = false;
  bool focused = false;
  @override
  Widget build(BuildContext context) {
    final Widget key = FocusableActionDetector(
      onShowFocusHighlight: (value) => setState(() => focused = value),
      actions: _activation(widget.onTap),
      mouseCursor: SystemMouseCursors.click,
      child: Semantics(
        button: true,
        selected: widget.lit,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: (_) => setState(() => down = true),
          onTapCancel: () => setState(() => down = false),
          onTapUp: (_) {
            setState(() => down = false);
            widget.onTap();
          },
          child: CustomPaint(
            painter: _KeyPainter(down: down, lit: widget.lit, focused: focused),
            child: Padding(
              padding: EdgeInsets.fromLTRB(12, down ? 10 : 8, 12, down ? 8 : 10),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (widget.glyph != null) ...[widget.glyph!, if (widget.label.isNotEmpty) const SizedBox(width: 7)],
                  if (widget.label.isNotEmpty)
                    Flexible(
                      child: Text(widget.label, style: _display(17, color: widget.lit ? _ink : _paper)),
                    ),
                  if (widget.mark) ...[const SizedBox(width: 7), const _Tick()],
                ],
              ),
            ),
          ),
        ),
      ),
    );
    return widget.tooltip == null ? key : Tooltip(message: widget.tooltip, child: key);
  }
}

class _KeyPainter extends CustomPainter {
  const _KeyPainter({required this.down, required this.lit, required this.focused});
  final bool down;
  final bool lit;
  final bool focused;
  @override
  void paint(Canvas canvas, Size size) {
    final Paint p = Paint()..isAntiAlias = false;
    void box(double x, double y, double w, double h, Color c) => canvas.drawRect(Rect.fromLTWH(x, y, w, h), p..color = c);
    final double lift = down ? 2 : 0;
    final Color face = lit ? _ember : const Color(0xff2c3d45);
    final Color shade = lit ? _emberDeep : const Color(0xff1a262c);
    final Color shine = lit ? const Color(0xffffd7ad) : const Color(0xff465c64);
    box(2, 0, size.width - 4, size.height, _ink);
    box(0, 2, size.width, size.height - 4, _ink);
    box(2, 2 + lift, size.width - 4, size.height - 4 - lift, shade);
    box(2, 2 + lift, size.width - 4, size.height - 8, face);
    box(4, 4 + lift, size.width - 8, 2, shine);
    if (focused) {
      p
        ..color = _ember
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2;
      canvas.drawRect(Rect.fromLTWH(-3, -3, size.width + 6, size.height + 6), p);
    }
  }

  @override
  bool shouldRepaint(_KeyPainter old) => down != old.down || lit != old.lit || focused != old.focused;
}

/// A small inked check stamped on what has already been heard.
class _Tick extends StatelessWidget {
  const _Tick();
  @override
  Widget build(BuildContext context) => const SizedBox(width: 12, height: 10, child: CustomPaint(painter: _TickPainter()));
}

class _TickPainter extends CustomPainter {
  const _TickPainter();
  @override
  void paint(Canvas canvas, Size size) {
    final Paint p = Paint()..color = _ember;
    for (final (x, y) in const [(0, 5), (1, 6), (2, 7), (3, 8), (4, 7), (5, 6), (6, 5), (7, 4), (8, 3), (9, 2), (10, 1), (11, 0)]) {
      canvas.drawRect(Rect.fromLTWH(x.toDouble(), y.toDouble(), 1, 2), p);
    }
  }

  @override
  bool shouldRepaint(_TickPainter old) => false;
}

/// The metal tray every device sits in, with rivets at its corners.
class _Plate extends StatelessWidget {
  const _Plate({required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) => CustomPaint(
    painter: const _PlatePainter(),
    child: Padding(padding: const EdgeInsets.all(16), child: child),
  );
}

class _PlatePainter extends CustomPainter {
  const _PlatePainter();
  @override
  void paint(Canvas canvas, Size size) {
    final Paint p = Paint()..isAntiAlias = false;
    void box(double x, double y, double w, double h, Color c) => canvas.drawRect(Rect.fromLTWH(x, y, w, h), p..color = c);
    box(0, 0, size.width, size.height, _ink);
    box(2, 2, size.width - 4, size.height - 4, const Color(0xff24343b));
    box(4, 4, size.width - 8, size.height - 8, const Color(0xff1b292f));
    box(4, 4, size.width - 8, 2, const Color(0xff31454d));
    for (final (x, y) in [(7.0, 7.0), (size.width - 11, 7.0), (7.0, size.height - 11), (size.width - 11, size.height - 11)]) {
      box(x, y, 4, 4, _ink);
      box(x, y, 3, 3, _rim);
    }
  }

  @override
  bool shouldRepaint(_PlatePainter old) => false;
}

/// A pixel arrow glyph for the trail controls.
class _ArrowGlyph extends StatelessWidget {
  const _ArrowGlyph(this.direction);

  /// Direction in [_PassageMarker] terms: south, east, north, west.
  final int direction;
  @override
  Widget build(BuildContext context) => SizedBox(width: 18, height: 18, child: CustomPaint(painter: _PassageMarker(direction)));
}
