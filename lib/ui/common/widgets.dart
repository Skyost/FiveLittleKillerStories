part of '../game_app.dart';

/// Read long scenes with the keyboard while the game waits for a decision.
KeyEventResult _scrollProse(ScrollController scroll, KeyEvent event, {bool arrows = true}) {
  if (event is KeyUpEvent || !scroll.hasClients || scroll.position.maxScrollExtent == 0) {
    return KeyEventResult.ignored;
  }
  final double page = scroll.position.viewportDimension * .8;
  final double delta = switch (event.logicalKey) {
    LogicalKeyboardKey.arrowDown when arrows => 48,
    LogicalKeyboardKey.arrowUp when arrows => -48,
    LogicalKeyboardKey.pageDown => page,
    LogicalKeyboardKey.pageUp => -page,
    _ => 0,
  };
  if (delta == 0) {
    return KeyEventResult.ignored;
  }
  scroll.jumpTo((scroll.offset + delta).clamp(0, scroll.position.maxScrollExtent));
  return KeyEventResult.handled;
}

class _Art extends StatelessWidget {
  const _Art(this.asset, {this.fit = BoxFit.cover, this.alignment = Alignment.center});
  final String asset;
  final BoxFit fit;
  final Alignment alignment;
  @override
  Widget build(BuildContext context) =>
      Image.asset(asset, fit: fit, alignment: alignment, width: double.infinity, height: double.infinity, filterQuality: FilterQuality.none, excludeFromSemantics: true, gaplessPlayback: true);
}

class _Button extends StatelessWidget {
  const _Button(this.text, this.icon, this.action, {this.primary = false, this.autofocus = false});
  final String text;
  final IconData icon;
  final VoidCallback? action;
  final bool primary;

  /// Takes the keyboard focus on arrival, so Enter or Space moves the story on.
  final bool autofocus;
  @override
  Widget build(BuildContext context) => primary
      ? FilledButton.icon(onPressed: action, autofocus: autofocus, icon: Icon(icon, size: 19), label: Text(text))
      : OutlinedButton.icon(onPressed: action, autofocus: autofocus, icon: Icon(icon, size: 18), label: Text(text));
}

/// Compact in-world dialogue and HUD surround.
class _Frame extends StatelessWidget {
  const _Frame({required this.child, this.fill = _panelFill});
  final Widget child;
  final Color fill;
  @override
  Widget build(BuildContext context) => CustomPaint(
    painter: _PixelFrame(fill: fill),
    child: Padding(padding: const EdgeInsets.all(5), child: child),
  );
}

/// The next thing to do in a scene, with the E key on platforms that have
/// a keyboard.
class _ActionButton extends StatelessWidget {
  const _ActionButton(this.label, this.icon, this.onPressed);
  final String label;
  final IconData icon;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) => _Frame(
    fill: const Color(0xf2301f14),
    child: TextButton(
      onPressed: onPressed,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_hasKeyboard(context)) ...[const _Keycap('E'), const SizedBox(width: 8)],
          Icon(icon, size: 18),
          const SizedBox(width: 7),
          Flexible(child: Text(label, maxLines: 2, overflow: TextOverflow.ellipsis)),
        ],
      ),
    ),
  );
}

/// A painted part of the world that can also be reached with Tab.
class _SceneTarget extends StatelessWidget {
  const _SceneTarget(this.label, this.activate, {this.child, this.paintScale = 1});

  final String label;
  final VoidCallback activate;
  final Widget? child;
  final double paintScale;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: label,
    child: Tooltip(
      message: label,
      excludeFromSemantics: true,
      positionDelegate: (placement) => positionDependentBox(
        size: placement.overlaySize,
        childSize: placement.tooltipSize,
        target: placement.target,
        verticalOffset: placement.targetSize.height * paintScale / 2 + 6,
        preferBelow: false,
      ),
      child: InkWell(onTap: activate, child: child),
    ),
  );
}

