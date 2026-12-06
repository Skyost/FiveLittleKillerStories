part of '../game_app.dart';

// Palette shared by every screen. The art is dusk blue and ember orange, so the
// interface borrows the same two poles instead of the default Material tones.

/// Deepest background, behind letterboxed scenes.
const _night = Color(0xff0c151b);

/// Opaque surface of lists and dialogs.
const _panel = Color(0xff14222a);

/// Translucent fill of every in-world frame.
const _panelFill = Color(0xf2172530);

/// Pixel outline drawn around frames and markers.
const _ink = Color(0xff060b10);

/// Light bevel of frames, a faded parchment.
const _rim = Color(0xff8f8a76);

/// Dividers and inactive tracks.
const _line = Color(0xff38505a);

/// Main reading color.
const _paper = Color(0xfff6ecd5);

/// Secondary text.
const _quiet = Color(0xffaebcbc);

/// Accent of the campfire, used for anything the player can act on.
const _ember = Color(0xffffb16e);

/// Darker ember for pressed and depleted states.
const _emberDeep = Color(0xffc8692f);

/// Danger and failure.
const _blood = Color(0xffe0646a);

/// Fill around side-view rooms: the darkest step of their silver ramp.
const _backstage = Color(0xff0f121b);

/// Glow of lamps and candles in side-view rooms.
const _lampLight = Color(0xffffc878);

/// Moonlight through windows in side-view rooms.
const _moonLight = Color(0xffaac0e6);

/// Darkroom safelight.
const _safeLight = Color(0xffdc3a3a);

/// Mist and ash drifting over side-view rooms.
const _mist = Color(0xffc8ccd4);

/// The dark of an unlit side-view room.
const _unlit = Color(0xf5030407);

/// Rain streaks over outdoor side-view rooms.
const _rain = Color(0x40cdd2db);

/// The prowler's silhouette.
const _silhouette = Color(0xff05060a);

const _romans = ['I', 'II', 'III', 'IV', 'V', 'VI'];
const _camp = 'assets/camp/clearing.png';

/// Where the pines (red) and the lake (green) of [_camp] may move.
const _campMotion = 'assets/camp/clearing-motion.png';

/// Titles, names and every short interface label.
TextStyle _display(double size, {Color color = _paper}) => TextStyle(fontFamily: 'Barlow Condensed', fontWeight: FontWeight.w700, color: color, fontSize: size, height: .98);

/// Narration, dialogue and journal entries.
TextStyle _prose(double size, {Color color = _paper}) => TextStyle(fontFamily: 'Spectral', color: color, fontSize: size, height: 1.45);

/// Small capitals above a heading or a value.
TextStyle _label({Color color = _ember, double size = 14}) => TextStyle(fontFamily: 'Barlow Condensed', fontWeight: FontWeight.w700, fontSize: size, letterSpacing: 1.3, color: color, height: 1.1);

/// Notched corners, as in hand-drawn RPG dialogue boxes.
const _bevel = BeveledRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(5)));

ThemeData _theme() {
  final TextStyle ui = _display(17).copyWith(letterSpacing: .4, height: 1.1);
  return ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    fontFamily: 'Spectral',
    scaffoldBackgroundColor: _night,
    colorScheme: ColorScheme.fromSeed(
      seedColor: _ember,
      brightness: Brightness.dark,
    ).copyWith(primary: _ember, onPrimary: _night, secondary: _ember, surface: _panel, onSurface: _paper, outline: _line),
    textTheme: TextTheme(
      bodyLarge: _prose(17),
      bodyMedium: _prose(15),
      bodySmall: _prose(13, color: _quiet),
      titleMedium: _prose(17),
      titleSmall: _prose(15),
      labelLarge: ui,
      labelMedium: ui.copyWith(fontSize: 15),
      labelSmall: ui.copyWith(fontSize: 13),
    ),
    iconTheme: const IconThemeData(color: _paper),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: _ember,
        foregroundColor: _night,
        disabledBackgroundColor: _line,
        textStyle: ui,
        minimumSize: const Size(48, 46),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: _bevel,
      ).copyWith(side: _focusRing(const BorderSide(color: _paper, width: 2.5))),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style:
          OutlinedButton.styleFrom(
            foregroundColor: _paper,
            textStyle: ui,
            minimumSize: const Size(48, 46),
            side: const BorderSide(color: _rim, width: 1.5),
            shape: _bevel,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ).copyWith(
            side: _focusRing(
              const BorderSide(color: _ember, width: 2.5),
              rest: const BorderSide(color: _rim, width: 1.5),
            ),
          ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: _ember,
        textStyle: ui.copyWith(fontSize: 16),
        shape: _bevel,
        minimumSize: const Size(48, 44),
      ).copyWith(side: _focusRing(const BorderSide(color: _ember, width: 2))),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(
        foregroundColor: _paper,
        minimumSize: const Size(46, 46),
        shape: _bevel,
      ).copyWith(side: _focusRing(const BorderSide(color: _ember, width: 2))),
    ),
    listTileTheme: ListTileThemeData(
      iconColor: _quiet,
      titleTextStyle: _prose(17),
      subtitleTextStyle: _prose(14, color: _quiet),
      minVerticalPadding: 10,
      shape: _bevel,
    ),
    expansionTileTheme: const ExpansionTileThemeData(iconColor: _ember, collapsedIconColor: _quiet, shape: Border(), collapsedShape: Border()),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) => states.contains(WidgetState.selected) ? _night : _quiet),
      trackColor: WidgetStateProperty.resolveWith((states) => states.contains(WidgetState.selected) ? _ember : _panel),
      trackOutlineColor: WidgetStateProperty.resolveWith((states) => states.contains(WidgetState.selected) ? _ember : _line),
    ),
    tooltipTheme: TooltipThemeData(
      showOnFocus: true,
      textStyle: _display(15, color: _paper).copyWith(letterSpacing: .4),
      decoration: const ShapeDecoration(
        color: _ink,
        shape: BeveledRectangleBorder(
          side: BorderSide(color: _rim),
          borderRadius: BorderRadius.all(Radius.circular(3)),
        ),
      ),
      waitDuration: const Duration(milliseconds: 350),
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(color: _ember, linearTrackColor: _line),
    dividerTheme: const DividerThemeData(color: _line, thickness: 1),
    dialogTheme: const DialogThemeData(backgroundColor: Colors.transparent, elevation: 0, shape: RoundedRectangleBorder()),
    focusColor: const Color(0x33ffb16e),
    hoverColor: const Color(0x1affb16e),
    splashFactory: InkSparkle.constantTurbulenceSeedSplashFactory,
  );
}