class _Tool extends StatelessWidget {
  const _Tool(this.label, this.icon, this.action);
  final String label;
  final IconData icon;
  final VoidCallback action;
  @override
  Widget build(BuildContext context) => IconButton(tooltip: label, onPressed: action, icon: Icon(icon), color: _paper);
}

/// Opens a framed panel at the bottom of the scene, above the world, or at
/// the top when the figures standing on the floor must stay in view.
///
/// The optional [kicker] is a short caption above the title, such as the kind
/// of entry being added to the journal.
Future<T?> _sheet<T>(
  BuildContext context,
  String title,
  Widget child, {
  double width = 600,
  String? kicker,
  AlignmentGeometry alignment = Alignment.bottomCenter,
}) => showDialog<T>(
  context: context,
  barrierColor: const Color(0x8c070d12),
  builder: (ctx) => Dialog(
    alignment: alignment,
    insetPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 18),
    child: ConstrainedBox(
      constraints: BoxConstraints(maxWidth: width, maxHeight: MediaQuery.sizeOf(ctx).height * .9),
      child: CustomPaint(
        painter: const _PixelFrame(fill: Color(0xfa16232c), unit: 3),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 4, 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (kicker != null) ...[Text(kicker.toUpperCase(), style: _label()), const SizedBox(height: 4)],
                          Text(title, style: _display(28)),
                        ],
                      ),
                    ),
                    _Tool(strings.common.close, Icons.close, () => Navigator.pop(ctx)),
                  ],
                ),
              ),
              const Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Divider(height: 1)),
              Flexible(
                child: SingleChildScrollView(padding: const EdgeInsets.fromLTRB(16, 16, 16, 14), child: child),
              ),
            ],
          ),
        ),
      ),
    ),
  ),
);
Future<bool?> _confirm(BuildContext context, String title, String message, String action) => _sheet<bool>(
  context,
  title,
  Builder(
    builder: (ctx) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(message, style: _prose(17)),
        const SizedBox(height: 18),
        Wrap(
          spacing: 12,
          runSpacing: 8,
          children: [_Button(action, Icons.check, () => Navigator.pop(ctx, true), primary: true), _Button(strings.common.cancel, Icons.close, () => Navigator.pop(ctx, false))],
        ),
      ],
    ),
  ),
);

/// Fades the new scene in from black when the story moves on.
///
/// A change of [scene] is a narrative cut and lasts longer than a change of
/// [room], which only follows the player through a doorway. The new scene is
/// built at once so input and tests never wait for an outgoing screen.
class _Curtain extends StatefulWidget {
  const _Curtain({required this.scene, required this.room, required this.child});
  final String scene;
  final int room;
  final Widget child;
  @override
  State<_Curtain> createState() => _CurtainState();
}

class _CurtainState extends State<_Curtain> with SingleTickerProviderStateMixin {
  late final AnimationController shade = AnimationController(vsync: this, value: 0);

  @override
  void didUpdateWidget(_Curtain old) {
    super.didUpdateWidget(old);
    if (MediaQuery.disableAnimationsOf(context)) {
      return;
    }
    if (old.scene.startsWith('explore-') && widget.scene.startsWith('encounter-') || old.scene.startsWith('encounter-') && widget.scene.startsWith('closing-')) {
      // The antagonist and the exit shot own this cut.
      shade.value = 0;
    } else if (old.scene != widget.scene) {
      shade
        ..duration = const Duration(milliseconds: 650)
        ..reverse(from: .65);
    } else if (old.room != widget.room) {
      shade
        ..duration = const Duration(milliseconds: 320)
        ..reverse(from: .45);
    }
  }

  @override
  void dispose() {
    shade.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      widget.child,
      IgnorePointer(
        child: AnimatedBuilder(
          animation: shade,
          builder: (context, _) => shade.value == 0 ? const SizedBox.shrink() : ColoredBox(color: _ink.withValues(alpha: Curves.easeIn.transform(shade.value))),
        ),
      ),
    ],
  );
}