/// Outlines a button while it holds the keyboard focus, so a player who
/// walks the screen with Tab always sees where Enter will land.
WidgetStateProperty<BorderSide?> _focusRing(BorderSide focused, {BorderSide? rest}) =>
    WidgetStateProperty.resolveWith((states) => states.contains(WidgetState.focused) && !states.contains(WidgetState.disabled) ? focused : rest);

/// A box with a pixel outline, a parchment bevel and notched corners.
class _PixelFrame extends CustomPainter {
  const _PixelFrame({this.fill = _panelFill, this.unit = 2, this.shadow = true});
  final Color fill;
  final double unit;
  final bool shadow;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint p = Paint()..isAntiAlias = false;
    final double u = unit;
    void notched(Rect r, double notch, Color color) {
      p.color = color;
      canvas
        ..drawRect(Rect.fromLTRB(r.left + notch, r.top, r.right - notch, r.bottom), p)
        ..drawRect(Rect.fromLTRB(r.left, r.top + notch, r.right, r.bottom - notch), p);
    }

    final Rect box = Offset.zero & size;
    if (shadow) {
      notched(box.shift(Offset(u * 1.5, u * 2)), u * 2, const Color(0x73000000));
    }
    notched(box, u * 2, _ink);
    notched(box.deflate(u), u, _rim);
    notched(box.deflate(u * 2), u, _ink);
    p.color = fill;
    canvas.drawRect(box.deflate(u * 2.5), p);
    // A faint highlight along the top inner edge gives the panel some depth.
    p.color = const Color(0x16fff4d8);
    canvas.drawRect(Rect.fromLTWH(u * 3, u * 3, size.width - u * 6, u), p);
  }

  @override
  bool shouldRepaint(_PixelFrame old) => fill != old.fill || unit != old.unit || shadow != old.shadow;
}

/// Small keyboard hint shown next to actions on devices with a keyboard.
class _Keycap extends StatelessWidget {
  const _Keycap(this.letter);
  final String letter;
  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Container(
      constraints: const BoxConstraints(minWidth: 20),
      padding: const EdgeInsets.fromLTRB(5, 1, 5, 2),
      decoration: const ShapeDecoration(
        color: _ink,
        shape: BeveledRectangleBorder(
          side: BorderSide(color: _rim),
          borderRadius: BorderRadius.all(Radius.circular(3)),
        ),
      ),
      child: Text(
        letter,
        textAlign: TextAlign.center,
        style: _display(13, color: _paper),
      ),
    ),
  );
}

/// Number keys 1 to 5, which reach the nearest objects or play a duel's gestures.
const List<LogicalKeyboardKey> _digitKeys = [LogicalKeyboardKey.digit1, LogicalKeyboardKey.digit2, LogicalKeyboardKey.digit3, LogicalKeyboardKey.digit4, LogicalKeyboardKey.digit5];

/// The most recent touch or keyboard input overrides the platform default.
class _InputMode extends InheritedNotifier<ValueNotifier<bool?>> {
  const _InputMode({required ValueNotifier<bool?> keyboard, required super.child}) : super(notifier: keyboard);
}

bool _hasKeyboard(BuildContext context) =>
    context.dependOnInheritedWidgetOfExactType<_InputMode>()?.notifier?.value ??
    switch (Theme.of(context).platform) {
      TargetPlatform.linux || TargetPlatform.macOS || TargetPlatform.windows => true,
      _ => false,
    };

/// A row of segments, one per main beat of the tale.
class _Beats extends StatelessWidget {
  const _Beats({required this.done, required this.total, this.width = 96});
  final int done;
  final int total;
  final double width;
  @override
  Widget build(BuildContext context) => Semantics(
    label: strings.common.progress,
    value: strings.common.countOf(done: done, total: total),
    child: SizedBox(
      width: width,
      height: 8,
      child: CustomPaint(painter: _BeatPainter(done, total)),
    ),
  );
}

class _BeatPainter extends CustomPainter {
  const _BeatPainter(this.done, this.total);
  final int done;
  final int total;
  @override
  void paint(Canvas canvas, Size size) {
    final Paint p = Paint()..isAntiAlias = false;
    const double gap = 2;
    final double w = (size.width - gap * (total - 1)) / total;
    for (int i = 0; i < total; i++) {
      final Rect r = Rect.fromLTWH(i * (w + gap), 0, w, size.height);
      p.color = _ink;
      canvas.drawRect(r, p);
      p.color = i < done ? _ember : const Color(0xff2a3d47);
      canvas.drawRect(r.deflate(1), p);
      if (i < done) {
        p.color = const Color(0xffffd9a8);
        canvas.drawRect(Rect.fromLTWH(r.left + 1, r.top + 1, r.width - 2, 2), p);
      }
    }
  }

  @override
  bool shouldRepaint(_BeatPainter old) => done != old.done || total != old.total;
}
